#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: sync-skill-refs.sh [--help]

Copy canonical root templates into skills/speckit-playbook/references/ so the
installable skill stays self-contained without drifting from root files:
  - templates/*
  - project-context.template.md
  - tracker.template.md
  - ai-roster.md
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -gt 0 ]]; then
  printf 'Error: Unknown argument: %s (run with --help for usage)\n' "$1" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
REF_DIR="${REPO_ROOT}/skills/speckit-playbook/references"

mkdir -p "${REF_DIR}"

SYNCED=0

sync_file() {
  local src="$1"
  local name
  name="$(basename "${src}")"
  if [[ ! -f "${src}" ]]; then
    printf 'Error: Canonical source not found: %s\n' "${src}" >&2
    exit 1
  fi
  cp -f "${src}" "${REF_DIR}/${name}"
  printf 'Synced: %s\n' "skills/speckit-playbook/references/${name}"
  SYNCED=$((SYNCED + 1))
}

for src in "${REPO_ROOT}/templates/"*; do
  [[ -f "${src}" ]] || continue
  sync_file "${src}"
done

sync_file "${REPO_ROOT}/project-context.template.md"
sync_file "${REPO_ROOT}/tracker.template.md"
sync_file "${REPO_ROOT}/ai-roster.md"

printf 'Done: synced %d reference files to skills/speckit-playbook/references/\n' "${SYNCED}"
