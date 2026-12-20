# `{{TICKET_ID}}` — `{{FEATURE_TITLE}}`

- **Project:** `{{PROJECT_NAME}}` (see [project-context.md]({{PROJECT_CONTEXT_PATH}}))
- **Ticket / Feature ID:** `{{TICKET_ID}}`
- **Size Profile:** `{{PROFILE}}` *(S = Fast Track | M = Full-Stack Standard | L = Greenfield / High-Risk)*
- **Branch Name:** `{{BRANCH_NAME}}`
- **Spec Directory:** `{{SPEC_DIR}}/`
- **Playbook Path:** `{{PLAYBOOK_PATH}}`
- **Created:** `{{DATE}}`
- **Active Plug-in Gates:** `{{ACTIVE_PLUGINS}}`
- **Prerequisites / Scope Warnings:** *(Note any upstream PRs, frozen API contracts, or external blockers before cutting the Step 8 branch.)*

---

## 1. Artifact Map & AI Execution Matrix

> **Rules:**
> 1. Open a **fresh chat session** wherever `New Chat?` is **Yes** — disk artifacts (`spec.md`, `plan.md`, `tasks.md`, `analyze.md`) are your compressed memory.
> 2. Each row and step header mirrors **Best Tool & Model (Effort)** and **Fallback if Unavailable / Quota Limit (Effort)** from [ai-roster.md](../ai-roster.md) (override per project in [project-context.md]({{PROJECT_CONTEXT_PATH}}) Section 8; if fallback switches Author family in Steps `2`, `5`, or `8`, flip the paired Auditor/Reviewer so `Author ≠ Auditor`).
> 3. **Reviewer Rule:** Items inside `checklists/` are reviewer-owned (`[ ]` / `[x]`); Step 4 leaves all items unchecked (`[ ]`), and items are only toggled to `[x]` during **Step 4b** (after human-approved spec fixes) or **Step 9** (final verification).

