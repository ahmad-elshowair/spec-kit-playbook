# `{{TICKET_ID}}` — `{{FEATURE_TITLE}}` *(Profile S — Fast Track)*

- **Project:** `{{PROJECT_NAME}}` (see [project-context.md]({{PROJECT_CONTEXT_PATH}}))
- **Ticket / Feature ID:** `{{TICKET_ID}}`
- **Size Profile:** `{{PROFILE}}` *(Fast Track: Steps `2 → 5 → 8 → 9`; escalate to full template if scope grows)*
- **Branch Name:** `{{BRANCH_NAME}}` · **Spec Dir:** `{{SPEC_DIR}}/` · **Playbook:** `{{PLAYBOOK_PATH}}`
- **Created:** `{{DATE}}` · **Active Plug-in Gates:** `{{ACTIVE_PLUGINS}}`

---

## 0. Feature Brief

> Keep only the matching scope block (`Feature` vs. `Bugfix / Hotfix`).

- **Intake Type:** *(Feature | Bugfix / Hotfix)*
- **Summary:** *(1–2 sentences: what changes and why now?)*
- **Feature — Personas & Core Use Cases:** *(delete for Bugfix)*
  1. *(Primary user flow)*
- **Bugfix / Hotfix Details:** *(delete for Feature)*
  - **Repro Steps:** *(1 → 2 → 3)* · **Expected vs. Actual:** *(expected vs. observed)*
  - **Blast Radius:** *(affected users/endpoints/data)* · **Regression Test Target:** *(test file / assertion)*
- **Out of Scope:** *(what this ticket will NOT touch)*
- **Constitution / Governance Delta:** *(rules beyond active Articles, or `None`)*
- **Acceptance Targets:** *(measurable outcome + gates to pass)*

---

## 1. Execution Matrix *(Tool- & Model-Agnostic)*

> Map `T1–T4` to your preferred tool/agent/model in [project-context.md]({{PROJECT_CONTEXT_PATH}}) §8 (optional presets in [ai-roster.md](../ai-roster.md)). Open a **fresh chat** per step. If a fallback flips the Author family, swap the Reviewer so `Author ≠ Auditor`.

| Step | Cognitive Tier & Role | Depth | Tool / Model Slot *(§8)* | Fallback | Output | Status |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| `2` | `T1` Author | `Medium / High` | `T1 Primary` | `T1 Secondary` | `{{SPEC_DIR}}/spec.md` | {{STEP2_STATUS}} |
| `5` | `T1` Architect | `Medium` | `T1 Primary` | `T1 Secondary` | `{{SPEC_DIR}}/plan.md` + Step 8 prompt | {{STEP5_STATUS}} |
| `8` | `T3` Builder *(+ `T1` Rescue)* | `Low / Medium` | `T3A` / `T3B` / `T3C` | `T3 Secondary` | Branch `{{BRANCH_NAME}}` | {{STEP8_STATUS}} |
| `9` | `T2` Reviewer *(≠ Step 8)* | `High` | `T2 Reviewer` | `T2 Secondary` | PR summary + tracker `Done` | {{STEP9_STATUS}} |

---

## Step 2: `/speckit-specify`

> **Tier:** `T1 — Author` · **Depth:** `Medium / High` · **Slot:** `T1 Primary` *(Fallback: `T1 Secondary`)* · **New Chat:** Yes

```prompt
/speckit-specify

Read {{PROJECT_CONTEXT_PATH}} and Section 0 (Feature Brief) above.
Target spec directory: {{SPEC_DIR}}/

Write a concise spec for {{TICKET_ID}} — {{FEATURE_TITLE}}:
1. Crisp user story (or bug reproduction & regression target), testable FR-1..N, and measurable SC-1..N.
2. Explicit Out-of-Scope fence and edge-case/error behavior.
3. Relevant security, validation, and accessibility rules from `.specify/memory/constitution.md`.
```

## Step 5: `/speckit-plan`

> **Tier:** `T1 — Architect` · **Depth:** `Medium` · **Slot:** `T1 Primary` *(Fallback: `T1 Secondary`)* · **New Chat:** Yes

```prompt
/speckit-plan

Read {{PROJECT_CONTEXT_PATH}}, `.specify/memory/constitution.md`, and {{SPEC_DIR}}/spec.md.
Invoke: $codebase-design, $ponytail

Produce a minimal {{SPEC_DIR}}/plan.md:
1. Reuse existing repo helpers/contracts; list exact files to change and the test plan.
2. Update the Step 8 prompt in {{PLAYBOOK_PATH}} with exact target files, `≤ 3` heavy domain skills (+ `$caveman-commit`), and deterministic gate commands.
```

## Step 8: `/speckit-implement`

> **Tier:** `T3 — Builder` · **Depth:** `Low / Medium` · **Slot:** `T3A` (API/DB) / `T3B` (UI) / `T3C` (Tests) · **Rescue:** `T1 Primary (Max)` after 2 identical failures · **New Chat:** Yes

```prompt
/speckit-implement

Read {{PROJECT_CONTEXT_PATH}} and {{SPEC_DIR}}/plan.md.
Implement {{TICKET_ID}} on branch `{{BRANCH_NAME}}` (cut from an up-to-date `main`).

Invoke skills (populated by Step 5 — `≤ 3` heavy + commit):
- $tdd, $surgical-patch *(or $ponytail + UI/API stack skill)*
- $caveman-commit

Rules:
1. Minimal diff; preserve unrelated code and write a regression test for bugfixes.
2. Run ALL binding quality gates from {{PROJECT_CONTEXT_PATH}}.
3. 2-Strike Escalation: after 2 identical failures, stop and hand error + diff to `T1 Rescue (Max)`.
4. On GREEN: propose a Conventional Commit message referencing `{{TICKET_ID}}` and STOP for approval before committing.
```

## Step 9: `/speckit-converge`

> **Tier:** `T2 — Reviewer (≠ Step 8 family)` · **Depth:** `High` · **Slot:** `T2 Reviewer` *(Fallback: `T2 Secondary`)* · **New Chat:** Yes

```prompt
/speckit-converge

Read {{PROJECT_CONTEXT_PATH}}, {{SPEC_DIR}}/spec.md, {{SPEC_DIR}}/plan.md, and templates/pr-summary.template.md.
Invoke: $speckit-code-review (or $caveman-review), $verify-and-stop, $pr

1. Review `git diff main...HEAD` for correctness, security, minimal scope, and constitution parity.
2. Re-run binding quality gates fresh on the final commit SHA.
3. Update tracker.md, this playbook's Execution Matrix & Telemetry Log, and draft the PR summary honestly.
```

---

## Telemetry Log

| Step | Tool / Model Used | Depth | Turns / Notes | Rework? |
| :---: | :--- | :--- | :--- | :--- |
| `2` | | | | |
| `5` | | | | |
| `8` | | | | |
| `9` | | | | |

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
