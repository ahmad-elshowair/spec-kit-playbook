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

## 0. Feature Brief

> Pre-seeded during intake (`speckit-playbook new` or manually before Step 0/2). Delete whichever **Core Scope** sub-block doesn't apply (`Feature` vs. `Bugfix / Hotfix`).

- **Intake Type:** *(Feature | Bugfix / Hotfix)*
- **Problem Statement / Feature Summary:** *(What problem are we solving, and why now?)*
- **Target Personas & Core Use Cases:** *(For **Feature** intakes — who uses this, and what are the primary flows?)*
  1. *(Primary persona & use case)*
  2. *(Secondary persona / edge flow)*
- **Bugfix / Hotfix Details *(use instead of Personas/Use Cases for bug intakes)*:**
  - **Reproduction Steps:** *(1 → 2 → 3)*
  - **Expected vs. Actual:** *(Expected behavior vs. observed failure)*
  - **Blast Radius:** *(Affected users, endpoints, data, or environments)*
  - **Regression Test Target:** *(Test file / assertion that fails before the fix and passes after)*
- **Explicit Non-Goals / Out-of-Scope Fences:** *(What this ticket will NOT change)*
- **Constitution / Governance Delta:** *(Feature-specific rules beyond active Articles in `.specify/memory/constitution.md`, or `None`)*
- **Verification & Acceptance Targets:** *(Key measurable outcomes, gates, or target metrics)*

---

## 1. Artifact Map & AI Execution Matrix

> **Rules:**
> 1. Open a **fresh chat session** wherever `New Chat?` is **Yes** — disk artifacts (`spec.md`, `plan.md`, `tasks.md`, `analyze.md`) are your compressed memory.
> 2. This playbook is **tool- and model-agnostic**. Every row specifies a **Cognitive Tier (`T1–T4`)** and **Reasoning Depth (`Low / Medium / High / Max`)**. Map each tier to whatever AI coding tool, agent, cloud model, or local LLM you use in [project-context.md]({{PROJECT_CONTEXT_PATH}}) Section 8 (see [ai-roster.md](../ai-roster.md) for optional presets). If a fallback switches the Author family in Steps `2`, `5`, or `8`, flip the paired Auditor/Reviewer so `Author ≠ Auditor`.
> 3. **Reviewer Rule:** Items inside `checklists/` are reviewer-owned (`[ ]` / `[x]`); Step 4 leaves all items unchecked (`[ ]`), and items are only toggled to `[x]` during **Step 4b** (after human-approved spec fixes) or **Step 9** (final verification).

