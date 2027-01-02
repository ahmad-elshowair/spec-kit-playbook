#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
FAILED=0

pass() { printf 'PASS: %s\n' "$1"; }
skip() { printf 'SKIP: %s\n' "$1"; }
fail() {
  printf 'FAIL: %s\n' "$1" >&2
  FAILED=$((FAILED + 1))
}

# ───── 1. BASH SYNTAX CHECK ─────────────────────────────
printf '\n[1/5] Checking bash syntax (scripts/*.sh)...\n'
for script in "${REPO_ROOT}/scripts/"*.sh; do
  [[ -f "${script}" ]] || continue
  rel="${script#"${REPO_ROOT}/"}"
  if bash -n "${script}"; then
    pass "${rel}"
  else
    fail "${rel} syntax error"
  fi
done

# ───── 2. INIT-FEATURE.SH SMOKE TESTS ───────────────────
printf '\n[2/5] Running init-feature.sh smoke tests in /tmp...\n'
SMOKE_DIR="$(mktemp -d /tmp/skp-verify-XXXXXX)"
trap 'rm -rf "${SMOKE_DIR}"' EXIT

INIT_SCRIPT="${REPO_ROOT}/scripts/init-feature.sh"
if "${INIT_SCRIPT}" --help >/dev/null 2>&1; then
  pass "--help exits 0"
else
  fail "--help exited non-zero"
fi

if "${INIT_SCRIPT}" BUG-101 ui-tweak S --out "${SMOKE_DIR}" >/dev/null \
  && "${INIT_SCRIPT}" BUG-102 ui-tweak-full S --full --out "${SMOKE_DIR}" >/dev/null \
  && "${INIT_SCRIPT}" FEAT-201 user-auth M --out "${SMOKE_DIR}" >/dev/null \
  && "${INIT_SCRIPT}" FEAT-301 billing-v2 L --out "${SMOKE_DIR}" >/dev/null; then
  if grep -q "Profile S — Fast Track" "${SMOKE_DIR}/bug-101-ui-tweak.md" \
    && ! grep -q "Profile S — Fast Track" "${SMOKE_DIR}/bug-102-ui-tweak-full.md" \
    && ! grep -q "Profile S — Fast Track" "${SMOKE_DIR}/feat-201-user-auth.md" \
    && ! grep -q "Profile S — Fast Track" "${SMOKE_DIR}/feat-301-billing-v2.md"; then
    pass "template routing (S, S --full, M, L)"
  else
    fail "template routing mismatch"
  fi

  UNRESOLVED=0
  for f in "${SMOKE_DIR}/"*.md; do
    if grep -Eq '\{\{(TICKET_ID|PROFILE|DATE|BRANCH_NAME)\}\}' "${f}"; then
      fail "unresolved placeholder in $(basename "${f}")"
      UNRESOLVED=1
    fi
  done
  [[ "${UNRESOLVED}" -eq 0 ]] && pass "zero unresolved TICKET_ID/PROFILE/DATE/BRANCH_NAME tokens"
else
  fail "init-feature.sh failed generating smoke test playbooks"
fi

# Error guards
if "${INIT_SCRIPT}" BUG-101 ui-tweak S --out "${SMOKE_DIR}" >/dev/null 2>&1; then
  fail "duplicate target overwrite was allowed"
else
  pass "duplicate target refused"
fi

if "${INIT_SCRIPT}" FEAT-1 Bad_Slug M --out "${SMOKE_DIR}" >/dev/null 2>&1; then
  fail "invalid slug was allowed"
else
  pass "invalid slug refused"
fi

if "${INIT_SCRIPT}" FEAT-1 good-slug XL --out "${SMOKE_DIR}" >/dev/null 2>&1; then
  fail "invalid profile was allowed"
else
  pass "invalid profile refused"
fi

# PROJECT_NAME auto-read guard
printf '%s\n' '- **Project Name:** `Smoke App`' > "${SMOKE_DIR}/project-context.md"
if (cd "${SMOKE_DIR}" && "${INIT_SCRIPT}" FEAT-401 ctx-test S --out "${SMOKE_DIR}" >/dev/null) \
  && grep -q "Smoke App" "${SMOKE_DIR}/feat-401-ctx-test.md" \
  && ! grep -q "{{PROJECT_NAME}}" "${SMOKE_DIR}/feat-401-ctx-test.md"; then
  pass "PROJECT_NAME auto-read from ./project-context.md"
else
  fail "PROJECT_NAME auto-read failed"
fi

# ───── 3. CANONICAL TEMPLATE ↔ SKILL REF PARITY ─────────
printf '\n[3/5] Checking skill reference parity...\n'
REF_DIR="${REPO_ROOT}/skills/speckit-playbook/references"
if [[ -d "${REF_DIR}" ]]; then
  check_parity() {
    local src="$1"
    local name
    name="$(basename "${src}")"
    local dst="${REF_DIR}/${name}"
    if [[ ! -f "${dst}" ]]; then
      fail "missing synced ref: skills/speckit-playbook/references/${name}"
    elif cmp -s "${src}" "${dst}"; then
      pass "parity: ${name}"
    else
      fail "drift detected: ${name} (run ./scripts/sync-skill-refs.sh)"
    fi
  }
  for src in "${REPO_ROOT}/templates/"*; do
    [[ -f "${src}" ]] || continue
    check_parity "${src}"
  done
  check_parity "${REPO_ROOT}/project-context.template.md"
  check_parity "${REPO_ROOT}/tracker.template.md"
  check_parity "${REPO_ROOT}/ai-roster.md"