| Step | Role | Best Tool & Model (Effort) | Fallback if Unavailable / Limit (Effort) | New Chat? | Plug-in | Output | Status |
| :---: | :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| `0` | `T4 / Long-Context` | Antigravity — `Gemini 4 Neon / Hydrogen (Medium)` *(or `Gemini Flash (Low)` w/ Graphify)* | Antigravity — `Gemini 4 Argon (Medium)` → `Gemini Flash (Medium)` | **Yes** | Graphify *(if L)* | `Evidence Base` (`E1–En` below) | {{STEP0_STATUS}} |
| `1` | `T1 (New) / T4 (Patch)` | **New:** Antigravity — `Claude Opus 5.5 (High)`<br>**Patch:** Antigravity — `Orchestrator (Default)` | **New:** Antigravity — `Gemini 4 Neon / Hydrogen (High)`<br>**Patch:** Antigravity — `Gemini 4 Argon (Medium)` → ZCode — `GLM-5.4 (Standard)` | **Yes** | — | `.specify/memory/constitution.md` | {{STEP1_STATUS}} |
| `2` | `T1 (Author)` | Antigravity — `Claude Opus 5.5 (High)` *(`XHigh` for multi-role/payment/sec)* | Antigravity — `Gemini 4 Neon / Hydrogen (High)` → ZCode — `GLM-5.4 (Thinking)` | **Yes** | — | `{{SPEC_DIR}}/spec.md` | {{STEP2_STATUS}} |
| `3` | `T2 (Auditor ≠ Step 2)` | Antigravity — `Gemini 4 Neon / Hydrogen (XHigh)` | Antigravity — `Gemini 4 Argon (XHigh)` → ZCode — `GLM-5.4 (Thinking)` *(or `Opus 5.5 (XHigh)` if Step 2 used Gemini)* | **Yes** | EGM *(if L)* | `## Clarifications` in `spec.md` | {{STEP3_STATUS}} |
| `4` | `T4 (Clerk)` | Antigravity — `Gemini Flash (Low)` | ZCode — `GLM-5.3 (Fast / Low)` → Antigravity — `Gemini 4 Argon (Low)` | **Yes** | — | `{{SPEC_DIR}}/checklists/` | {{STEP4_STATUS}} |
| `4b` | `T2 (Auditor ≠ Step 2)` | Antigravity — `Gemini 4 Neon / Hydrogen (High)` *(Turn 2 opt.: `Orchestrator (Default)`)* | Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` *(keep opposite Step 2 family)* | **Yes** | — | Reconciled `spec.md` + `[x]` `checklists/` | {{STEP4B_STATUS}} |
| `5` | `T1 (Architect)` | Antigravity — `Claude Opus 5.5 (XHigh)` *(or `Neon/Hydrogen` for UI-heavy; `Max` if L greenfield/auth/DB)* | Antigravity — `Gemini 4 Neon / Hydrogen (XHigh)` → ZCode — `GLM-5.4 (Thinking)` | **Yes** | Archify *(if schema/auth)* | `{{SPEC_DIR}}/plan.md` (+ `research.md`) | {{STEP5_STATUS}} |
| `6` | `T4 (Clerk)` | Antigravity — `Gemini Flash (Low)` | ZCode — `GLM-5.3 (Fast / Low)` → Antigravity — `Gemini 4 Argon (Low)` | **Yes** | — | `{{SPEC_DIR}}/tasks.md` | {{STEP6_STATUS}} |
| `7` | `T2 (Auditor ≠ Step 5)` | Antigravity — `Gemini 4 Neon / Hydrogen (High)` *(`XHigh` if L / multi-service)* | Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` *(or `Opus 5.5 (High)` if Step 5 used Gemini)* | **Yes** | — | `{{SPEC_DIR}}/analyze.md` + updated Step 7b prompt in `{{PLAYBOOK_PATH}}` *(if findings > 0)* | {{STEP7_STATUS}} |
| `7b` | `T1 / T3 (Remediator)` | Antigravity — `Orchestrator (Default)` *(or `Claude Opus 5.5 (High/XHigh)` for `CRITICAL` arch/sec)* | Antigravity — `Claude Opus 5.5 (High)` → `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` | **Yes** | — | Remediated spec/plan/tasks/checklists + Closure Matrix *(consumes `{{SPEC_DIR}}/analyze.md`)* | {{STEP7B_STATUS}} |
| `8` | `T3 (Builder) + T1 Rescue` | **A (API/DB/E2E):** ZCode `GLM-5.4 (Thinking/Std)`<br>**B (UI/Refactor):** Agy `Orchestrator (Default)`<br>**C (Tests/Lint):** ZCode `GLM-5.3 (Fast/Low)`<br>**D (Rescue):** Agy `Claude Opus 5.5 (XHigh/Max)` | **A:** Agy `Orchestrator (Default)` → `Argon (Med/High)`<br>**B:** Agy `Argon (Med/High)` → ZCode `GLM-5.4 (Thinking)`<br>**C:** Agy `Gemini Flash (Low)` → ZCode `GLM-5.4 (Std)`<br>**D:** Agy `Gemini 4 Neon / Hydrogen (XHigh)` | **Yes / Phase** | Floorplan *(if M/L)* | Branch `{{BRANCH_NAME}}` + `tasks.md` | {{STEP8_STATUS}} |
| `9` | `T2 (Reviewer ≠ Step 8) + T4 Docs` | **A (Review):** Agy `Claude Opus 5.5 (High; XHigh auth/sec)`<br>**B (Gates/Docs):** Agy `Orchestrator (Default)` | **A:** Agy `Gemini 4 Neon / Hydrogen (High; XHigh auth/sec)`<br>**B:** Agy `Gemini Flash (Low)` → ZCode `GLM-5.3 (Fast/Low)` | **Yes** | Floorplan / Archify | PR summary + tracker `Done` | {{STEP9_STATUS}} |

---

## 2. Verified Evidence Base (`E1–En`)

> Populate during **Step 0** using exact `file:line` citations. Never invent requirements or unverified file paths.

- **`E1` — Entrypoints & Existing Behavior:** `<path/to/file>:<line>` — *(summary)*
- **`E2` — Data / API Contract:** `<path/to/contract>:<line>` — *(summary)*
- **`E3` — Security / Auth & Validation Boundaries:** `<path/to/auth>:<line>` — *(summary)*
- **`E4` — Test Harness & Fixtures:** `<path/to/tests>:<line>` — *(summary)*

---

## 3. Active Skills Plan (3-Question Admission Filter)

> Governed by the **3-Question Skill Admission Filter** (`Policy WHAT` vs. `Playbook HOW`) in [skills-catalog.md](../skills-catalog.md) — default `≤ 3` heavy domain skills per step/phase (`4` only if strictly orthogonal; `5+` = split the phase). Copy active Layer 2 skills from [project-context.md]({{PROJECT_CONTEXT_PATH}}) here before running prompts.