| Step | Cognitive Tier & Role | Reasoning Depth | Tool / Model Slot *(from §8)* | Fallback *(if unavailable / quota limit)* | New Chat? | Plug-in | Output | Status |
| :---: | :--- | :--- | :--- | :--- | :---: | :--- | :--- | :--- |
| `0` | `T4` Long-Context Scout | `Medium` *(or `Low` w/ Graphify)* | `T4 Primary` | `T4 Secondary` → `T3 Fast` | **Yes** | Graphify *(if L)* | `Evidence Base` (`E1–En` below) | {{STEP0_STATUS}} |
| `1` | `T1` (New) / `T4` (Patch) | **New:** `High` · **Patch:** `Medium` | **New:** `T1 Primary` · **Patch:** `T4 Primary` | **New:** `T1 Secondary` · **Patch:** `T3 Standard` | **Yes** | — | `.specify/memory/constitution.md` | {{STEP1_STATUS}} |
| `2` | `T1` Author | `High` *(`Max` for multi-role/payment/sec)* | `T1 Primary` | `T1 Secondary` *(flip Step 3/4b if family switches)* | **Yes** | — | `{{SPEC_DIR}}/spec.md` | {{STEP2_STATUS}} |
| `3` | `T2` Auditor *(≠ Step 2)* | `High / Max` | `T2 Primary` | `T2 Secondary` *(keep ≠ Step 2 family)* | **Yes** | EGM *(if L)* | `## Clarifications` in `spec.md` | {{STEP3_STATUS}} |
| `4` | `T4` Clerk | `Low` | `T4 Fast` | `T4 Secondary` → `T3 Fast` | **Yes** | — | `{{SPEC_DIR}}/checklists/` | {{STEP4_STATUS}} |
| `4b` | `T2` Auditor *(≠ Step 2)* | `High` *(`Max` on Profile L)* | `T2 Primary` | `T2 Secondary` *(keep ≠ Step 2 family)* | **Yes** | — | Reconciled `spec.md` + `[x]` `checklists/` | {{STEP4B_STATUS}} |
| `5` | `T1` Architect | `High / Max` *(`Medium` for Profile S)* | `T1 Primary` | `T1 Secondary` *(flip Step 7 if family switches)* | **Yes** | Archify *(if schema/auth)* | `{{SPEC_DIR}}/plan.md` (+ `research.md`; + Step 8 prompts if Profile S) | {{STEP5_STATUS}} |
| `6` | `T4` Clerk | `Low` *(`Medium` if 5+ phases)* | `T4 Fast` | `T4 Secondary` → `T3 Fast` | **Yes** | — | `{{SPEC_DIR}}/tasks.md` + Step 8 phase prompts in `{{PLAYBOOK_PATH}}` | {{STEP6_STATUS}} |
| `7` | `T2` Auditor *(≠ Step 5)* | `High` *(`Max` on L / multi-service)* | `T2 Primary` | `T2 Secondary` *(keep ≠ Step 5 family)* | **Yes** | — | `{{SPEC_DIR}}/analyze.md` + updated Step 7b prompt *(if findings > 0)* | {{STEP7_STATUS}} |
| `7b` | `T1 / T3` Remediator | `Medium / High` *(`Max` for `CRITICAL`)* | `T3 Primary` *(or `T1 Primary` for `CRITICAL`)* | `T1 Secondary` → `T3 Secondary` | **Yes** | — | Remediated spec/plan/tasks/checklists + Closure Matrix | {{STEP7B_STATUS}} |
| `8` | `T3` Builder + `T1` Rescue | **A (API/DB/E2E):** `Medium / High`<br>**B (UI/Refactor):** `Medium`<br>**C (Tests/Lint):** `Low`<br>**D (Rescue):** `Max` | **A:** `T3A Builder`<br>**B:** `T3B Builder`<br>**C:** `T3C Fast`<br>**D:** `T1 Rescue` | **A:** `T3B` → `T3 Secondary`<br>**B:** `T3A` → `T3 Secondary`<br>**C:** `T4 Fast` → `T3A`<br>**D:** `T2 Primary (Max)` | **Yes / Phase** | Floorplan *(if M/L)* | Branch `{{BRANCH_NAME}}` + `tasks.md` *(via Per-Phase Prompts below)* | {{STEP8_STATUS}} |
| `9` | `T2` Reviewer *(≠ Step 8)* + `T4` Docs | **A (Review):** `High` *(`Max` auth/sec)*<br>**B (Gates/Docs):** `Low / Medium` | **A:** `T2 Reviewer`<br>**B:** `T4 Docs` | **A:** `T2 Secondary` *(keep ≠ Step 8 family)*<br>**B:** `T4 Fast` → `T3C Fast` | **Yes** | Floorplan / Archify | PR summary + tracker `Done` | {{STEP9_STATUS}} |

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
- **Step 8 (Implement — Phased by Category):** Auto-populated per phase by Step 6 (synced by Step 7b; or by Step 5 on Profile `S`) in the Step 8 Phase Index & Per-Phase Prompts below (`≤ 3` heavy domain skills/phase + `caveman-commit` — see Task Category Routing in Step 8 & [skills-catalog.md](../skills-catalog.md))
- **Step 9 (Converge):** `9A`: `speckit-code-review` + *1–2 diff-matched depth lenses (`≤ 3` heavy — see Step 9 Review Routing in [skills-catalog.md](../skills-catalog.md))* · `9B`: `verify-and-stop`, `pr`

