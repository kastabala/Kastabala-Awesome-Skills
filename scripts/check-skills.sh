#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skills_root="${repo_root}/.agents/skills"

search() {
  local pattern="$1"
  local file="$2"

  if command -v rg >/dev/null 2>&1; then
    rg -n -- "$pattern" "$file" >/dev/null
  else
    grep -En -- "$pattern" "$file" >/dev/null
  fi
}

search_fixed() {
  local pattern="$1"
  local file="$2"

  if command -v rg >/dev/null 2>&1; then
    rg -n -F -- "$pattern" "$file" >/dev/null
  else
    grep -Fn -- "$pattern" "$file" >/dev/null
  fi
}

frontmatter_value() {
  local key="$1"
  local skill_md="$2"

  awk -v key="${key}" '
    function clean(value) {
      sub(/^[^:]+:[[:space:]]*/, "", value)
      gsub(/^["'\''[:space:]]+|["'\''[:space:]]+$/, "", value)
      return value
    }
    BEGIN { in_frontmatter = 0; found_start = 0 }
    NR == 1 && $0 == "---" { in_frontmatter = 1; found_start = 1; next }
    in_frontmatter && $0 == "---" { exit }
    in_frontmatter && $0 ~ ("^" key ":") { print clean($0); exit }
  ' "${skill_md}"
}

check_frontmatter_block() {
  local skill_md="$1"

  awk '
    BEGIN { in_frontmatter = 0; found_start = 0; found_end = 0 }
    NR == 1 && $0 == "---" { in_frontmatter = 1; found_start = 1; next }
    in_frontmatter && $0 == "---" { found_end = 1; exit }
    END { exit !(found_start && found_end) }
  ' "${skill_md}"
}

failures=0
skill_count=0
catalog="${repo_root}/.agents/skills/README.md"

if [[ ! -d "${skills_root}" ]]; then
  echo "missing skills root: ${skills_root}" >&2
  exit 1
fi

if [[ ! -f "${catalog}" ]]; then
  echo "missing skill inventory: ${catalog}" >&2
  exit 1
fi

for skill_dir in "${skills_root}"/*; do
  [[ -d "${skill_dir}" ]] || continue
  skill_name="$(basename "${skill_dir}")"
  skill_md="${skill_dir}/SKILL.md"
  skill_count=$((skill_count + 1))

  if [[ ! -f "${skill_md}" ]]; then
    echo "FAIL ${skill_name}: missing SKILL.md" >&2
    failures=$((failures + 1))
    continue
  fi

  if ! check_frontmatter_block "${skill_md}"; then
    echo "FAIL ${skill_name}: SKILL.md must have a closed YAML frontmatter block" >&2
    failures=$((failures + 1))
  fi

  declared_name="$(frontmatter_value name "${skill_md}")"
  declared_description="$(frontmatter_value description "${skill_md}")"

  if [[ -z "${declared_name}" || -z "${declared_description}" ]]; then
    echo "FAIL ${skill_name}: SKILL.md must include non-empty name and description frontmatter" >&2
    failures=$((failures + 1))
  fi

  if [[ -n "${declared_name}" && "${declared_name}" != "${skill_name}" ]]; then
    echo "FAIL ${skill_name}: frontmatter name must match skill directory name" >&2
    failures=$((failures + 1))
  fi

  unexpected_file="$(find "${skill_dir}" -maxdepth 2 \( -iname 'README*' -o -iname '*changelog*' -o -iname '*install*' \) -print -quit)"
  if [[ -n "${unexpected_file}" ]]; then
    echo "FAIL ${skill_name}: unexpected README, changelog, or install guide inside skill folder: ${unexpected_file#${repo_root}/}" >&2
    failures=$((failures + 1))
  fi

  while IFS= read -r metadata_file; do
    if search 'Replace with|TODO|TBD|placeholder|Use this section|state the specific|project situations|Inspect the relevant project context|Make the smallest useful change' "${metadata_file}"; then
      echo "FAIL ${skill_name}: placeholder text remains in ${metadata_file#${repo_root}/}" >&2
      failures=$((failures + 1))
    fi
  done < <(find "${skill_dir}" -type f \( -name '*.md' -o -name '*.yaml' -o -name '*.yml' \) | sort)

  catalog_row_pattern="^\\| \`${skill_name}\` \\| \`.agents/skills/${skill_name}\` \\|"
  if ! search "${catalog_row_pattern}" "${catalog}"; then
    echo "FAIL ${skill_name}: missing paired skill name/path row in .agents/skills/README.md" >&2
    failures=$((failures + 1))
  fi

  if [[ -f "${skill_dir}/agents/openai.yaml" ]]; then
    openai_yaml="${skill_dir}/agents/openai.yaml"
    search '^interface:$' "${openai_yaml}" || { echo "FAIL ${skill_name}: openai.yaml missing interface" >&2; failures=$((failures + 1)); }
    search "^[[:space:]]+display_name:[[:space:]]*(\"[^\"]+\"|'[^']+'|[^#[:space:]'\"][^#]*)$" "${openai_yaml}" || { echo "FAIL ${skill_name}: openai.yaml missing non-empty display_name" >&2; failures=$((failures + 1)); }
    search "^[[:space:]]+short_description:[[:space:]]*(\"[^\"]+\"|'[^']+'|[^#[:space:]'\"][^#]*)$" "${openai_yaml}" || { echo "FAIL ${skill_name}: openai.yaml missing non-empty short_description" >&2; failures=$((failures + 1)); }
    search "^[[:space:]]+default_prompt:.*\\\$${skill_name}" "${openai_yaml}" || { echo "FAIL ${skill_name}: openai.yaml default_prompt must mention skill" >&2; failures=$((failures + 1)); }
  fi

  if [[ -f "${skill_dir}/scripts/check.sh" ]]; then
    validator_row_pattern="^\\| \`${skill_name}\` \\| \`.agents/skills/${skill_name}\` \\|.*\\| \`.agents/skills/${skill_name}/scripts/check.sh\` \\|"
    if ! search "${validator_row_pattern}" "${catalog}"; then
      echo "FAIL ${skill_name}: catalog row must list local validator command" >&2
      failures=$((failures + 1))
    fi

    if ! bash "${skill_dir}/scripts/check.sh"; then
      echo "FAIL ${skill_name}: local validator failed" >&2
      failures=$((failures + 1))
    fi
  else
    echo "WARN ${skill_name}: no local scripts/check.sh; generic checks only"
  fi
done

if [[ "${skill_count}" -eq 0 ]]; then
  echo "no skill directories found under ${skills_root}" >&2
  exit 1
fi

if [[ "${failures}" -ne 0 ]]; then
  echo "skill validation failed with ${failures} failure(s)" >&2
  exit 1
fi

echo "ok: validated ${skill_count} skill(s)"
