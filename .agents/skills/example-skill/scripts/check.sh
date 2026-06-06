#!/usr/bin/env bash
set -euo pipefail

skill_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skill_md="${skill_dir}/SKILL.md"
openai_yaml="${skill_dir}/agents/openai.yaml"

search() {
  local pattern="$1"
  local file="$2"

  if command -v rg >/dev/null 2>&1; then
    rg -n "$pattern" "$file" >/dev/null
  else
    grep -En "$pattern" "$file" >/dev/null
  fi
}

test -f "${skill_md}"

awk '
  function clean(value) {
    sub(/^[^:]+:[[:space:]]*/, "", value)
    gsub(/^["'\''[:space:]]+|["'\''[:space:]]+$/, "", value)
    return value
  }
  BEGIN { in_frontmatter = 0; found_start = 0; found_end = 0; found_name = 0; found_description = 0 }
  NR == 1 && $0 == "---" { in_frontmatter = 1; found_start = 1; next }
  in_frontmatter && $0 == "---" { found_end = 1; in_frontmatter = 0; exit }
  in_frontmatter && $0 ~ /^name:/ && clean($0) != "" { found_name = 1 }
  in_frontmatter && $0 ~ /^description:/ && clean($0) != "" { found_description = 1 }
  END { exit !(found_start && found_end && found_name && found_description) }
' "${skill_md}"

if search "Replace with|TODO|TBD|Use this section|state the specific|project situations|Inspect the relevant project context|Make the smallest useful change" "${skill_md}"; then
  echo "placeholder text remains in SKILL.md" >&2
  exit 1
fi

if [[ -f "${openai_yaml}" ]]; then
  search '^interface:$' "${openai_yaml}"
  search "^[[:space:]]+display_name:[[:space:]]*(\"[^\"]+\"|'[^']+'|[^#[:space:]'\"][^#]*)$" "${openai_yaml}"
  search "^[[:space:]]+short_description:[[:space:]]*(\"[^\"]+\"|'[^']+'|[^#[:space:]'\"][^#]*)$" "${openai_yaml}"
  search '^[[:space:]]+default_prompt:.*\$example-skill' "${openai_yaml}"
fi

echo "ok"
