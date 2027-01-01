# Project Context — `{{PROJECT_NAME}}`

> **Single Source of Truth:** Copy this file to `project-context.md` once per project. All Spec-Kit prompts reference this file instead of repeating stack, paths, and quality gates in every prompt.
> **Playbook Schema:** `2.0`

---

## 1. Project Identity

- **Project Name:** `{{PROJECT_NAME}}`
- **Mode:** `{{PROJECT_MODE}}` *(Solo Portfolio | Team Repository)*
- **Role / Lane:** `{{ROLE}}` *(e.g., Full-Stack Engineer | Frontend Lead | Solo Builder)*
- **Default Size Profile:** `{{DEFAULT_PROFILE}}` *(S | M | L)*

---

## 2. Workspace & Boundary Paths

- **Application Repo Path:** `{{APP_REPO_PATH}}` *(e.g., `../my-app`)*
- **Spec-Kit Root (`.specify/` & `specs/`):** `{{SPECKIT_ROOT_PATH}}` *(recommended: sibling root outside app repo, or `.git/info/exclude` inside repo)*
- **Playbooks Path:** `{{PLAYBOOKS_PATH}}` *(e.g., `./playbooks`)*
- **Boundary Rule:** Never copy `.specify/`, `specs/`, `playbooks/`, `floorplan/`, `graphify-out/`, or `.archify/` into tracked app PRs.

---

## 3. Technology Stack

- **Frontend:** `{{FRONTEND_STACK}}` *(e.g., React 19 + TypeScript + Vite)*
- **Styling / UI Kit:** `{{UI_STACK}}` *(e.g., Tailwind CSS + shadcn/ui | MUI)*
- **Backend / Runtime:** `{{BACKEND_STACK}}` *(e.g., Express / Hono / Next.js API)*
- **Database / Storage:** `{{DATABASE_STACK}}` *(e.g., PostgreSQL / Neon / SQLite / R2)*
- **Auth:** `{{AUTH_STACK}}` *(e.g., Better Auth | Custom JWT + HttpOnly Cookies | Clerk)*
- **Language Strictness:** `{{LANGUAGE_STRICTNESS}}` *(e.g., TypeScript strict mode)*

---

## 4. Binding Quality Gates (Deterministic Checks)

Replace with exact repo scripts run at every Step 8 phase boundary and in Step 9:

- **Static / Integrity Check:** `{{CHECK_CMD}}` *(e.g., `pnpm typecheck && pnpm lint`)*
- **Format Check:** `{{FORMAT_CMD}}` *(e.g., `pnpm format:check`)*
- **Unit / Integration Tests:** `{{UNIT_TEST_CMD}}` *(e.g., `pnpm test`)*
- **End-to-End Tests:** `{{E2E_CMD}}` *(e.g., `pnpm test:e2e`)*
- **Production Build:** `{{BUILD_CMD}}` *(e.g., `pnpm build`)*
- **Monorepo Scoped Examples *(optional)*:** `pnpm --filter web typecheck && pnpm --filter web test` · `pnpm --filter api lint && pnpm --filter api test` · `npm test --workspace=packages/core`

---

## 5. Constitution Reference

- **Path:** `{{CONSTITUTION_PATH}}` *(e.g., `.specify/memory/constitution.md`)*
- **Current Version:** `{{CONSTITUTION_VERSION}}` *(e.g., `1.0.0`)*
- **Core Articles:** `{{CONSTITUTION_ARTICLES}}` *(e.g., `Articles I–VII`)*

---

## 6. Active Layer 2 Skill Packs (Check Only What This App Uses)

> Reference [skills-catalog.md](./skills-catalog.md). Keep **`≤ 3` skills total per step or Step 8 phase**.
> **Reproducibility Tip:** If your team uses `skills.sh`, commit `skills-lock.json` and reinstall pinned versions with `npx skills install` (inspect untrusted setup scripts before running — see [guides/skills-install.md](./guides/skills-install.md)).

- **Web Frontend / UI *(Steps 2, 8-UI, 9)*:**
  - [ ] `accessibility`
  - [ ] `frontend-design` / `design-taste-frontend` / `polish` / `harden`
  - [ ] `core-web-vitals` / `web-design-guidelines` / `seo`
  - [ ] Stack pack: `{{UI_STACK_SKILLS}}` *(e.g., `mui` or `tailwind-design-system` + `shadcn` + `vercel-react-best-practices` / `figma`)*
- **Backend / API / DB / ORM *(Steps 5, 8-Backend)*:**
  - [ ] `nodejs-backend-patterns` *(or Python / FastAPI pack via `npx skills find fastapi`)*
  - [ ] `error-handling-patterns`
  - [ ] `typescript-advanced-types`
  - [ ] `database-migration`
  - [ ] DB host / ORM pack: `{{DB_HOST_SKILLS}}` *(e.g., `neon-postgres`, `neon-postgres-egress-optimizer`, `supabase-postgres-best-practices`, `prisma/skills`, `drizzle-best-practices`)*