else
  skip "skills/speckit-playbook/references/ does not exist yet (activates in Phase 3)"
fi

# ───── 4. SKILL YAML FRONTMATTER CHECK ──────────────────
printf '\n[4/5] Checking skills/*/SKILL.md YAML frontmatter...\n'
FOUND_SKILLS=0
for skill_file in "${REPO_ROOT}/skills/"*/SKILL.md; do
  [[ -f "${skill_file}" ]] || continue
  FOUND_SKILLS=$((FOUND_SKILLS + 1))
  rel="${skill_file#"${REPO_ROOT}/"}"
  status="$(awk '
    NR == 1 {
      if ($0 != "---") { print "missing opening ---"; exit }
      in_fm = 1
      next
    }
    in_fm && $0 == "---" { closed = 1; in_fm = 0; next }
    in_fm {
      if ($0 ~ /^name:[[:space:]]*.+/) {
        has_name = 1
        val = $0
        sub(/^name:[[:space:]]*/, "", val)
        if (val !~ /^["'\''|>]/ && index(val, ": ") > 0) bad_scalar = "name"
      }
      if ($0 ~ /^description:[[:space:]]*.+/) {
        has_desc = 1
        val = $0
        sub(/^description:[[:space:]]*/, "", val)
        if (val !~ /^["'\''|>]/ && index(val, ": ") > 0) bad_scalar = "description"
      }
      if ($0 ~ /^metadata:[[:space:]]*$/) in_meta = 1
      else if (in_meta && $0 ~ /^[^[:space:]]/) in_meta = 0
      if (in_meta && $0 ~ /^[[:space:]]+author:[[:space:]]*.+/) has_author = 1
    }
    END {
      if (!closed) print "unclosed frontmatter"
      else if (!has_name) print "missing name"
      else if (!has_desc) print "missing description"
      else if (bad_scalar != "") print "unquoted \x27: \x27 in YAML scalar (" bad_scalar ")"
      else if (!has_author) print "missing metadata.author"
      else print "OK"
    }
  ' "${skill_file}")"
  if [[ "${status}" == "OK" ]]; then
    pass "${rel}"
  else
    fail "${rel} (${status})"
  fi
done
if [[ "${FOUND_SKILLS}" -eq 0 ]]; then
  fail "no skills/*/SKILL.md files found"
fi

# ───── 5. INTERNAL RELATIVE MARKDOWN LINKS ──────────────
printf '\n[5/5] Checking internal relative Markdown links...\n'
LINK_TARGETS=()
[[ -f "${REPO_ROOT}/README.md" ]] && LINK_TARGETS+=("${REPO_ROOT}/README.md")
[[ -f "${REPO_ROOT}/skills-catalog.md" ]] && LINK_TARGETS+=("${REPO_ROOT}/skills-catalog.md")
[[ -f "${REPO_ROOT}/ai-roster.md" ]] && LINK_TARGETS+=("${REPO_ROOT}/ai-roster.md")
for md in "${REPO_ROOT}/guides/"*.md "${REPO_ROOT}/examples/"*.md "${REPO_ROOT}/skills/"*/*.md "${REPO_ROOT}/skills/"*/*/*.md; do
  [[ -f "${md}" ]] || continue
  # Skip verbatim template copies under skills/*/references/ (parity checked in [3/5])
  case "${md}" in
    "${REPO_ROOT}/skills/"*/references/*.md) continue ;;
  esac
  LINK_TARGETS+=("${md}")
done

BROKEN_LINKS=0
for md in "${LINK_TARGETS[@]}"; do
  rel_md="${md#"${REPO_ROOT}/"}"
  md_dir="$(dirname "${md}")"
  # Extract markdown link targets outside fenced code blocks
  while IFS= read -r target; do
    [[ -n "${target}" ]] || continue
    # Skip external links, mailto, pure anchors, and template placeholders
    case "${target}" in
      http://*|https://*|mailto:*|\#*|*\{\{*\}\}*|tel:*) continue ;;
    esac
    # Strip #anchor and ?query
    clean_path="${target%%\#*}"
    clean_path="${clean_path%%\?*}"
    [[ -n "${clean_path}" ]] || continue
    if [[ ! -e "${md_dir}/${clean_path}" ]]; then
      fail "broken link in ${rel_md}: ${target}"
      BROKEN_LINKS=$((BROKEN_LINKS + 1))
    fi
  done < <(awk '
    /^```/ { in_fence = !in_fence; next }
    in_fence { next }
    {
      # Remove inline code spans before scanning for links
      line = $0
      gsub(/`[^`]*`/, "", line)
      while (match(line, /\]\([^)[:space:]]+\)/)) {
        raw = substr(line, RSTART + 2, RLENGTH - 3)
        print raw
        line = substr(line, RSTART + RLENGTH)
      }
    }
  ' "${md}")
done
if [[ "${BROKEN_LINKS}" -eq 0 ]]; then
  pass "all relative Markdown links resolve across ${#LINK_TARGETS[@]} files"
fi

# ───── SUMMARY ──────────────────────────────────────────
printf '\n'
if [[ "${FAILED}" -gt 0 ]]; then
  printf 'Verification FAILED (%d issue(s)).\n' "${FAILED}" >&2
  exit 1
fi
printf 'Verification PASSED.\n'