- **Step 0 (Audit):** `caveman-explore` *(+ `graphify` if Profile L)*
- **Step 1 (Constitution):** `best-practices`
- **Step 2 (Specify):** `domain-modeling` *(optional)* + *(≤ 2 UI/UX skills from Layer 2 if applicable)*
- **Step 3 (Clarify):** `grilling` *(optional)*
- **Step 4b (Reconcile):** `spec-review-best-practices`, `caveman-review`
- **Step 5 (Plan):** `codebase-design`, `ponytail` *(+ 1 Backend/Auth/Migration skill if applicable)*
- **Step 7 (Analyze):** `spec-review-best-practices`, `caveman-review`
- **Step 7b (Remediate):** Auto-populated per finding by Step 7 in the Step 7b prompt below (`≤ 3` heavy skills/batch — see Finding-to-Skill Routing in Step 7b & [skills-catalog.md](../skills-catalog.md))
- **Step 8 — Phase A (Backend / DB):** `tdd`, `ponytail`, `caveman-commit` *(swap in `nodejs-backend-patterns` / `security-audit` per phase focus, staying within the filter)*
- **Step 8 — Phase B (Frontend / UI):** `accessibility`, `ponytail`, `<ui-stack-skill>`
- **Step 8 — Phase C (E2E / QA):** `webapp-testing`, `a11y-debugging`, `verify-and-stop`
- **Step 9 (Converge):** `speckit-code-review`, `verify-and-stop`, `pr`

---

## Step 0: Pre-Spec Audit *(Evidence Base)*

> **Roster:** `T4 / Long-Context` (see [ai-roster.md](../ai-roster.md)) · **Plug-in:** Graphify if Profile `L` · **New Chat:** Yes
> **Best:** Antigravity — `Gemini 4 Neon / Hydrogen (Medium)` *(or `Gemini Flash (Low)` if Graphify indexed; `High` on messy monorepos)*
> **Fallback (Unavailable / Limit):** Antigravity — `Gemini 4 Argon (Medium)` → `Gemini Flash (Medium)`

```prompt
Read {{PROJECT_CONTEXT_PATH}} and inspect the codebase for {{TICKET_ID}} ({{FEATURE_TITLE}}).

Invoke skills (3-Question Admission Filter):
$caveman-explore

Produce a Verified Evidence Base (E1–En) with exact file:line citations only:
1. Entrypoints, components, routes, and state stores touched by {{FEATURE_TITLE}}.
2. Existing contracts, schemas, validation rules, and error/retry paths.
3. Existing unit/integration/E2E test fixtures and quality gate commands.
4. Any scope fences, frozen contracts, or external dependencies to respect.
Do not edit application code.
```

**Compliance Check:** Every claim cites an observed `file:line`; zero edits to app code.

---

## Step 1: `/speckit-constitution`

> **Roster:** `T1 (New repo)` or `T4 (Verify/Patch)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes
> **Best:** New repo: Antigravity — `Claude Opus 5.5 (High)` *(or `XHigh` for strict greenfield)* · Verify & Patch: Antigravity — `Orchestrator (Default)`
> **Fallback (Unavailable / Limit):** New: Antigravity — `Gemini 4 Neon / Hydrogen (High)` · Patch: Antigravity — `Gemini 4 Argon (Medium)` → ZCode — `GLM-5.4 (Standard)`

```prompt
/speckit-constitution

Read {{PROJECT_CONTEXT_PATH}} and inspect our existing constitution (or starter in templates/constitution.starter.md).

Invoke skills (3-Question Admission Filter):
$best-practices

For {{TICKET_ID}} ({{FEATURE_TITLE}}):
1. Verify all Articles I–VII remain valid with stable Roman numerals and zero structural drift.
2. Confirm Technology Stack and Quality Gates match {{PROJECT_CONTEXT_PATH}}.
3. Propose a PATCH only if wording needs sync — apply edits ONLY after explicit user approval.
```

**Compliance Check:** Articles I–VII intact; no unapproved edits; unrelated files untouched.

---

## Step 2: `/speckit-specify`

> **Roster:** `T1 (Author)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes
> **Best:** Antigravity — `Claude Opus 5.5 (High)` *(`XHigh` for complex multi-role, payment, or security specs)*
> **Fallback (Unavailable / Limit):** Antigravity — `Gemini 4 Neon / Hydrogen (High)` → ZCode — `GLM-5.4 (Thinking)` *(flip Step 3/4b if Step 2 uses Gemini)*

