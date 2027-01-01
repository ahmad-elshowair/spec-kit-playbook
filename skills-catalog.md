# Two-Layer Skills Catalog

> **Golden Budget Rule:** Default budget is **≤ 3 heavy domain skills per step or Step 8 phase**, governed by the **3-Question Skill Admission Filter** below. Injecting 8–10 skills into every turn wastes system tokens and dilutes focus.
>
> **Installing & Missing Skills:** See [guides/skills-install.md](./guides/skills-install.md) for repo links and install commands for every skill below (plus bundled custom skills in [skills/](./skills/)). Only Spec-Kit is required — if a skill isn't installed, omit its `$skill` line and rely on `constitution.md` + `project-context.md`.

Split skills into **Layer 1 (Universal Core)** used across all projects and **Layer 2 (App-Type Packs)** toggled on once in `project-context.md` and attached **only** to the phase that touches that layer.

---

## The 3-Question Skill Admission Filter (`Policy WHAT` vs. `Playbook HOW`)

Treat `constitution.md` as **Layer 0** (always-on policy — **WHAT** must hold). Before adding any skill to a step or Step 8 phase, add it **if and only if**:

1. **Not enforced by Constitution or deterministic CI** (`tsc`, `eslint`, `vitest`, `axe`, `prettier`) — skip skills that only repeat an existing invariant.
2. **Not overlapping another loaded skill** in that step or phase — pick one reviewer or design skill, never stack duplicates.
3. **Needed for deep procedural `HOW` or framework-specific patterns in *this exact phase*** — e.g., Article IV mandates WCAG 2.1 AA (**WHAT**), so skip `accessibility` in Step 6 (`Tasks`), but load it in Step 8 UI (**HOW**).

> **Soft Guardrail Note:** Default to `≤ 3` heavy domain skills per step/phase. Loading `4` is fine when every skill is strictly orthogonal (and tiny ~40-line style/commit skills like `caveman-commit` barely count); needing `5+` is a Single-Responsibility signal to **split the phase** rather than stuff the prompt.

---

## Layer 1 — Universal Core Skills (Every Project, `≤ 2–3` per Step)

| Step | Core Skills | Purpose |
| :--- | :--- | :--- |
| **0. Pre-Spec Audit** | `caveman-explore` *(+ `graphify` on large/unfamiliar repos)* | Compressed `file:line` exploration without context bloat |
| **1. Constitution** | `best-practices` | Baseline security, compatibility, and code quality invariants |
| **2. Specify** | `domain-modeling` *(optional — complex domain terms only)* | Sharpens glossary, boundaries, and ubiquitous language |
| **3. Clarify** | `grilling` *(optional — vague requirements only)* | Forces hard trade-off and edge-case questions early |
| **4. Checklist** | *(None — keep prompt lean)* | Pure conversion of locked FR/SC + Constitution |
| **4b. Reconcile** | `spec-review-best-practices`, `caveman-review` | 2-turn pre-plan audit reconciling `checklists/` against `spec.md` + `constitution.md` |
| **5. Plan** | `codebase-design`, `ponytail` *(+ `safe-refactor` or `migration` when applicable)* | Deep modules, smallest complete change, reversible transitions |
| **6. Tasks** | *(None — keep prompt lean)* | Pure dependency-ordered task slicing: generates category-tagged phases in `tasks.md` (splitting mixed-category phases that would exceed `≤ 3` heavy skills) and auto-populates the Step 8 Phase Index and Per-Phase Prompts (with category-matched best skills & builder tracks) inside `playbooks/<id>-<slug>.md` |
| **7. Analyze** | `spec-review-best-practices`, `caveman-review` | Read-only on `spec.md`/`plan.md`/`tasks.md`/`checklists/` and app code; when findings `≥ 1`, writes `CRITICAL/HIGH/MEDIUM/LOW` findings (location, project-specific recommendations, best skills) to `specs/<id>-<slug>/analyze.md` and populates Step 7b's prompt in `playbooks/<id>-<slug>.md` with each finding's skills; also verifies Step 8 phase/skill parity in `playbooks/<id>-<slug>.md` against `tasks.md` (logging mismatches as findings in `analyze.md`) |
| **7b. Remediate** | *Auto-populated per finding by Step 7 (`≤ 3` heavy skills/batch — see Step 7b Routing Table below)* | Executes approved findings from `specs/<id>-<slug>/analyze.md` (`CRITICAL/HIGH/MEDIUM/LOW`) across `spec.md`, `plan.md`, `tasks.md`, `checklists/` using each finding's mapped skills before Step 8; re-syncs the Step 8 Phase Index & Per-Phase Prompts in `playbooks/<id>-<slug>.md` whenever `tasks.md` phases/tasks change |
| **8. Implement** | *Auto-populated per phase by Step 6 from the Step 8 Task Category-to-Skill Routing Table below (`≤ 3` heavy domain skills/phase + `caveman-commit`; baseline fallback: `tdd` or `surgical-patch`, `ponytail`, `caveman-commit`)* | Phased, category-routed TDD implementation (1 fresh chat session per phase), minimal diff, clean Conventional Commits |
| **9. Converge** | `speckit-code-review` *(or `ponytail-review`)* + conditional `9A` lens *(see Step 9 Routing Table below)*, `verify-and-stop`, `pr` | Category-routed diff audit + fresh gate proof + structured PR body |

