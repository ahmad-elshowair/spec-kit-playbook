# `FEAT-001` — CSV Export for Ledger Transactions *(Profile S — Worked Example)*

- **Project:** `acme-ledger` (see [project-context.example.md](./project-context.example.md))
- **Ticket / Feature ID:** `FEAT-001`
- **Size Profile:** `S` *(Fast Track: Steps `2 → 5 → 8 → 9`)*
- **Branch Name:** `feat/feat-001-csv-export` · **Spec Dir:** `specs/feat-001-csv-export/` · **Playbook:** `examples/feat-001-csv-export.example.md`
- **Created:** `2027-01-01` · **Active Plug-in Gates:** `None`

---

## 0. Feature Brief

- **Intake Type:** Feature
- **Summary:** Let org admins download filtered ledger transactions as a UTF-8 CSV file directly from the Transactions page for monthly accounting reconciliation.
- **Feature — Personas & Core Use Cases:**
  1. **Org Admin:** Applies date/status filters on `/transactions`, clicks **Export CSV**, and receives `transactions-YYYY-MM-DD.csv` containing only the matching org-scoped rows.
  2. **Empty Result:** Shows a disabled button or returns a header-only CSV with `200 OK` and no crash.
- **Out of Scope:** Scheduled/background exports, Excel (`.xlsx`) format, custom column pickers, and DB schema changes.
- **Constitution / Governance Delta:** Neutralize CSV formula injection (`=`, `+`, `-`, `@` prefixed with `'`) per `project-context.md` §5.
- **Acceptance Targets:**
  - Endpoint returns `text/csv; charset=utf-8` with `Content-Disposition: attachment`.
  - Org-scoped auth enforced (`401` unauthenticated, `403` wrong role/org).
  - Unit test covers escaping, formula-injection neutralization, and org isolation.
  - `pnpm typecheck && pnpm lint && pnpm test && pnpm build` pass green on the final commit SHA.

---

## 1. Execution Matrix *(Tool- & Model-Agnostic)*

| Step | Cognitive Tier & Role | Depth | Tool / Model Slot *(from §8)* | Fallback | Output | Status |
| :---: | :--- | :--- | :--- | :--- | :--- | :--- |
| `2` | `T1` Author | `Medium` | Cursor — `Claude Opus` | `GPT` flagship | `specs/feat-001-csv-export/spec.md` | ✅ Done |
| `5` | `T1` Architect | `Medium` | Cursor — `Claude Opus` | `GPT` flagship | `specs/feat-001-csv-export/plan.md` | ✅ Done |
| `8` | `T3` Builder *(+ `T1` Rescue)* | `Medium` | Cursor — `Claude Sonnet` | Codex coding | Branch `feat/feat-001-csv-export` | ✅ Done |
| `9` | `T2` Reviewer *(≠ Step 8)* | `High` | Cursor — `Gemini Pro` | Fresh-session `Opus` | PR summary + tracker `Done` | ✅ Done |

---

## Step 2: `/speckit-specify`

> **Tier:** `T1 — Author` · **Depth:** `Medium` · **Slot:** `T1 Primary` · **New Chat:** Yes

```prompt
/speckit-specify

Read examples/project-context.example.md and Section 0 (Feature Brief) above.
Target spec directory: specs/feat-001-csv-export/

Write a concise spec for FEAT-001 — CSV Export for Ledger Transactions:
1. User story for Org Admin export + testable FR-1..FR-5 (filtering, org isolation, CSV headers, formula-injection escaping, empty result) and measurable SC-1..SC-3.
2. Explicit Out-of-Scope fence (no background jobs, no .xlsx, no schema changes).
3. Auth & security rules from project-context.md §5.
```

## Step 5: `/speckit-plan`

> **Tier:** `T1 — Architect` · **Depth:** `Medium` · **Slot:** `T1 Primary` · **New Chat:** Yes

```prompt
/speckit-plan

Read examples/project-context.example.md and specs/feat-001-csv-export/spec.md.
Invoke: $codebase-design, $ponytail

Produce a minimal specs/feat-001-csv-export/plan.md:
1. Reuse existing `getFilteredTransactions()` query helper in `src/server/services/transactions.ts`.
2. Target files:
   - `src/server/lib/csv.ts` (RFC 4180 escaping + formula-injection neutralization)
   - `src/app/api/transactions/export/route.ts` (Zod query params + `requireOrgSession()`)
   - `src/components/transactions/export-csv-button.tsx` (client download trigger)
   - `tests/unit/csv-export.test.ts` (unit + route tests)
3. Keep Step 8 skills to `$tdd, $surgical-patch, $caveman-commit`.
```

## Step 8: `/speckit-implement`

> **Tier:** `T3 — Builder` · **Depth:** `Medium` · **Slot:** `T3A Builder` · **Rescue:** `T1 Primary (Max)` after 2 identical failures · **New Chat:** Yes

```prompt
/speckit-implement

Read examples/project-context.example.md and specs/feat-001-csv-export/plan.md.
Implement FEAT-001 on branch `feat/feat-001-csv-export` (cut from up-to-date `main`).

Invoke: $tdd, $surgical-patch, $caveman-commit

Rules:
1. Write failing unit tests in `tests/unit/csv-export.test.ts` first (escaping, `=CMD` neutralization, empty set, 401/403).
2. Implement `csv.ts`, `route.ts`, and `export-csv-button.tsx` with minimal diff.
3. Run `pnpm typecheck && pnpm lint && pnpm test && pnpm build`.
4. On GREEN: propose a Conventional Commit (`feat(transactions): add org-scoped CSV export`) and STOP for approval.
```

## Step 9: `/speckit-converge`

> **Tier:** `T2 — Reviewer (≠ Step 8 family)` · **Depth:** `High` · **Slot:** `T2 Reviewer` · **New Chat:** Yes

```prompt
/speckit-converge

Read examples/project-context.example.md, specs/feat-001-csv-export/spec.md, plan.md, and templates/pr-summary.template.md.
Invoke: $speckit-code-review, $verify-and-stop, $pr

1. Review `git diff main...HEAD` focusing on org isolation, formula-injection safety, and minimal diff.
2. Re-run `pnpm typecheck && pnpm lint && pnpm test && pnpm build` fresh on the final commit SHA.
3. Update `tracker.md`, Telemetry Log below, and draft the evidence-separated PR summary.
```

---

## Telemetry Log

| Step | Tool / Model Used | Depth | Turns / Notes | Rework? |
| :---: | :--- | :--- | :--- | :--- |
| `2` | Cursor — `Claude Opus` | `Medium` | 1 turn, 5 FRs / 3 SCs locked | No |
| `5` | Cursor — `Claude Opus` | `Medium` | 1 turn, reused `getFilteredTransactions()` | No |
| `8` | Cursor — `Claude Sonnet` | `Medium` | 2 turns, all gates green | No |
| `9` | Cursor — `Gemini Pro` | `High` | 1 turn, caught missing `Cache-Control: no-store` header | Minor (1 line) |

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