```prompt
/speckit-specify

Read {{PROJECT_CONTEXT_PATH}} and the Evidence Base (E1–En) in this playbook.
Target spec directory: {{SPEC_DIR}}/

Invoke skills (3-Question Admission Filter):
$domain-modeling

Specify {{TICKET_ID}} — {{FEATURE_TITLE}}:
1. Write crisp user stories, testable Functional Requirements (FR-1..N), and measurable Success Criteria (SC-1..N).
2. Explicitly define Out-of-Scope fences and edge-case/error behaviors grounded in E1–En.
3. Include accessibility (WCAG 2.1 AA, 375px floor, keyboard) and security/privacy requirements from the constitution.
```

**Compliance Check:** Spec contains zero implementation guesswork; out-of-scope boundaries explicit; FR/SC testable.

---

## Step 3: `/speckit-clarify`

> **Roster:** `T2 (Auditor — opposite family from Step 2)` (see [ai-roster.md](../ai-roster.md)) · **Plug-in:** EGM if Profile `L` · **New Chat:** Yes
> **Best:** Antigravity — `Gemini 4 Neon / Hydrogen (XHigh)`
> **Fallback (Unavailable / Limit):** Antigravity — `Gemini 4 Argon (XHigh)` → ZCode — `GLM-5.4 (Thinking)` *(or `Claude Opus 5.5 (XHigh)` if Step 2 used Gemini)*

```prompt
/speckit-clarify

Read {{PROJECT_CONTEXT_PATH}} and {{SPEC_DIR}}/spec.md.

Invoke skills (3-Question Admission Filter):
$grilling

Audit {{SPEC_DIR}}/spec.md with fresh eyes (Author ≠ Auditor):
1. Surface ambiguous requirements, missing failure/retry states, authorization gaps, and data-lifecycle edge cases.
2. Ask up to 5 high-leverage clarification questions with recommended answers.
3. Record settled answers into `## Clarifications` inside {{SPEC_DIR}}/spec.md.
```

**Compliance Check:** High-risk ambiguities resolved before planning; `## Clarifications` persisted in `spec.md`.

---

## Step 4: `/speckit-checklist`

> **Roster:** `T4 (Clerk)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes
> **Best:** Antigravity — `Gemini Flash (Low)`
> **Fallback (Unavailable / Limit):** ZCode — `GLM-5.3 (Fast / Low)` → Antigravity — `Gemini 4 Argon (Low)`

```prompt
/speckit-checklist

Read {{PROJECT_CONTEXT_PATH}}, our constitution, and {{SPEC_DIR}}/spec.md.
Generate binary `[ ]` reviewer verification gates inside {{SPEC_DIR}}/checklists/ covering functional behavior, edge cases, security/authz, accessibility, and documentation parity.
```

**Compliance Check:** Checklist items are binary and testable; reviewer-owned `[ ]` markers left unchecked.

---

## Step 4b: Spec-Checklist Reconciliation Gate *(Pre-Plan Audit)*

> **Roster:** `T2 (Auditor — opposite family from Step 2)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes · **Profile S:** Skipped
> **Best:** Antigravity — `Gemini 4 Neon / Hydrogen (High)` *(bump to `XHigh` on Profile `L`; Turn 2 optional: `Orchestrator (Default)`)*
> **Fallback (Unavailable / Limit):** Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` *(keep opposite Step 2 family)*

```prompt
/speckit-reconcile

Read {{PROJECT_CONTEXT_PATH}}, `.specify/memory/constitution.md`, {{SPEC_DIR}}/spec.md, and all files in {{SPEC_DIR}}/checklists/.

Invoke skills (3-Question Admission Filter):
$spec-review-best-practices
$caveman-review

Run a 2-turn human-in-the-loop reconciliation before Step 5 (/speckit-plan):

Turn 1 — Read-only Audit (DO NOT edit files or check off boxes yet):
1. Cross-check every `[ ]` item in {{SPEC_DIR}}/checklists/ against {{SPEC_DIR}}/spec.md and `.specify/memory/constitution.md`.
2. Flag every gap, contradiction, unmeasurable success criterion, phantom feature, or constitution mismatch, and propose concrete wording/requirement fixes.