---

## Layer 2 — App-Type Skill Packs (Toggled Per Project in `project-context.md`)

Only enable packs that match your project's actual stack, and attach each skill **only to its matching Step / Step 8 phase**.

| App Requirement | Skill Pack | Attach Only To... |
| :--- | :--- | :--- |
| **Web Frontend / UI** *(React, Vite, Next.js)* | `accessibility`, `frontend-design` *(or `design-taste-frontend` / `polish` / `harden`)*, `core-web-vitals`, `web-design-guidelines`, plus stack match (`vercel-react-best-practices`, `vercel-composition-patterns`, `tailwind-design-system`, `mui`, `shadcn`) | Step 2 (UX/a11y criteria), Step 8 **UI phase**, Step 9 UI review |
| **Backend / API / Database** *(Node, Express, Postgres)* | `nodejs-backend-patterns`, `error-handling-patterns`, `typescript-advanced-types`, `database-migration`, `neon-postgres`, `neon-postgres-egress-optimizer` *(or `supabase` / `supabase-postgres-best-practices`)* | Step 5 (API/DB plan), Step 8 **Backend/DB phase** |
| **Auth & Security** *(Login, RBAC, 2FA, Cookies)* | `security-audit`, `better-auth-best-practices`, `better-auth-security-best-practices`, `email-and-password-best-practices`, `organization-best-practices`, `two-factor-authentication-best-practices` | Step 1/5 (security invariants), Step 8 **Auth phase**, Step 9 security audit |
| **E2E / Browser QA & Debugging** *(Playwright, DevTools)* | `webapp-testing`, `chrome-devtools`, `a11y-debugging`, `cookie-debugging`, `diagnosing-bugs`, `investigate-first` *(optional: `playwright-skill`, `agent-browser`)* | Step 8 **Testing/QA phase**, bugfix investigations |
| **Mobile / Cross-Platform** *(Expo, React Native)* | `expo/skills`, `app-store-review` | Step 5 (mobile plan), Step 8 **Mobile UI phase**, Step 9 store-readiness review |
| **ORM / Schema Layer** *(Prisma, Drizzle)* | `prisma/skills` *(Prisma 8+: `npx prisma skills sync`)* or `ofershap/drizzle-best-practices` | Step 5 (schema plan), Step 8 **Database/DB phase** |
| **Payments & Billing** *(Stripe)* | Stripe (`stripe agent setup` / `npx skills add https://docs.stripe.com`) | Step 5 (checkout/webhook plan), Step 8 **Billing phase**, Step 9 security audit |
| **Python / FastAPI Backend** *(Optional)* | Python / FastAPI backend pack *(e.g. via `npx skills find fastapi`)* | Step 5 (API plan), Step 8 **Backend/API phase** |
| **Auth Alternatives** *(Clerk, Auth0, Vercel Auth)* | `auth` *(Vercel/Clerk/Auth0 alternative slot to `better-auth-*`)* | Step 1/5 (security invariants), Step 8 **Auth phase**, Step 9 security audit |
| **Cloud / Containers / CI / AI Features** *(Optional)* | `github-actions-templates`, `vercel-cli`, `deployments-cicd`, `env-vars`, `vercel-functions`, `cloudflare/skills`, `docker/skills`, `google/skills`, `microsoft/skills`, `aws-advisor`, `ai-sdk`, `ai-gateway`, `mcp-builder`, `gemini-api-dev`, `ai-evals-course/evals-skills` | Only on repos deploying to matching cloud/container platforms, configuring GH Actions, or building AI/MCP/eval features |

