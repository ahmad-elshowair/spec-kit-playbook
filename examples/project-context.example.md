# Project Context — `acme-ledger` *(Worked Example)*

> **Single Source of Truth:** Copy `project-context.template.md` to `project-context.md` once per project. This worked example mirrors the canonical section layout (`Playbook Schema: 2.0`).
> **Playbook Schema:** `2.0`

---

## 1. Project Identity

- **Project Name:** `acme-ledger`
- **Mode:** `Team Repository`
- **Role / Lane:** `Full-Stack Engineer`
- **Default Size Profile:** `M` *(use `S` for small bugfixes, `L` for greenfield/auth/schema builds)*

---

## 2. Workspace & Boundary Paths

- **Application Repo Path:** `../acme-ledger` *(sibling layout — clean application PRs)*
- **Spec-Kit Root (`.specify/` & `specs/`):** `./` *(sibling workspace outside `../acme-ledger`)*
- **Default Branch:** `main`
- **Tracker Path:** `./tracker.md`
- **Key App Paths:** `src/app/`, `src/components/`, `src/app/api/`, `src/server/services/`, `prisma/`, `tests/`
- **Curated Visuals Only:** Copy finalized Archify diagrams to `docs/diagrams/` inside `../acme-ledger` only when sharing in docs/PRs.

---

## 3. Technology Stack

- **Frontend:** Next.js `15` (App Router), TypeScript `5`, Tailwind CSS `4`, shadcn/ui
- **Backend / API:** Next.js Route Handlers (`src/app/api/**`), Zod validation
- **Database / ORM:** PostgreSQL `16` + Prisma ORM `6`
- **Auth:** Better Auth (email/password + organization RBAC)
- **Testing:** Vitest (unit/integration), Playwright (E2E)
- **Hosting / CI:** Vercel + GitHub Actions

---

## 4. Binding Quality Gates (Deterministic Checks)

Every Step 8 phase and Step 9 convergence runs these commands fresh on the exact commit SHA:

- **Typecheck:** `pnpm typecheck`
- **Lint:** `pnpm lint`
- **Unit / Integration Tests:** `pnpm test`
- **Build:** `pnpm build`
- **E2E *(UI/flow changes)*:** `pnpm test:e2e`

---

## 5. Constitution Reference

- **Active Constitution:** `.specify/memory/constitution.md` *(SemVer `1.2.0`)*
- **Key Project Rules:**
  - Every API route validates input with Zod and enforces `requireOrgSession()` before querying Prisma.
  - Never return raw database errors or stack traces to the client.
  - CSV/export endpoints must neutralize formula injection (`=`, `+`, `-`, `@` leading characters).
  - Schema changes require a Prisma migration reviewed in Step 5 before Step 8 runs.

---

## 6. Active Skill Packs

- **Layer 1 Core (Universal):** `caveman-explore`, `caveman-review`, `caveman-commit`, `codebase-design`, `ponytail`, `tdd`, `surgical-patch`, `verify-and-stop`, `pr`, `speckit-code-review`, `spec-review-best-practices`
- **Layer 2 Enabled (Stack-Matched):**
  - [x] `prisma/skills` *(schema & migrations)*
  - [x] `better-auth-best-practices` · `organization-best-practices`
  - [x] `nextjs` / `vercel-react-best-practices` · `tailwind-design-system` · `shadcn`
  - [x] `webapp-testing` *(Playwright E2E)*
  - [x] `security-audit` *(auth/export review lens)*
- **Reproducibility:** Team pins skill versions in `skills-lock.json` (`npx skills install`).

---

## 7. Active Tool Plug-in Gates

- [ ] **Graphify** *(off for small/medium tickets; enable on Profile `L`)*
- [ ] **EGM** *(enable for greenfield/auth specs)*
- [x] **Floorplan** *(Steps 8 & 9 on Profile `M`/`L` full-stack tickets)*
- [ ] **Archify** *(enable when DB schema or auth flow changes)*

---

## 8. AI Tools, Agents & Model Mapping *(Bring Your Own Stack)*

| Tier | Typical Role & Steps | Primary Tool / Agent & Model | Default Depth | Fallback *(if unavailable / quota limit)* |
| :---: | :--- | :--- | :--- | :--- |
| `T1` | **Architect / Author** *(Steps 1-new, 2, 5, 8D Rescue)* | Cursor — `Claude Opus` | `High / Max` | Cursor — `GPT` flagship reasoning *(flip `T2` if family switches)* |
| `T2` | **Auditor / Reviewer** *(Steps 3, 4b, 7, 9A — ≠ Author family)* | Cursor — `Gemini Pro` | `High / Max` | Fresh-session `Claude Opus` adversarial review |
| `T3` | **Builder** *(Steps 7b, 8A API/DB/E2E, 8B UI/Refactor, 8C Tests)* | Cursor — `Claude Sonnet` | `Low / Medium / High` | OpenAI Codex — coding model (`Medium`) |
| `T4` | **Clerk / Scout** *(Steps 0, 1-patch, 4, 6, 9B Docs)* | Cursor — `Gemini Flash` | `Low / Medium` | Cursor — `Claude Haiku` (`Low`) |

> **Two-Brain Rule:** `T1/T3` (`Claude`) ≠ `T2` (`Gemini`) across Steps `2 ↔ 3/4b`, `5 ↔ 7`, and `8 ↔ 9A`.

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