Turn 2 — Apply & Gate (ONLY after explicit user approval of product/scope decisions):
1. Apply approved fixes to {{SPEC_DIR}}/spec.md (and fix any stale article/requirement citations in {{SPEC_DIR}}/checklists/).
2. Re-verify every checklist item against the updated spec and toggle `[x]` ONLY on items that truly pass.
```

**Compliance Check:** Zero unaddressed `HIGH`/`CRITICAL` gaps; `100%` of checklist items `[x]` (or explicitly waived with rationale) before Step 5 (`/speckit-plan`).

---

## Step 5: `/speckit-plan`

> **Roster:** `T1 (Architect)` (see [ai-roster.md](../ai-roster.md)) · **Plug-in:** Archify if schema/auth changes · **New Chat:** Yes
> **Best:** Antigravity — `Claude Opus 5.5 (XHigh)` *(or `Gemini 4 Neon / Hydrogen` for UI-heavy; `Max` for Profile `L` greenfield/auth/DB; `High` for Profile `S`)*
> **Fallback (Unavailable / Limit):** Antigravity — `Gemini 4 Neon / Hydrogen (XHigh)` → ZCode — `GLM-5.4 (Thinking)`

```prompt
/speckit-plan

Read {{PROJECT_CONTEXT_PATH}}, our constitution, and {{SPEC_DIR}}/spec.md.

Invoke skills (3-Question Admission Filter):
$codebase-design
$ponytail

Produce {{SPEC_DIR}}/plan.md (and research.md if needed):
1. Design the smallest complete architecture reusing existing repo helpers, contracts, and patterns.
2. Define exact file seams, API/DB contracts, error handling, and test strategy (unit + integration + E2E).
3. Break execution into verification-gated phases with explicit acceptance checks before advancing.
```

**Compliance Check:** Plan avoids overbuilding/duplication; contract parity explicit; phase gates match `project-context.md`.

---

## Step 6: `/speckit-tasks`

> **Roster:** `T4 (Clerk)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes
> **Best:** Antigravity — `Gemini Flash (Low)`
> **Fallback (Unavailable / Limit):** ZCode — `GLM-5.3 (Fast / Low)` → Antigravity — `Gemini 4 Argon (Low)`

```prompt
/speckit-tasks

Read {{SPEC_DIR}}/spec.md and {{SPEC_DIR}}/plan.md.
Generate a dependency-ordered {{SPEC_DIR}}/tasks.md with numbered tasks (`T001–T0NN`) grouped into the phases from plan.md, noting exact target files and deterministic verification commands per phase.
```

**Compliance Check:** Every `T00X` maps cleanly to `plan.md` phases and `FR`/`SC` requirements.

---

## Step 7: `/speckit-analyze`

> **Roster:** `T2 (Auditor — opposite family from Step 5)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes
> **Best:** Antigravity — `Gemini 4 Neon / Hydrogen (High)` *(`XHigh` on Profile `L` / multi-service contracts)*
> **Fallback (Unavailable / Limit):** Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` *(or `Claude Opus 5.5 (High)` if Step 5 used Gemini)*