### Optional Layer 2 Ecosystem Reference

Keep Layer 1 lean — enable these **only** when the project's stack or workflow calls for them (repo links, install commands, and `skills-lock.json` pinning live in [guides/skills-install.md](./guides/skills-install.md)):

- **Official Vendor Packs** *(high trust, vendor-maintained)*:
  - `prisma/skills` *(Prisma ORM; Prisma 8+: `npx prisma skills sync`)*
  - `cloudflare/skills` *(Workers, D1, R2, Pages)*
  - `docker/skills` *(Dockerfiles, Compose, container hygiene)*
  - `expo/skills` *(Expo / React Native full-stack mobile)*
  - **Stripe** (`stripe agent setup` / `npx skills add https://docs.stripe.com`) *(Checkout, webhooks, billing)*
  - `google/skills` *(GCP, Cloud Run, IAM, BigQuery)*
  - `microsoft/skills` *(Azure / GitHub Copilot ecosystem)*
- **High-Signal Community / Ecosystem Packs:**
  - `ofershap/drizzle-best-practices` *(Drizzle ORM)*
  - `vercel-labs/skills@find-skills` *(`npx skills find <keyword>` live discovery for uncommon stacks)*
  - `addyosmani/agent-skills` *(24-skill production SDLC pack complementing `addyosmani/web-quality-skills`)*
  - `tech-leads-club/agent-skills` *(`playwright-skill`, `aws-advisor`, `figma` design-to-code)*
  - `full-stack-skills/agent-skills` *(`agent-browser`, `codegraph` tree-sitter alternative to Graphify)*
  - `ai-evals-course/evals-skills` *(LLM evals & trace debugging)*
- **Zero-Extra-Repo Wins** *(already inside listed Layer 1/2 repos — no new repo to trust)*:
  - `seo` (`addyosmani/web-quality-skills`)
  - `setup-pre-commit` (`mattpocock/skills`)
  - `git-advanced-workflows` (`wshobson/agents`)
  - `lean-build` (`JuliusBrussee/caveman`)
- **Additional Optional Workflow Packs:**
  - `obra/superpowers` (`brainstorming`, `systematic-debugging`, `finishing-a-development-branch`, plus already-referenced `receiving-code-review`)
  - Python / FastAPI backend pack *(discovered per project stack via `find-skills`)*
  - Clerk / Auth0 / Vercel `auth` *(alternative slot to `better-auth-*`)*
  - `app-store-review` *(iOS/macOS/React Native/Expo App Store compliance review)*

---

## Step 7b Finding-to-Skill Routing (Pre-Implement Remediation)

Step 7 uses this table (combining Layer 1 + active Layer 2 packs from `project-context.md`, governed by the **3-Question Skill Admission Filter** and `≤ 3` heavy domain skills per batch) to assign `Best Skills to Use` in `specs/<id>-<slug>/analyze.md` and auto-populate the per-finding skills block in Step 7b's prompt inside `playbooks/<id>-<slug>.md` (splitting into separate domain batches if findings span unrelated domains):

| Step 7 Finding Domain | Best Skills to Invoke (`≤ 3` / batch) |
| :--- | :--- |
| **Architecture / Scope / Over-engineering / Refactoring** | `codebase-design`, `ponytail`, `safe-refactor` |
| **API / Backend / Database / Migrations** | `nodejs-backend-patterns`, `error-handling-patterns`, `database-migration` *(+ active DB host skill in `project-context.md`, e.g., `neon-postgres` / `supabase-postgres-best-practices`)* |
| **Auth / Security / Validation / Privacy** | `security-audit` *(+ active auth pack in `project-context.md`, e.g., `better-auth-security-best-practices`)* |
| **Frontend / UI / Accessibility / Core Web Vitals** | `accessibility`, `web-design-guidelines` *(or `core-web-vitals`)* + active UI stack skill in `project-context.md` (`mui`, `tailwind-design-system`, `shadcn`, `vercel-react-best-practices`) |
| **Spec / Contract / Checklist / Task-Slicing / Test Coverage** | `domain-modeling`, `tdd`, `verify-and-stop` |

---