---

## Step 0: Pre-Spec Audit *(Evidence Base)*

> **Tier & Role:** `T4 — Long-Context Scout` · **Reasoning Depth:** `Medium` *(or `Low` if Graphify indexed; `High` on messy monorepos)* · **Plug-in:** Graphify if Profile `L` · **New Chat:** Yes
> **Tool / Model Slot:** `T4 Primary` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; optional presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T4 Secondary` → `T3 Fast`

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

> **Tier & Role:** `T1 (New repo)` or `T4 (Verify/Patch)` · **Reasoning Depth:** `High` (New) / `Medium` (Patch) · **New Chat:** Yes
> **Tool / Model Slot:** `T1 Primary` (New) / `T4 Primary` (Patch) *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T1 Secondary` (New) / `T3 Standard` (Patch)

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

> **Tier & Role:** `T1 — Author` · **Reasoning Depth:** `High` *(`Max` for multi-role, payment, or security specs)* · **New Chat:** Yes
> **Tool / Model Slot:** `T1 Primary` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T1 Secondary` *(if fallback changes Author family, flip Step 3/4b so `Author ≠ Auditor`)*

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

> **Tier & Role:** `T2 — Auditor (≠ Step 2 family)` · **Reasoning Depth:** `High / Max` · **Plug-in:** EGM if Profile `L` · **New Chat:** Yes
> **Tool / Model Slot:** `T2 Primary` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T2 Secondary` *(keep opposite family from Step 2; if single-model stack, run in a fresh adversarial session)*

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

> **Tier & Role:** `T4 — Clerk` · **Reasoning Depth:** `Low` · **New Chat:** Yes
> **Tool / Model Slot:** `T4 Fast` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T4 Secondary` → `T3 Fast`

```prompt
/speckit-checklist

Read {{PROJECT_CONTEXT_PATH}}, our constitution, and {{SPEC_DIR}}/spec.md.
Generate binary `[ ]` reviewer verification gates inside {{SPEC_DIR}}/checklists/ covering functional behavior, edge cases, security/authz, accessibility, and documentation parity.
```

**Compliance Check:** Checklist items are binary and testable; reviewer-owned `[ ]` markers left unchecked.

---

## Step 4b: Spec-Checklist Reconciliation Gate *(Pre-Plan Audit)*

> **Tier & Role:** `T2 — Auditor (≠ Step 2 family)` · **Reasoning Depth:** `High` *(`Max` on Profile `L`; Turn 2 may use `T3 Standard`)* · **New Chat:** Yes · **Profile S:** Skipped
> **Tool / Model Slot:** `T2 Primary` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T2 Secondary` *(keep opposite family from Step 2)*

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

> **Tier & Role:** `T1 — Architect` · **Reasoning Depth:** `High / Max` *(`Medium` on Profile `S`)* · **Plug-in:** Archify if schema/auth changes · **New Chat:** Yes
> **Tool / Model Slot:** `T1 Primary` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T1 Secondary` *(if fallback changes Author family, flip Step 7 so `Author ≠ Auditor`)*

```prompt
/speckit-plan

Read {{PROJECT_CONTEXT_PATH}}, our constitution, and {{SPEC_DIR}}/spec.md.

Invoke skills (3-Question Admission Filter):
$codebase-design
$ponytail

