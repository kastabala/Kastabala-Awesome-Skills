#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skills_root="${repo_root}/.agents/skills"

usage() {
  cat <<'EOF'
Usage:
  scripts/install-skill.sh --list
  scripts/install-skill.sh <skill-name> --local <target-repo> [--replace]
  scripts/install-skill.sh <skill-name> --global [--replace]

Options:
  --list                 List skills available in this repository.
  --local <target-repo>  Install into <target-repo>/.agents/skills.
  --global               Install into $HOME/.agents/skills.
  --replace              Back up and replace an existing installed skill.
  -h, --help             Show this help.
EOF
}

fail() {
  echo "error: $*" >&2
  exit 1
}

list_skills() {
  [[ -d "${skills_root}" ]] || fail "missing skills root: ${skills_root}"

  local skill_dir
  for skill_dir in "${skills_root}"/*; do
    [[ -d "${skill_dir}" && -f "${skill_dir}/SKILL.md" ]] || continue
    basename "${skill_dir}"
  done | sort
}

copy_skill() {
  local source_dir="$1"
  local destination_dir="$2"
  local replace="$3"

  [[ -f "${source_dir}/SKILL.md" ]] || fail "source skill is missing SKILL.md: ${source_dir}"

  if [[ -e "${destination_dir}" ]]; then
    local source_real
    local destination_real
    source_real="$(cd "${source_dir}" && pwd -P)"
    destination_real="$(cd "${destination_dir}" && pwd -P)"

    if [[ "${source_real}" == "${destination_real}" ]]; then
      fail "source and destination are the same skill: ${destination_dir}"
    fi

    if [[ "${replace}" != "1" ]]; then
      fail "destination already exists: ${destination_dir} (use --replace to back up and replace it)"
    fi

    local backup_dir
    backup_dir="$(next_backup_dir "${destination_dir}")"
    mv "${destination_dir}" "${backup_dir}"
    echo "backup: ${backup_dir}"
  fi

  mkdir -p "$(dirname "${destination_dir}")"
  cp -R "${source_dir}" "${destination_dir}"
  test -f "${destination_dir}/SKILL.md"
}

next_backup_dir() {
  local destination_dir="$1"
  local timestamp
  local candidate
  local suffix

  timestamp="$(date +%Y%m%d%H%M%S)"
  candidate="${destination_dir}.bak.${timestamp}"
  suffix=1

  while [[ -e "${candidate}" ]]; do
    candidate="${destination_dir}.bak.${timestamp}.${suffix}"
    suffix=$((suffix + 1))
  done

  echo "${candidate}"
}

if [[ "$#" -eq 0 ]]; then
  usage
  exit 2
fi

skill_name=""
mode=""
target_repo=""
replace="0"

while [[ "$#" -gt 0 ]]; do
  case "$1" in
    --list)
      list_skills
      exit 0
      ;;
    --local)
      [[ "$#" -ge 2 ]] || fail "--local requires a target repository path"
      [[ -z "${mode}" ]] || fail "choose only one install mode"
      mode="local"
      target_repo="$2"
      shift 2
      ;;
    --global)
      [[ -z "${mode}" ]] || fail "choose only one install mode"
      mode="global"
      shift
      ;;
    --replace)
      replace="1"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    --*)
      fail "unknown option: $1"
      ;;
    *)
      if [[ -n "${skill_name}" ]]; then
        fail "unexpected argument: $1"
      fi
      skill_name="$1"
      shift
      ;;
  esac
done

[[ -n "${skill_name}" ]] || fail "missing skill name"
[[ -n "${mode}" ]] || fail "choose --local <target-repo> or --global"
[[ "${skill_name}" != */* && "${skill_name}" != *..* ]] || fail "invalid skill name: ${skill_name}"

source_dir="${skills_root}/${skill_name}"
[[ -d "${source_dir}" ]] || fail "unknown skill: ${skill_name}"

"${repo_root}/scripts/check-skills.sh" >/dev/null

case "${mode}" in
  local)
    [[ -n "${target_repo}" ]] || fail "--local requires a target repository path"
    [[ -d "${target_repo}" ]] || fail "target repository does not exist: ${target_repo}"
    destination_dir="${target_repo}/.agents/skills/${skill_name}"
    ;;
  global)
    [[ -n "${HOME:-}" ]] || fail "HOME is not set"
    destination_dir="${HOME}/.agents/skills/${skill_name}"
    ;;
  *)
    fail "invalid mode: ${mode}"
    ;;
esac

copy_skill "${source_dir}" "${destination_dir}" "${replace}"
echo "installed ${skill_name}: ${destination_dir}"