## Step 8 Task Category-to-Skill & Builder Routing (Phased Implementation)

Step 6 (`/speckit-tasks`) — or Step 5 on Profile `S` — uses this table plus active Layer 2 packs in `project-context.md` (governed by the **3-Question Skill Admission Filter**, `≤ 3` heavy domain skills/phase + `caveman-commit`) to populate `playbooks/<id>-<slug>.md` with one dedicated prompt and fresh chat session per Step 8 phase.

| Task Category | Builder Track | Best Skills (`≤ 3` heavy + commit) | Typical Scope |
| :--- | :--- | :--- | :--- |
| **Setup / Scaffolding / Shared Types & Contracts** | `8A` *(Standard)* or `8B` | `ponytail`, `typescript-advanced-types` *(if complex types)*, `caveman-commit` | Project config, shared schemas/DTOs, type contracts |
| **Database / Schema / Migrations** | `8A` *(Thinking)* | `database-migration` *(or `migration`)*, `tdd` + active DB host skill (`neon-postgres`, `neon-postgres-egress-optimizer`, `supabase-postgres-best-practices`), `caveman-commit` | Tables, indexes, migrations, seeds, query tuning |
| **Backend / API / Business Logic** | `8A` *(Thinking / Standard)* | `tdd`, `nodejs-backend-patterns`, `error-handling-patterns`, `caveman-commit` *(swap in `ponytail` for thin CRUD)* | Routes, controllers, services, validation, error/retry paths |
| **Auth & Security** | `8A` *(Thinking)* *(or `8B` if tightly coupled w/ auth UI)* | `tdd`, `security-audit` + active auth pack (`better-auth-best-practices`, `better-auth-security-best-practices`, `email-and-password-best-practices`, `organization-best-practices`, `two-factor-authentication-best-practices`), `caveman-commit` | Login, sessions, cookies, RBAC/orgs, 2FA, permissions |
| **Frontend / UI Components & State** | `8B` *(Orchestrator)* | `accessibility`, `ponytail` *(or `frontend-design` / `design-taste-frontend` / `polish` / `harden`)* + active UI stack skill (`mui`, `tailwind-design-system`, `shadcn`, `vercel-react-best-practices`, `vercel-composition-patterns`), `caveman-commit` | Screens, components, forms, state, responsive + keyboard UX |
| **Frontend Performance / CWV & Visual Polish** | `8B` *(Orchestrator)* | `core-web-vitals`, `web-design-guidelines` *(or `performance` / `polish`)* + active UI stack skill (`vercel-react-best-practices`), `caveman-commit` | LCP/CLS/INP tuning, bundle/render fixes, final UI polish |
| **Unit & Integration Testing / Lint** | `8C` *(Fast / Low)* | `tdd`, `verify-and-stop`, `caveman-commit` | Unit tests, service/API integration tests, fixtures, lint/type fixes |
| **E2E / Browser QA & Accessibility Testing** | `8A` *(Thinking / Standard)* | `webapp-testing`, `a11y-debugging` *(or `chrome-devtools` / `cookie-debugging`)*, `verify-and-stop`, `caveman-commit` | Playwright journeys, axe/DevTools checks, regression proof |
| **Refactoring / Bugfix / Regression Rescue** | `8B` *(multi-file refactor)* / `8A` *(targeted fix)* | `safe-refactor` *(refactor)* or `surgical-patch` + `investigate-first` / `diagnosing-bugs` *(bugfix)*, `ponytail`, `caveman-commit` | Structural cleanup, dead-code removal, narrow bug fixes |
| **Cloud / CI / AI / MCP Integrations** *(Optional)* | `8A` *(Thinking / Standard)* | Active Cloud/CI/AI pack (`github-actions-templates`, `deployments-cicd`, `env-vars`, `vercel-functions`, `ai-sdk`, `ai-gateway`, `mcp-builder`, `gemini-api-dev`), `verify-and-stop`, `caveman-commit` | CI workflows, Vercel config, LLM/MCP endpoints (only when enabled in `project-context.md`) |

> **Mixed-Category Phase Rule:**
> - Prefer **1 primary category per Step 8 phase**.
> - If a phase combines 2 closely-coupled categories (e.g., Backend API + Unit Tests) whose combined unique heavy domain skills remain `≤ 3`, keep them in one phase and list per-task-range category → `$skill` lines inside that phase's prompt.
> - If a phase spans unrelated categories requiring `> 3` heavy domain skills (e.g., DB + UI + E2E), **split it into separate Step 8 phases** (`Phase Na`, `Phase Nb`, ...) so each gets its own fresh chat, right Builder Track, and lean skill budget.