```prompt
/speckit-analyze

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, {{SPEC_DIR}}/tasks.md, {{SPEC_DIR}}/checklists/, and {{PLAYBOOK_PATH}} (Step 7b prompt section).

Invoke skills (3-Question Admission Filter):
$spec-review-best-practices
$caveman-review

Perform a cross-artifact parity audit (READ-ONLY for all Spec-Kit & codebase artifacts — findings are executed in Step 7b):
- Write Boundary (overrides `/speckit-analyze`'s default chat-only rule): DO NOT edit `spec.md`, `plan.md`, `tasks.md`, `checklists/`, `constitution.md`, any application code, or any other section of `{{PLAYBOOK_PATH}}`. The ONLY allowed file writes when findings >= 1 are:
  (a) creating/overwriting `{{SPEC_DIR}}/analyze.md`, and
  (b) updating ONLY the skills-per-finding block inside the Step 7b (`/speckit-remediate`) `prompt` in `{{PLAYBOOK_PATH}}`.
1. Verify 100% FR/SC/Constitution coverage across spec ↔ plan ↔ tasks ↔ checklists (zero orphan requirements).
2. Hunt for contract mismatches, security/a11y omissions, missing edge/error states, or over-engineered layers.
3. If findings >= 1, write the complete structured report to `{{SPEC_DIR}}/analyze.md` using this Markdown structure:
   - Header: `# Step 7 Analyze Report — {{TICKET_ID}} ({{FEATURE_TITLE}})`, `Date`, `Spec Dir: {{SPEC_DIR}}/`, and `Severity Summary` table (`CRITICAL | HIGH | MEDIUM | LOW | Total`).
   - Findings (`F-01..F-NN`), grouped by severity (`CRITICAL` → `HIGH` → `MEDIUM` → `LOW`), where EVERY finding includes:
     - `ID` (`F-01..F-NN`)
     - `Severity` (`CRITICAL`, `HIGH`, `MEDIUM`, `LOW`)
     - `Where`: Exact artifact path + line range / section heading / requirement or task ID (e.g., `{{SPEC_DIR}}/spec.md:L42-L55 (FR-3)`)
     - `Finding / Gap Description`: Concise description of the mismatch, omission, or risk
     - `Project-Specific Recommendation`: Concrete fix grounded in `{{PROJECT_CONTEXT_PATH}}` stack, helpers, and quality gates
     - `Best Skills to Use`: Specific matching skills from `skills-catalog.md` + active Layer 2 packs in `{{PROJECT_CONTEXT_PATH}}` (following the 3-Question Admission Filter) for Step 7b execution
4. If findings >= 1, update ONLY the skills-per-finding block inside the Step 7b (`/speckit-remediate`) `prompt` in `{{PLAYBOOK_PATH}}`:
   - Replace the placeholder skill lines with EVERY finding (`F-01..F-NN`) and its exact `$skill-name` invocation(s) matching `Best Skills to Use` in `{{SPEC_DIR}}/analyze.md` (write `None (clarity/policy only)` only if a finding genuinely requires no domain skill).
   - Group findings into numbered domain batch(es) respecting the 3-Question Admission Filter (`≤ 3` unique heavy domain skills per batch; split into separate batches if findings span unrelated domains):
     - Batch 1 (<Domain> — invoke: $<skill-a>, $<skill-b>):
       - F-01 (<SEVERITY>): $<skill-a>, $<skill-b>
       - F-02 (<SEVERITY>): $<skill-a>
   - Leave the rest of the Step 7b prompt and every other section of `{{PLAYBOOK_PATH}}` unchanged.
5. Chat Output Rule:
   - If findings >= 1: Do NOT dump the full findings report in chat; reply only with a brief summary (severity counts, path `{{SPEC_DIR}}/analyze.md`, and confirmation that the Step 7b prompt in `{{PLAYBOOK_PATH}}` was updated with per-finding skills).
   - If 0 findings exist across all severities: Do NOT create `{{SPEC_DIR}}/analyze.md` and do NOT edit `{{PLAYBOOK_PATH}}`; confirm 0 findings in chat and mark Step 7b `⏭️ Skipped (Zero Findings)`.
```

**Compliance Check:** Spec/plan/tasks/checklists/constitution and app code remain untouched. When findings >= 1, `{{SPEC_DIR}}/analyze.md` exists with every finding (`F-01..F-NN`) containing severity, exact location (`file:line` / section / ID), project-specific recommendation, and best skills, AND the Step 7b (`/speckit-remediate`) prompt in `{{PLAYBOOK_PATH}}` is updated with the exact `$skill` mapping for every finding (`≤ 3` heavy domain skills/batch), while chat contains only the brief summary + updated file paths. If 0 findings exist across all severities, no `analyze.md` file is created, `{{PLAYBOOK_PATH}}` is unchanged, Step 7b is marked `⏭️ Skipped (Zero Findings)`, and you proceed to Step 8.

---

## Step 7b: Analyze Remediation Gate *(Pre-Implement Findings Execution)*

> **Roster:** `T1 / T3 (Remediator)` (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes · **Profile S:** Skipped *(or skip if Step 7 reports `0` findings)*
> **Best:** Antigravity — `Orchestrator (Default)` *(or direct `Claude Opus 5.5 (High / XHigh)` for `CRITICAL` architecture/security redesigns; `Medium` for `MEDIUM`/`LOW`-only batches)*
> **Fallback (Unavailable / Limit):** Antigravity — `Claude Opus 5.5 (High)` → Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)`