Produce {{SPEC_DIR}}/plan.md (and research.md if needed):
1. Design the smallest complete architecture reusing existing repo helpers, contracts, and patterns.
2. Define exact file seams, API/DB contracts, error handling, and test strategy (unit + integration + E2E).
3. Break execution into verification-gated phases grouped around coherent task categories (so each Step 8 phase stays within `≤ 3` heavy domain skills) with explicit acceptance checks before advancing.
4. Profile S only (since Step 6 is skipped): also read {{PLAYBOOK_PATH}} (Step 8 section) and populate the Step 8 Phase Index & Per-Phase Prompts directly from `plan.md` using the Step 8 Task Category-to-Skill Routing Table.
```

**Compliance Check:** Plan avoids overbuilding/duplication; contract parity explicit; phase gates match `project-context.md`.

---

## Step 6: `/speckit-tasks`

> **Tier & Role:** `T4 — Clerk` · **Reasoning Depth:** `Low` *(`Medium` if feature has 5+ multi-category phases)* · **New Chat:** Yes
> **Tool / Model Slot:** `T4 Fast` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T4 Secondary` → `T3 Fast`

```prompt
/speckit-tasks

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, and {{PLAYBOOK_PATH}} (Step 8 section).

Write Boundary: ONLY create/update `{{SPEC_DIR}}/tasks.md` and the `### Step 8 Phase Index` + `### Step 8 Per-Phase Prompts` subsections inside `## Step 8` of `{{PLAYBOOK_PATH}}`. Leave the Step 8 Roster, Category Routing Table, Compliance Check, and every other section of `{{PLAYBOOK_PATH}}` untouched.

1. Generate dependency-ordered `{{SPEC_DIR}}/tasks.md` with numbered tasks (`T001–T0NN`) grouped into category-aligned phases (`Phase 1..Phase N`), tagging every phase and task with its **Category** (matching Step 8's Task Category Routing Table), exact target files, and deterministic verification commands. Split any phase whose mixed task categories would require `> 3` heavy domain skills.
2. Replace the starter rows in `### Step 8 Phase Index` and replace the starter phase subsections in `### Step 8 Per-Phase Prompts` inside `{{PLAYBOOK_PATH}}` with concrete `#### Phase 1` .. `#### Phase N` blocks matching `{{SPEC_DIR}}/tasks.md` 1:1 — each containing:
   - Task IDs (`T00X–T00Y`), Primary Category, and recommended Builder Track (`8A` / `8B` / `8C`) with Best & Fallback model/effort from the Step 8 Roster.
   - Exact `$skill-name` invocations from the Step 8 Category-to-Skill Routing Table + active Layer 2 packs in `{{PROJECT_CONTEXT_PATH}}` (`≤ 3` heavy domain skills + `$caveman-commit`; include per-task-range category → `$skill` lines whenever a phase combines 2 closely-coupled categories).
   - Exact phase verification gate commands and the 4 standard Step 8 implementation rules.
```

**Compliance Check:** Every `T00X` maps cleanly to `plan.md` phases and `FR`/`SC` requirements; `### Step 8 Phase Index` and `### Step 8 Per-Phase Prompts` in `{{PLAYBOOK_PATH}}` match `{{SPEC_DIR}}/tasks.md` 1:1 with valid `≤ 3` heavy skills/phase and appropriate `8A`/`8B`/`8C` builder tracks.

---

## Step 7: `/speckit-analyze`

> **Tier & Role:** `T2 — Auditor (≠ Step 5 family)` · **Reasoning Depth:** `High` *(`Max` on Profile `L` / multi-service contracts)* · **New Chat:** Yes
> **Tool / Model Slot:** `T2 Primary` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; presets in [ai-roster.md](../ai-roster.md))*
> **Fallback (Unavailable / Limit):** `T2 Secondary` *(keep opposite family from Step 5)*