### Example 3-Phase Feature Breakdown

| Step 8 Phase | Builder Track | Active Skills (`≤ 3` heavy + commit) | Focus |
| :--- | :---: | :--- | :--- |
| **Phase 1 — Backend / DB** | `8A` | `tdd`, `nodejs-backend-patterns`, `caveman-commit` | Schema, validation, endpoints, unit/integration tests |
| **Phase 2 — Frontend / UI** | `8B` | `accessibility`, `mui` *(or `tailwind-design-system`)*, `ponytail`, `caveman-commit` | Components, state, responsive + keyboard polish |
| **Phase 3 — E2E & QA** | `8A` | `webapp-testing`, `a11y-debugging`, `verify-and-stop`, `caveman-commit` | Playwright journeys, axe checks, regression proof |

---

## Step 9 Review Category-to-Skill Routing (Post-Implement Code Review)

Step 9 splits review (`9A`, `Author ≠ Reviewer`) from gates & PR docs (`9B`). Start with `speckit-code-review` as the baseline, then attach **1–2 matching depth lenses** only for the layers actually changed in `git diff main...HEAD` (keep `9A` at `≤ 3` heavy skills; leave `verify-and-stop` and `pr` on `9B`).

| Diff Category (What Changed on Branch) | `9A` Review Skills (`≤ 3` heavy) | Focus |
| :--- | :--- | :--- |
| **General feature / scope / clean code** *(baseline)* | `speckit-code-review` *(or `ponytail-review` outside Spec-Kit)* | Diff scope vs. `plan.md`/`tasks.md`, Article VII, DRY/KISS/YAGNI, SOLID |
| **Auth / Security / API Boundaries / Input Validation** | `speckit-code-review`, `security-audit` *(+ active auth pack if changed)* | Authz/authn, cookie/session flags, injection, input validation, secrets |
| **Frontend / UI / Accessibility** | `speckit-code-review`, `accessibility` *(or `web-design-guidelines`)* | WCAG semantics, keyboard nav, focus states, UI states & visual hygiene |
| **React / Next.js / Performance / CWV** | `speckit-code-review`, `vercel-react-best-practices` *(or `core-web-vitals`)* | Re-renders, waterfalls, bundle impact, LCP/CLS/INP regressions |
| **Database / Migrations / Backend Error Paths** | `speckit-code-review`, `database-migration` *(or `error-handling-patterns`)* | Rollback safety, indexes, N+1/egress, error propagation & retries |
| **Complex TypeScript / Shared Contracts** | `speckit-code-review`, `typescript-advanced-types` | Type soundness, narrowing, DTO/schema drift, generics |
| **Small PR / Quick Sanity Check** | `caveman-review` *(replaces `speckit-code-review`)* | Fast, token-lean one-line-per-finding check |
| **Addressing `9A` Review Findings** | `receiving-code-review` *(optional — `obra/superpowers`)* | Verify each finding technically before patching; avoid blind edits |

---

## Two Generic App Configuration Examples

### Example A — Classic Full-Stack App (`React + MUI + Express + Postgres + Custom JWT + Playwright`)
- **Enable in `project-context.md`:**
  - Web UI: `accessibility`, `mui`
  - Backend/DB: `nodejs-backend-patterns`, `database-migration`, `error-handling-patterns`
  - Security: `security-audit`
  - Testing: `webapp-testing`, `a11y-debugging`
- **Skip completely:** `better-auth-*`, `neon-postgres`, `tailwind-design-system`, `shadcn`, `vercel-*`.

### Example B — Modern Serverless SaaS (`Next.js + Tailwind + shadcn + Better Auth + Neon + Vercel`)
- **Enable in `project-context.md`:**
  - Web UI: `vercel-react-best-practices`, `tailwind-design-system`, `shadcn`, `accessibility`
  - Auth: `better-auth-best-practices`, `better-auth-security-best-practices`
  - Backend/DB: `neon-postgres`, `neon-postgres-egress-optimizer`
  - Cloud: `vercel-cli`, `deployments-cicd`
- **Skip completely:** `mui`, `nodejs-backend-patterns`, `supabase`.