**Finding-to-Skill Routing (`≤ 3` heavy domain skills/batch; pull matching Layer 2 packs from [project-context.md]({{PROJECT_CONTEXT_PATH}})):**
| Step 7 Finding Domain | Best Skills to Invoke |
| :--- | :--- |
| Architecture / Scope / Refactor | `codebase-design`, `ponytail`, `safe-refactor` |
| API / Backend / DB / Migrations | `nodejs-backend-patterns`, `error-handling-patterns`, `database-migration` *(+ active DB host skill)* |
| Auth / Security / Validation | `security-audit` *(+ active auth pack in `project-context.md`)* |
| Frontend / UI / A11y / CWV | `accessibility`, `web-design-guidelines` *(or `core-web-vitals`)* + active UI stack skill |
| Spec / Contract / Checklist / Tests | `domain-modeling`, `tdd`, `verify-and-stop` |

```prompt
/speckit-remediate

Read {{PROJECT_CONTEXT_PATH}}, `.specify/memory/constitution.md`, {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, {{SPEC_DIR}}/tasks.md, {{SPEC_DIR}}/checklists/, and {{SPEC_DIR}}/analyze.md.

Invoke the Step 7 skills mapped to each finding (auto-populated by Step 7 from `{{SPEC_DIR}}/analyze.md`; 3-Question Admission Filter — `≤ 3` heavy skills/batch; run separate domain batches if findings span unrelated domains):
- Batch 1 (<Domain> — invoke: $<selected-skill-1>, $<selected-skill-2>):
  - F-01 (<SEVERITY>): $<selected-skill-1>, $<selected-skill-2>
  - F-02 (<SEVERITY>): $<selected-skill-1>

Severity Disposition Policy:
- `CRITICAL` & `HIGH`: Mandatory fix before Step 8.
- `MEDIUM`: Execute recommended fix by default (or explicitly defer with rationale after user approval).
- `LOW`: Batch-apply safe clarity/cleanup/ordering fixes, or mark `Deferred` with 1-line rationale so zero findings are silently dropped.

Execute in 2 phases before cutting branch `{{BRANCH_NAME}}`:
Phase 1 — Triage & Approval (read-only if product/scope trade-offs exist):
1. Confirm disposition (`Fix` vs. `Defer`) for every finding `F-01..F-NN` and verify the pre-populated per-finding skill batch(es) above.
2. Pause for explicit user approval on any product/scope decision or proposed deferral.

Phase 2 — Execute & Sync Artifacts:
1. Apply approved remediations cleanly across {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, {{SPEC_DIR}}/tasks.md, and {{SPEC_DIR}}/checklists/ using each finding's mapped skills (preserving requirement/task IDs and ordering; DO NOT write Step 8 production app code here).
2. Re-verify cross-artifact parity and output a **Findings Closure Matrix** (`ID | Severity | Skills Used | Resolution | Updated Artifacts | Status`).
```

**Compliance Check:** `100%` of `CRITICAL`/`HIGH` findings resolved; every `MEDIUM`/`LOW` finding either resolved or explicitly deferred with rationale in `Decisions`; `spec ↔ plan ↔ tasks ↔ checklists` 100% synchronized before cutting branch `{{BRANCH_NAME}}` for Step 8.

---

## Step 8: `/speckit-implement` *(Phased + Gated)*