```prompt
/speckit-analyze

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, {{SPEC_DIR}}/tasks.md, {{SPEC_DIR}}/checklists/, and {{PLAYBOOK_PATH}} (Step 7b & Step 8 sections).

Invoke skills (3-Question Admission Filter):
$spec-review-best-practices
$caveman-review

Perform a cross-artifact parity audit (READ-ONLY for all Spec-Kit & codebase artifacts — findings are executed in Step 7b):
- Write Boundary (overrides `/speckit-analyze`'s default chat-only rule): DO NOT edit `spec.md`, `plan.md`, `tasks.md`, `checklists/`, `constitution.md`, any application code, or any other section of `{{PLAYBOOK_PATH}}`. The ONLY allowed file writes when findings >= 1 are:
  (a) creating/overwriting `{{SPEC_DIR}}/analyze.md`, and
  (b) updating ONLY the skills-per-finding block inside the Step 7b (`/speckit-remediate`) `prompt` in `{{PLAYBOOK_PATH}}`.
1. Verify 100% FR/SC/Constitution coverage across spec ↔ plan ↔ tasks ↔ checklists (zero orphan requirements), and verify Step 8's Phase Index & Per-Phase Prompts in `{{PLAYBOOK_PATH}}` match `{{SPEC_DIR}}/tasks.md` 1:1 (every task covered, valid Layer 2 skills from `{{PROJECT_CONTEXT_PATH}}`, `≤ 3` heavy skills/phase, appropriate `8A`/`8B`/`8C` builder track).
2. Hunt for contract mismatches, security/a11y omissions, missing edge/error states, over-engineered layers, or Step 8 phase/skill mismatches (log any mismatch as a finding for Step 7b).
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

> **Tier & Role:** `T1 / T3 — Remediator` · **Reasoning Depth:** `Medium / High` *(`Max` for `CRITICAL` architecture/security redesigns)* · **New Chat:** Yes · **Profile S:** Skipped *(or skip if Step 7 reports `0` findings)*
> **Tool / Model Slot:** `T3 Primary` *(or `T1 Primary` for `CRITICAL` findings; from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8)*
> **Fallback (Unavailable / Limit):** `T1 Secondary` → `T3 Secondary`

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
1. Apply approved remediations cleanly across {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, {{SPEC_DIR}}/tasks.md, and {{SPEC_DIR}}/checklists/ using each finding's mapped skills (preserving requirement/task IDs and ordering; DO NOT write Step 8 production app code here). If `{{SPEC_DIR}}/tasks.md` phases, task IDs, categories, or Step 8 skill mappings changed, re-sync the Step 8 Phase Index and Per-Phase Prompts in `{{PLAYBOOK_PATH}}` to match `tasks.md` 1:1.
2. Re-verify cross-artifact parity and output a **Findings Closure Matrix** (`ID | Severity | Skills Used | Resolution | Updated Artifacts | Status`).
```

**Compliance Check:** `100%` of `CRITICAL`/`HIGH` findings resolved; every `MEDIUM`/`LOW` finding either resolved or explicitly deferred with rationale in `Decisions`; `spec ↔ plan ↔ tasks ↔ checklists` 100% synchronized and Step 8 Phase Index / Per-Phase Prompts synced 1:1 with `tasks.md` before cutting branch `{{BRANCH_NAME}}` for Step 8.

---

## Step 8: `/speckit-implement` *(Phased + Category-Routed + Gated)*