- **Mobile / Cross-Platform *(Steps 5, 8-Mobile, 9)*:**
  - [ ] `expo/skills` *(Expo / React Native full-stack mobile)*
  - [ ] `app-store-review` *(iOS / macOS / React Native / Expo store compliance)*
- **Payments & Billing *(Steps 5, 8-Billing, 9)*:**
  - [ ] Stripe (`stripe agent setup` / `npx skills add https://docs.stripe.com`)
- **Auth & Security *(Steps 1, 5, 8-Auth, 9)*:**
  - [ ] `security-audit`
  - [ ] Better Auth pack: `better-auth-best-practices`, `better-auth-security-best-practices`, `email-and-password-best-practices`, `organization-best-practices`, `two-factor-authentication-best-practices`
  - [ ] Auth alternative slot: `auth` *(Clerk / Auth0 / Vercel Auth)*
- **E2E / Browser QA & Debugging *(Step 8-QA, bugfixes)*:**
  - [ ] `webapp-testing` *(optional: `playwright-skill`, `agent-browser`)*
  - [ ] `chrome-devtools` / `a11y-debugging` / `cookie-debugging`
  - [ ] `diagnosing-bugs` / `investigate-first` *(optional: `systematic-debugging`)*
- **Cloud / Containers / CI / AI Features *(Optional)*:**
  - [ ] `github-actions-templates`
  - [ ] Vercel pack: `vercel-cli`, `deployments-cicd`, `env-vars`, `vercel-functions`
  - [ ] Official vendor cloud/container packs: `cloudflare/skills`, `docker/skills`, `google/skills`, `microsoft/skills` *(or `aws-advisor`)*
  - [ ] AI / MCP / Evals pack: `ai-sdk`, `ai-gateway`, `mcp-builder`, `gemini-api-dev`, `ai-evals-course/evals-skills`
- **Workflow / Discovery / Zero-Extra-Repo Add-ons *(Optional)*:**
  - [ ] `vercel-labs/skills@find-skills` *(live discovery for uncommon stacks)*
  - [ ] `addyosmani/agent-skills` *(24-skill SDLC pack)* · `obra/superpowers` (`brainstorming`, `finishing-a-development-branch`, `receiving-code-review`) · `codegraph`
  - [ ] Zero-extra-repo wins: `setup-pre-commit`, `git-advanced-workflows`, `lean-build`

---

## 7. Active Tool Plug-in Gates (Defaults by Profile)

- [ ] **Graphify** *(Step 0 — Profile `L` or unfamiliar/large repos)*
- [ ] **EGM** *(Pre-Step 5 — Profile `L` greenfield or high-risk specs)*
- [ ] **Floorplan** *(Steps 8 & 9 — Profile `M` / `L` full-stack web apps)*
- [ ] **Archify** *(Steps 5 & 9 — ERDs, auth sequences, PR/portfolio diagrams)*

---

## 8. AI Tools, Agents & Model Mapping *(Bring Your Own Stack)*

Map each **Cognitive Tier (`T1–T4`)** to whatever AI coding tool, agent, IDE, CLI, cloud model, or local LLM you use (see [ai-roster.md](./ai-roster.md) for optional presets). Base playbooks stay completely tool- and model-agnostic.

| Tier | Typical Role & Steps | Primary Tool / Agent & Model | Default Depth | Fallback *(if unavailable / quota limit)* |
| :---: | :--- | :--- | :--- | :--- |
| `T1` | **Architect / Author** *(Steps 1-new, 2, 5, 8D Rescue)* | `{{T1_TOOL_MODEL}}` | `High / Max` | `{{T1_FALLBACK}}` |
| `T2` | **Auditor / Reviewer** *(Steps 3, 4b, 7, 9A — ≠ Author family)* | `{{T2_TOOL_MODEL}}` | `High / Max` | `{{T2_FALLBACK}}` |
| `T3` | **Builder** *(Steps 7b, 8A API/DB/E2E, 8B UI/Refactor, 8C Tests)* | `{{T3_TOOL_MODEL}}` | `Low / Medium / High` | `{{T3_FALLBACK}}` |
| `T4` | **Clerk / Scout** *(Steps 0, 1-patch, 4, 6, 9B Docs)* | `{{T4_TOOL_MODEL}}` | `Low / Medium` | `{{T4_FALLBACK}}` |

> **Two-Brain Rule (`Author ≠ Auditor`):** Whenever possible, map `T2` to a different model family than `T1` / `T3`. **Single-model stack?** Run `T2` in a **fresh chat session** with an explicit adversarial review prompt so prior reasoning does not bias the audit.

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