> **Roster** (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes, **one fresh session per phase**:
> - **A. `T3 Builder — Core/API/DB/E2E`:** Best `ZCode — GLM-5.4 (Thinking on complex / Standard on CRUD)` · Fallback `Antigravity — Orchestrator (Default)` → `Gemini 4 Argon (Medium / High)`
> - **B. `T3 Builder — Multi-file UI/Refactor`:** Best `Antigravity — Orchestrator (Default)` · Fallback `Antigravity — Gemini 4 Argon (Medium / High)` → `ZCode — GLM-5.4 (Thinking)`
> - **C. `T3/T4 — Unit tests & lint`:** Best `ZCode — GLM-5.3 (Fast / Low)` · Fallback `Antigravity — Gemini Flash (Low)` → `ZCode — GLM-5.4 (Standard)`
> - **D. `T1 Rescue — 2-Strike Escalation (1 turn only)`:** Best `Antigravity — Claude Opus 5.5 (XHigh / Max)` · Fallback `Antigravity — Gemini 4 Neon / Hydrogen (XHigh)`

```prompt
/speckit-implement

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/plan.md, and {{SPEC_DIR}}/tasks.md.
Execute ONLY Phase <N> (`T00X–T00Y`) from `{{SPEC_DIR}}/tasks.md` on branch `{{BRANCH_NAME}}` (cut from an up-to-date `main`).

Invoke skills for THIS phase ONLY (3-Question Admission Filter):
$<phase-skill-1>
$<phase-skill-2>
$caveman-commit

Rules:
1. Follow TDD / minimal diff; preserve existing helpers and unrelated comments, and follow Article VII documentation hygiene (high-signal JSDoc/docstrings explaining intent/invariants; no zero-value @param boilerplate).
2. Run ALL binding quality gates from {{PROJECT_CONTEXT_PATH}} after completing the phase.
3. 2-Strike Escalation: if the same bug or test fails twice, STOP looping and hand exact error + diff to your T1 Rescue model (see ai-roster.md) for 1 diagnostic turn.
4. On GREEN: mark `T00X–T00Y` complete in tasks.md, propose one concise Conventional Commit message (`<type>(<scope>): <summary>` referencing `T00X–T00Y` and `{{TICKET_ID}}`), and STOP for approval before committing.
```

**Compliance Check:**
- All deterministic gates green at every phase boundary; zero weakened/deleted tests.
- If Profile `M` or `L`, run **Floorplan** `refresh.mjs` + Health Check after UI + API phases land.
- `.specify/`, `specs/`, and `playbooks/` remain outside the target app PR.

---

## Step 9: `/speckit-converge`

> **Roster** (see [ai-roster.md](../ai-roster.md)) · **New Chat:** Yes:
> - **9A. `T2 (Reviewer ≠ Step 8)` — Diff & Security Review:** Best `Antigravity — Claude Opus 5.5 (High; XHigh for security/auth)` · Fallback `Antigravity — Gemini 4 Neon / Hydrogen (High; XHigh for security/auth)` *(keep opposite Step 8 family)*
> - **9B. `T4` — Gates, Tracker & Docs:** Best `Antigravity — Orchestrator (Default)` · Fallback `Antigravity — Gemini Flash (Low)` → `ZCode — GLM-5.3 (Fast / Low)`

```prompt
/speckit-converge

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/tasks.md, {{SPEC_DIR}}/checklists/, and templates/pr-summary.template.md.

Invoke skills (3-Question Admission Filter):
$speckit-code-review
$verify-and-stop
$pr

Converge {{SPEC_DIR}}/:
1. Audit the full branch diff (`git diff main...HEAD`) for correctness, security, accessibility, minimal scope, and constitution compliance.
2. Re-execute every binding quality gate and checklist verification fresh on the exact final commit SHA (record exact denominators).
3. Update tracker.md and this playbook's Artifact Map, Session Log, and Telemetry Log.
4. Draft the final PR title (Conventional Commits, `≤ 72` chars, e.g. `feat(scope): imperative summary`) and PR body using templates/pr-summary.template.md (and `$pr` formatting), separating SOURCE / LOCAL / CI / STAGING / ACCEPTANCE and listing anything Not Verified honestly.
```

**Compliance Check:** All checklist items re-verified on exact final commit SHA; PR summary strictly honest; tracker updated.

---

## Journal

### Decisions
- `{{DATE}}` — Initialized `{{TICKET_ID}}` (`Profile {{PROFILE}}`) from `feature-playbook.template.md`.

### Session Log
- `{{DATE}}` — Playbook generated (`{{BRANCH_NAME}}`).

### Cost & Rework Telemetry Log

> Track across 3–5 features, then inspect in [guides/token-hygiene.md](../guides/token-hygiene.md) to tune `ai-roster.md`.

| Step | Tool / Model Used (Best or Fallback) | Effort | Turns / Notes | Rework Needed? |
| :---: | :--- | :--- | :--- | :--- |
| `0` | | | | |
| `1` | | | | |
| `2` | | | | |
| `3` | | | | |
| `4` | | | | |
| `4b` | | | | |
| `5` | | | | |
| `6` | | | | |
| `7` | | | | |
| `7b` | | | | |
| `8` | | | | |
| `9` | | | | |

### Open Questions
- *(Record unresolved questions for Step 3 `/speckit-clarify` here.)*

### Next Action
Start **Step 0** (or **Step 2** if `Profile S`) in a fresh chat session using the prompt above.