> **Tier & Track Roster** *(configured in [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; optional presets in [ai-roster.md](../ai-roster.md))* · **New Chat:** Yes, **one fresh session per phase**:
> - **A. `T3A Builder — Core/API/DB/E2E`:** Depth `High` (complex) / `Medium` (CRUD) · Fallback `T3B` → `T3 Secondary`
> - **B. `T3B Builder — Multi-file UI/Refactor`:** Depth `Medium` · Fallback `T3A` → `T3 Secondary`
> - **C. `T3C/T4 — Unit tests & lint`:** Depth `Low` · Fallback `T4 Fast` → `T3A`
> - **D. `T1 Rescue — 2-Strike Escalation (1 turn only)`:** Depth `Max` · Fallback `T2 Primary (Max)`

### Step 8 Task Category → Best Skills & Builder Routing

> Mirror of [skills-catalog.md](../skills-catalog.md) (`≤ 3` heavy domain skills/phase + `caveman-commit`; pull only active Layer 2 packs from [project-context.md]({{PROJECT_CONTEXT_PATH}})).

| Task Category | Builder Track | Best Skills (`≤ 3` heavy + commit) |
| :--- | :---: | :--- |
| Setup / Scaffolding / Shared Types & Contracts | `8A` *(Std)* / `8B` | `ponytail`, `typescript-advanced-types` *(if complex)*, `caveman-commit` |
| Database / Schema / Migrations | `8A` *(Thinking)* | `database-migration` *(or `migration`)*, `tdd` + active DB host skill, `caveman-commit` |
| Backend / API / Business Logic | `8A` *(Think / Std)* | `tdd`, `nodejs-backend-patterns`, `error-handling-patterns` *(or `ponytail` for thin CRUD)*, `caveman-commit` |
| Auth & Security | `8A` *(Thinking)* | `tdd`, `security-audit` + active auth pack, `caveman-commit` |
| Frontend / UI Components & State | `8B` *(UI / Refactor)* | `accessibility`, `ponytail` *(or UI design skill)* + active UI stack skill, `caveman-commit` |
| Frontend Performance / CWV & Visual Polish | `8B` *(UI / Refactor)* | `core-web-vitals`, `web-design-guidelines` *(or `performance` / `polish`)* + UI stack skill, `caveman-commit` |
| Unit & Integration Testing / Lint | `8C` *(Fast / Low)* | `tdd`, `verify-and-stop`, `caveman-commit` |
| E2E / Browser QA & Accessibility Testing | `8A` *(Think / Std)* | `webapp-testing`, `a11y-debugging` *(or `chrome-devtools` / `cookie-debugging`)*, `verify-and-stop`, `caveman-commit` |
| Refactoring / Bugfix / Regression Rescue | `8B` / `8A` | `safe-refactor` *(or `surgical-patch` + `investigate-first` / `diagnosing-bugs`)*, `ponytail`, `caveman-commit` |
| Cloud / CI / AI / MCP Integrations *(Optional)* | `8A` *(Think / Std)* | Active Cloud/CI/AI pack, `verify-and-stop`, `caveman-commit` |

> **Mixed-Category Split Rule:** Prefer 1 primary category per phase; keep 2 closely-coupled categories together only when unique heavy domain skills remain `≤ 3` (list per-task-range category → `$skill` lines inside that phase's prompt). Split unrelated categories exceeding `3` heavy skills into separate phases (`Phase Na`, `Phase Nb`).

### Step 8 Phase Index *(Auto-populated by Step 6; synced by Step 7b)*

| Phase | Phase Name | Category | Tasks | Builder Track | Best Skills (`≤ 3` heavy + commit) | Status |
| :---: | :--- | :--- | :--- | :---: | :--- | :---: |
| `1` | `<Backend / DB Phase>` | Backend / DB | `T001–T00X` | `8A` | `tdd`, `nodejs-backend-patterns`, `caveman-commit` | ⬜ Pending |
| `2` | `<Frontend / UI Phase>` | Frontend / UI | `T00X–T00Y` | `8B` | `accessibility`, `ponytail`, `<ui-stack-skill>`, `caveman-commit` | ⬜ Pending |
| `3` | `<Testing / QA Phase>` | Testing / E2E QA | `T00Y–T00Z` | `8C / 8A` | `webapp-testing`, `a11y-debugging`, `verify-and-stop`, `caveman-commit` | ⬜ Pending |

### Step 8 Per-Phase Prompts *(1 Fresh Chat Session per Phase)*

> Step 6 replaces the 3 starter phase blocks below 1:1 with `Phase 1..Phase N` from `{{SPEC_DIR}}/tasks.md` (synced by Step 7b; or populated directly by Step 5 on Profile `S`).

#### Phase 1: `<Phase Name>` *(Category: Backend / DB — Track 8A)*

> **Builder Track:** `8A — T3A Core/API/DB` · **Reasoning Depth:** `High` (complex) / `Medium` (CRUD) · **New Chat:** Yes
> **Tool / Model Slot:** `T3A Builder` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8)* · **Fallback:** `T3B` → `T3 Secondary`

```prompt
/speckit-implement

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/plan.md, and {{SPEC_DIR}}/tasks.md.
Execute ONLY Phase 1 (`T001–T00X`) from `{{SPEC_DIR}}/tasks.md` on branch `{{BRANCH_NAME}}` (cut from an up-to-date `main`).

Invoke skills for THIS phase ONLY (3-Question Admission Filter — `≤ 3` heavy + commit):
- T001–T00X (Backend / DB): $tdd, $nodejs-backend-patterns
- Commit hygiene: $caveman-commit

Rules:
1. Follow TDD / minimal diff; preserve existing helpers and unrelated comments, and follow Article VII documentation hygiene (high-signal JSDoc/docstrings explaining intent/invariants; no zero-value @param boilerplate).
2. Run ALL binding quality gates from {{PROJECT_CONTEXT_PATH}} after completing the phase (plus phase-specific checks in `tasks.md`).
3. 2-Strike Escalation: if the same bug or test fails twice, STOP looping and hand exact error + diff to `8D T1 Rescue (Max)` for 1 diagnostic turn.
4. On GREEN: mark `T001–T00X` complete in `tasks.md`, propose one concise Conventional Commit message (`<type>(<scope>): <summary>` referencing `T001–T00X` and `{{TICKET_ID}}`), and STOP for approval before committing.
```

**Phase 1 Gate Check:** Deterministic gates green; `T001–T00X` marked complete; atomic commit approved.

#### Phase 2: `<Phase Name>` *(Category: Frontend / UI — Track 8B)*

> **Builder Track:** `8B — T3B Multi-file UI/Refactor` · **Reasoning Depth:** `Medium` · **New Chat:** Yes
> **Tool / Model Slot:** `T3B Builder` *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8)* · **Fallback:** `T3A` → `T3 Secondary`

```prompt
/speckit-implement

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/plan.md, and {{SPEC_DIR}}/tasks.md.
Execute ONLY Phase 2 (`T00X–T00Y`) from `{{SPEC_DIR}}/tasks.md` on branch `{{BRANCH_NAME}}`.

Invoke skills for THIS phase ONLY (3-Question Admission Filter — `≤ 3` heavy + commit):
- T00X–T00Y (Frontend / UI): $accessibility, $ponytail, $<active-ui-stack-skill>
- Commit hygiene: $caveman-commit

Rules:
1. Follow TDD / minimal diff; preserve existing helpers and unrelated comments, and follow Article VII documentation hygiene (high-signal JSDoc/docstrings explaining intent/invariants; no zero-value @param boilerplate).
2. Run ALL binding quality gates from {{PROJECT_CONTEXT_PATH}} after completing the phase (plus phase-specific checks in `tasks.md`).
3. 2-Strike Escalation: if the same bug or test fails twice, STOP looping and hand exact error + diff to `8D T1 Rescue (Max)` for 1 diagnostic turn.
4. On GREEN: mark `T00X–T00Y` complete in `tasks.md`, propose one concise Conventional Commit message (`<type>(<scope>): <summary>` referencing `T00X–T00Y` and `{{TICKET_ID}}`), and STOP for approval before committing.
```

**Phase 2 Gate Check:** Deterministic gates green; responsive/a11y checks verified; `T00X–T00Y` marked complete; atomic commit approved.

#### Phase 3: `<Phase Name>` *(Category: Testing / E2E QA — Track 8C or 8A)*

> **Builder Track:** `8C — T3C Unit/Integration & Lint` *(or `8A — T3A E2E / Browser QA`)* · **Reasoning Depth:** `Low` (`8C`) / `Medium–High` (`8A`) · **New Chat:** Yes
> **Tool / Model Slot:** `T3C Fast` (`8C`) / `T3A Builder` (`8A`) *(from [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8)* · **Fallback:** `T4 Fast` (`8C`) / `T3B` (`8A`)

```prompt
/speckit-implement

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/plan.md, and {{SPEC_DIR}}/tasks.md.
Execute ONLY Phase 3 (`T00Y–T00Z`) from `{{SPEC_DIR}}/tasks.md` on branch `{{BRANCH_NAME}}`.

Invoke skills for THIS phase ONLY (3-Question Admission Filter — `≤ 3` heavy + commit):
- T00Y–T00Z (E2E / Browser QA): $webapp-testing, $a11y-debugging, $verify-and-stop *(swap to $tdd, $verify-and-stop for Unit/Integration-only phases)*
- Commit hygiene: $caveman-commit

Rules:
1. Follow TDD / minimal diff; never weaken or delete existing assertions, and follow Article VII documentation hygiene.
2. Run ALL binding quality gates from {{PROJECT_CONTEXT_PATH}} after completing the phase (plus E2E/axe checks in `tasks.md`).
3. 2-Strike Escalation: if the same bug or test fails twice, STOP looping and hand exact error + diff to `8D T1 Rescue (Max)` for 1 diagnostic turn.
4. On GREEN: mark `T00Y–T00Z` complete in `tasks.md`, propose one concise Conventional Commit message (`<type>(<scope>): <summary>` referencing `T00Y–T00Z` and `{{TICKET_ID}}`), and STOP for approval before committing.
```

**Phase 3 Gate Check:** Deterministic gates & E2E/QA checks green; `T00Y–T00Z` marked complete; atomic commit approved.

**Compliance Check:**
- All deterministic gates green at every phase boundary; zero weakened/deleted tests.
- If Profile `M` or `L`, run **Floorplan** `refresh.mjs` + Health Check after UI + API phases land.
- `.specify/`, `specs/`, and `playbooks/` remain outside the target app PR.

---

## Step 9: `/speckit-converge`

> **Tier & Role** *(configured in [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8; optional presets in [ai-roster.md](../ai-roster.md))* · **New Chat:** Yes:
> - **9A. `T2 Reviewer (≠ Step 8 family)` — Diff & Security Review:** Depth `High` *(`Max` for security/auth)* · Fallback `T2 Secondary` *(keep opposite Step 8 family)*
> - **9B. `T4 Docs` — Gates, Tracker & Docs:** Depth `Low / Medium` · Fallback `T4 Fast` → `T3C Fast`

```prompt
/speckit-converge

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/tasks.md, {{SPEC_DIR}}/checklists/, and templates/pr-summary.template.md.

Invoke skills (3-Question Admission Filter — `9A` review max `≤ 3` heavy):
$speckit-code-review
# Add 1–2 diff-matched 9A lenses ONLY for layers changed in `git diff main...HEAD`
# (see Step 9 Review Category-to-Skill Routing in skills-catalog.md):
# - Auth / Security / API Boundaries -> $security-audit
# - Frontend / UI / A11y             -> $accessibility (or $web-design-guidelines)
# - React / Next.js / Perf / CWV     -> $vercel-react-best-practices (or $core-web-vitals)
# - DB / Migrations / Error paths    -> $database-migration (or $error-handling-patterns)
# - Complex TS / Shared contracts    -> $typescript-advanced-types
# - Small PR / quick pass            -> swap $speckit-code-review for $caveman-review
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

> Track across 3–5 features, then inspect in [guides/token-hygiene.md](../guides/token-hygiene.md) to tune `ai-roster.md` *(duplicate row `8` per Step 8 phase if running multiple phases)*.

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
| `8 (P1..PN)` | | | | |
| `9` | | | | |

### Open Questions
- *(Record unresolved questions for Step 3 `/speckit-clarify` here.)*

### Next Action
Start **Step 0** (or **Step 2** if `Profile S`) in a fresh chat session using the prompt above.

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
