# Skills Installation Guide

> **Missing Skill Rule:** Only **GitHub Spec-Kit** (`/speckit-*`) is required to run this workflow. Every Layer 1 and Layer 2 skill below is an **optional accelerator** — if you don't have a skill installed, either install its pack below or simply remove that `$skill` line from the prompt and the workflow still runs cleanly on `constitution.md` + `project-context.md`.

### Installation Order (Start Here)

1. **Step 1 — Required Prerequisite:** Install **GitHub Spec-Kit** (`specify-cli` + `specify init --here`) — see **Section 1**.
2. **Step 2 — Bundled Skills:** Install `speckit-playbook`, `speckit-code-review`, and `spec-review-best-practices` (`npx skills add ahmad-elshowair/spec-kit-playbook` or local symlink/copy) — see **Section 2**.
3. **Step 3 — Recommended Layer 1 Core Packs:** Install the 4 lean universal workflow packs — see **Section 3**.
4. **Step 4 — Optional Layer 2 Packs (by Stack):** Install only packs that match your repo's actual stack — see **Section 4**.

> **Skill Supply-Chain Safety & `skills-lock.json` Hygiene:**
> - **Prefer official vendor repos** (`prisma/skills`, `cloudflare/skills`, `docker/skills`, `expo/skills`, Stripe, `google/skills`, `microsoft/skills`, `better-auth/skills`, etc.) and inspect a skill's `SKILL.md` before installing.
> - **Watch for lookalikes:** avoid suspicious `-kit` registry clones, unexpected bundled binaries, or obfuscated setup scripts (per Snyk/JFrog *LeaderboardCoup* reports).
> - **Pin team installs:** commit a hash-pinned `skills-lock.json` and run `npx skills install` so every developer and CI runner gets identical skill versions.
> - **Never auto-install silently:** run `npx skills find <keyword>` only to discover candidates for uncommon stacks, then audit before adding.

### Multi-Client Skill Directory Paths

`npx skills add <owner/repo>` installs skills into `~/.agents/skills/` (or project-local `.agents/skills/`). Add `--skill <name>` to install a single skill instead of a full pack. Common client lookup paths:

| AI Tool / Client | Global Directory | Project-Local |
| :--- | :--- | :--- |
| **Shared Agent Skills Standard** *(default)* | `~/.agents/skills/` | `.agents/skills/` |
| **Claude Code** | `~/.claude/skills/` | `.claude/skills/` |
| **Cursor** | `~/.cursor/skills/` | `.cursor/skills/` |
| **OpenAI Codex** | `~/.codex/skills/` | `.codex/skills/` |
| **Gemini CLI / Antigravity** | `~/.gemini/skills/` | `.gemini/skills/` |
| **ZCode** | `~/.zcode/skills/` | `.zcode/skills/` |
| **OpenCode** | `~/.config/opencode/skills/` | `.opencode/skills/` |

---

## 1. Prerequisites — GitHub Spec-Kit Core *(Required)*

- **Source:** [github/spec-kit](https://github.com/github/spec-kit)
- **Install & initialize:**
  ```bash
  uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
  specify init --here
  ```
  *(Or run without a global install: `uvx --from git+https://github.com/github/spec-kit.git specify init --here`.)*
- **Provides:** `/speckit-constitution`, `/speckit-specify`, `/speckit-clarify`, `/speckit-checklist`, `/speckit-plan`, `/speckit-tasks`, `/speckit-analyze`, `/speckit-implement`, `/speckit-converge`.
- **Inline playbook gates (no install needed):** `/speckit-reconcile` (Step 4b) and `/speckit-remediate` (Step 7b) are inline prompts defined directly in [templates/feature-playbook.template.md](../templates/feature-playbook.template.md).

---

## 2. Bundled Custom Skills *(Included in `./skills/`)*

Three custom skills are bundled directly in this repository:

| Skill | Used In | Bundled File |
| :--- | :--- | :--- |
| `speckit-playbook` | Interactive orchestrator (`init`, `new`, `next`, `handoff`, `doctor`, `retro`, `help`) | [skills/speckit-playbook/SKILL.md](../skills/speckit-playbook/SKILL.md) |
| `spec-review-best-practices` | Steps `4b`, `7` | [skills/spec-review-best-practices/SKILL.md](../skills/spec-review-best-practices/SKILL.md) |
| `speckit-code-review` | Step `9` | [skills/speckit-code-review/SKILL.md](../skills/speckit-code-review/SKILL.md) |

**Install via `skills` CLI (works in any repo):**

```bash
npx skills add ahmad-elshowair/spec-kit-playbook
```

**Or install locally (from a clone of this repo):**

```bash
mkdir -p ~/.agents/skills
ln -sfn "$(pwd)/skills/speckit-playbook" ~/.agents/skills/speckit-playbook
ln -sfn "$(pwd)/skills/spec-review-best-practices" ~/.agents/skills/spec-review-best-practices
ln -sfn "$(pwd)/skills/speckit-code-review" ~/.agents/skills/speckit-code-review
```

*(Prefer standalone copies instead of symlinks? Replace `ln -sfn` with `cp -R`. Mirror to any client-specific directory from the Multi-Client Skill Directory Paths table above if needed.)*

---

## 3. Layer 1 — Universal Core Skill Packs *(Recommended for Every Project)*

Install these 4 packs once to cover every Layer 1 core skill referenced in [skills-catalog.md](../skills-catalog.md):

| Pack | Source Repository | Install Command | Layer 1 Skills Included *(+ Bonus Layer 2)* |
| :--- | :--- | :--- | :--- |
| **Caveman** | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` | `caveman-explore`, `caveman-review`, `caveman-commit`, `safe-refactor`, `migration`, `surgical-patch`, `verify-and-stop` *(+ `investigate-first`)* |
| **Ponytail** | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `npx skills add DietrichGebert/ponytail` | `ponytail`, `ponytail-review` |
| **Matt Pocock Skills** | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` | `domain-modeling`, `grilling`, `codebase-design`, `tdd`, `pr` *(+ `diagnosing-bugs`)* |
| **Web Quality Skills** | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` | `best-practices` *(+ `accessibility`, `core-web-vitals`, `performance`)* |

---

## 4. Layer 2 — App-Type Skill Packs *(Install Only What Your Stack Uses)*

Match these to the packs you check in [project-context.template.md](../project-context.template.md) Section 6.

### Web Frontend / UI
- **[addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills)** — `npx skills add addyosmani/web-quality-skills` → `accessibility`, `core-web-vitals`, `performance`
- **[vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills)** — `npx skills add vercel-labs/agent-skills` → `vercel-react-best-practices`, `vercel-composition-patterns`, `web-design-guidelines`
- **[anthropics/skills](https://github.com/anthropics/skills)** — `npx skills add anthropics/skills` → `frontend-design`
- **[pbakaus/impeccable](https://github.com/pbakaus/impeccable)** — `npx skills add pbakaus/impeccable` → `polish`, `harden` *(module shortcuts of `impeccable`)*
- **[Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill)** — `npx skills add Leonxlnx/taste-skill` → `design-taste-frontend`
- **[shadcn/ui](https://github.com/shadcn/ui)** — `npx skills add shadcn/ui` → `shadcn`
- **[davila7/claude-code-templates](https://github.com/davila7/claude-code-templates)** — `npx skills add davila7/claude-code-templates --skill mui` → `mui`
- **[wshobson/agents](https://github.com/wshobson/agents)** — `npx skills add wshobson/agents --skill tailwind-design-system` → `tailwind-design-system`

### Backend / API / Database / ORM
- **[wshobson/agents](https://github.com/wshobson/agents)** — `npx skills add wshobson/agents` *(or add `--skill <name>`)* → `nodejs-backend-patterns`, `error-handling-patterns`, `typescript-advanced-types`, `database-migration`
- **[neondatabase/agent-skills](https://github.com/neondatabase/agent-skills)** — `npx skills add neondatabase/agent-skills` → `neon-postgres`, `neon-postgres-egress-optimizer`
- **[supabase/agent-skills](https://github.com/supabase/agent-skills)** — `npx skills add supabase/agent-skills` → `supabase`, `supabase-postgres-best-practices`
- **[prisma/skills](https://github.com/prisma/skills)** *(Official Vendor)* — `npx skills add prisma/skills` *(Prisma 8+: `npx prisma skills sync`)* → Prisma ORM
- **[ofershap/drizzle-best-practices](https://github.com/ofershap/drizzle-best-practices)** — `npx skills add ofershap/drizzle-best-practices` → Drizzle ORM
- **Python / FastAPI** *(optional)* — discover stack-matched skills with `npx skills find fastapi`

### Mobile / Cross-Platform
- **[expo/skills](https://github.com/expo/skills)** *(Official Vendor)* — `npx skills add expo/skills` → Expo / React Native full-stack mobile
- **App Store Review** *(optional)* — `app-store-review` *(iOS / macOS / React Native / Expo compliance review; discover via `npx skills find app-store-review`)*

### Payments & Billing
- **Stripe** *(Official Vendor)* — `stripe agent setup` or `npx skills add https://docs.stripe.com` → Checkout, webhooks, billing

### Auth & Security
- **[cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill)** — `npx skills add cloudflare/security-audit-skill` → `security-audit`
- **[better-auth/skills](https://github.com/better-auth/skills)** — `npx skills add better-auth/skills` → `better-auth-best-practices`, `better-auth-security-best-practices`, `email-and-password-best-practices`, `organization-best-practices`, `two-factor-authentication-best-practices`
- **Clerk / Auth0 / Vercel Auth** *(alternative slot)* — `auth` *(Antigravity `vercel-plugin` or vendor pack via `npx skills find clerk` / `npx skills find auth0`)*

### E2E / Browser QA & Debugging
- **[anthropics/skills](https://github.com/anthropics/skills)** — `npx skills add anthropics/skills` → `webapp-testing`
- **[JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman)** — `npx skills add JuliusBrussee/caveman` → `investigate-first`
- **[mattpocock/skills](https://github.com/mattpocock/skills)** — `npx skills add mattpocock/skills` → `diagnosing-bugs`
- **[tech-leads-club/agent-skills](https://github.com/tech-leads-club/agent-skills)** — `npx skills add tech-leads-club/agent-skills` → `playwright-skill` *(+ `aws-advisor`, `figma`)*
- **[full-stack-skills/agent-skills](https://github.com/full-stack-skills/agent-skills)** — `npx skills add full-stack-skills/agent-skills` → `agent-browser` *(+ `codegraph` tree-sitter alternative to Graphify)*
- **Antigravity Chrome DevTools Plugin (`chrome-devtools-plugin`)** — install via the **Antigravity Plugins Manager** → `chrome-devtools`, `a11y-debugging`, `cookie-debugging`

### Cloud / Containers / CI / AI Features *(Optional)*
- **[cloudflare/skills](https://github.com/cloudflare/skills)** *(Official Vendor)* — `npx skills add cloudflare/skills` → Workers, D1, R2, Pages
- **[docker/skills](https://github.com/docker/skills)** *(Official Vendor)* — `npx skills add docker/skills` → Dockerfiles, Compose, container hygiene
- **[google/skills](https://github.com/google/skills)** *(Official Vendor)* — `npx skills add google/skills` → GCP, Cloud Run, IAM, BigQuery
- **[microsoft/skills](https://github.com/microsoft/skills)** *(Official Vendor)* — `npx skills add microsoft/skills` → Azure / GitHub Copilot ecosystem
- **[wshobson/agents](https://github.com/wshobson/agents)** — `npx skills add wshobson/agents --skill github-actions-templates` → `github-actions-templates`
- **[anthropics/skills](https://github.com/anthropics/skills)** — `npx skills add anthropics/skills` → `mcp-builder`
- **[ai-evals-course/evals-skills](https://github.com/ai-evals-course/evals-skills)** — `npx skills add ai-evals-course/evals-skills` → LLM evals & trace debugging
- **Antigravity Vercel Plugin (`vercel-plugin`)** — install via the **Antigravity Plugins Manager** → `vercel-cli`, `deployments-cicd`, `env-vars`, `vercel-functions`, `ai-sdk`, `ai-gateway`
- **Antigravity Gemini API Plugin (`gemini-api`)** — install via the **Antigravity Plugins Manager** → `gemini-api-dev`

### High-Signal Workflow, Discovery & Zero-Extra-Repo Wins *(Optional)*
- **[vercel-labs/skills](https://github.com/vercel-labs/skills)** — `npx skills add vercel-labs/skills@find-skills` → `find-skills` *(`npx skills find <keyword>` live discovery for uncommon stacks)*
- **[addyosmani/agent-skills](https://github.com/addyosmani/agent-skills)** — `npx skills add addyosmani/agent-skills` → 24-skill production SDLC pack complementing `addyosmani/web-quality-skills`
- **[obra/superpowers](https://github.com/obra/superpowers)** — `npx skills add obra/superpowers` → `brainstorming`, `systematic-debugging`, `finishing-a-development-branch`, `receiving-code-review`
- **Zero-extra-repo wins** *(already included in packs above — no extra repo to install)*: `seo` (`addyosmani/web-quality-skills`), `setup-pre-commit` (`mattpocock/skills`), `git-advanced-workflows` (`wshobson/agents`), `lean-build` (`JuliusBrussee/caveman`)

---

## 5. Conditional Tool Plug-ins

Full trigger rules and usage live in [tools-playbook.md](../tools-playbook.md).

| Tool | Source Repository | Install Method |
| :--- | :--- | :--- |
| **Graphify** | [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | `uv tool install graphifyy && graphify install` |
| **EGM** *(Elephant-Goldfish Model)* | [google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model) | See [tools-playbook.md](../tools-playbook.md) |
| **Floorplan** | [haydenschmitty/floorplan](https://github.com/haydenschmitty/floorplan) | Clone + symlink (see [tools-playbook.md](../tools-playbook.md)) |
| **Archify** | [tt-a1i/archify](https://github.com/tt-a1i/archify) | `npx skills add tt-a1i/archify` |

---

## 6. Complete Alphabetical Skill Directory (`Cmd+F` Lookup)

| Skill Name | Layer / Category | Source / Plugin | Install Method |
| :--- | :--- | :--- | :--- |
| `a11y-debugging` | L2 — E2E / Browser QA | Antigravity `chrome-devtools-plugin` | Antigravity Plugins Manager |
| `accessibility` | L2 — Web Frontend / UI | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `addyosmani/agent-skills` | L2 — Workflow / SDLC | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) | `npx skills add addyosmani/agent-skills` |
| `agent-browser` | L2 — E2E / Browser QA | [full-stack-skills/agent-skills](https://github.com/full-stack-skills/agent-skills) | `npx skills add full-stack-skills/agent-skills` |
| `ai-evals-course/evals-skills` | L2 — Cloud / CI / AI | [ai-evals-course/evals-skills](https://github.com/ai-evals-course/evals-skills) | `npx skills add ai-evals-course/evals-skills` |
| `ai-gateway` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `ai-sdk` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `app-store-review` | L2 — Mobile / Cross-Platform | Community / Skills CLI | `npx skills find app-store-review` |
| `archify` | Plug-in — Diagrams | [tt-a1i/archify](https://github.com/tt-a1i/archify) | `npx skills add tt-a1i/archify` |
| `auth` | L2 — Auth Alternatives | Antigravity `vercel-plugin` / Vendor | Antigravity Plugins Manager or `npx skills find clerk` |
| `aws-advisor` | L2 — Cloud / CI / AI | [tech-leads-club/agent-skills](https://github.com/tech-leads-club/agent-skills) | `npx skills add tech-leads-club/agent-skills` |
| `best-practices` | L1 — Universal Core | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `better-auth-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `better-auth-security-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `brainstorming` | L2 — Workflow *(optional)* | [obra/superpowers](https://github.com/obra/superpowers) | `npx skills add obra/superpowers` |
| `caveman-commit` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `caveman-explore` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `caveman-review` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `chrome-devtools` | L2 — E2E / Browser QA | Antigravity `chrome-devtools-plugin` | Antigravity Plugins Manager |
| `cloudflare/skills` | L2 — Cloud / Containers | [cloudflare/skills](https://github.com/cloudflare/skills) *(Official)* | `npx skills add cloudflare/skills` |
| `codebase-design` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `codegraph` | L2 — Repo Graph alt | [full-stack-skills/agent-skills](https://github.com/full-stack-skills/agent-skills) | `npx skills add full-stack-skills/agent-skills` |
| `cookie-debugging` | L2 — E2E / Browser QA | Antigravity `chrome-devtools-plugin` | Antigravity Plugins Manager |
| `core-web-vitals` | L2 — Web Frontend / UI | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `database-migration` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill database-migration` |
| `deployments-cicd` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `design-taste-frontend` | L2 — Web Frontend / UI | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `npx skills add Leonxlnx/taste-skill` |
| `diagnosing-bugs` | L2 — E2E / Browser QA | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `docker/skills` | L2 — Cloud / Containers | [docker/skills](https://github.com/docker/skills) *(Official)* | `npx skills add docker/skills` |
| `domain-modeling` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `drizzle-best-practices` | L2 — ORM / Schema | [ofershap/drizzle-best-practices](https://github.com/ofershap/drizzle-best-practices) | `npx skills add ofershap/drizzle-best-practices` |
| `email-and-password-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `env-vars` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `error-handling-patterns` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill error-handling-patterns` |
| `expo/skills` | L2 — Mobile / Cross-Platform | [expo/skills](https://github.com/expo/skills) *(Official)* | `npx skills add expo/skills` |
| `figma` | L2 — Web Frontend / UI | [tech-leads-club/agent-skills](https://github.com/tech-leads-club/agent-skills) | `npx skills add tech-leads-club/agent-skills` |
| `find-skills` | L2 — Discovery | [vercel-labs/skills](https://github.com/vercel-labs/skills) | `npx skills add vercel-labs/skills@find-skills` |
| `finishing-a-development-branch` | L2 — Workflow *(optional)* | [obra/superpowers](https://github.com/obra/superpowers) | `npx skills add obra/superpowers` |
| `floorplan` | Plug-in — Wiring / Health | [haydenschmitty/floorplan](https://github.com/haydenschmitty/floorplan) | Clone + symlink (see [tools-playbook.md](../tools-playbook.md)) |
| `frontend-design` | L2 — Web Frontend / UI | [anthropics/skills](https://github.com/anthropics/skills) | `npx skills add anthropics/skills` |
| `gemini-api-dev` | L2 — Cloud / CI / AI | Antigravity `gemini-api` | Antigravity Plugins Manager |
| `git-advanced-workflows` | L2 — Zero-Extra-Repo | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill git-advanced-workflows` |
| `github-actions-templates` | L2 — Cloud / CI / AI | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill github-actions-templates` |
| `google/skills` | L2 — Cloud / Containers | [google/skills](https://github.com/google/skills) *(Official)* | `npx skills add google/skills` |
| `graphify` | Plug-in — Repo Graph | [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | `uv tool install graphifyy && graphify install` |
| `grilling` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `harden` | L2 — Web Frontend / UI | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `npx skills add pbakaus/impeccable` |
| `investigate-first` | L2 — E2E / Browser QA | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `lean-build` | L2 — Zero-Extra-Repo | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `mcp-builder` | L2 — Cloud / CI / AI | [anthropics/skills](https://github.com/anthropics/skills) | `npx skills add anthropics/skills` |
| `microsoft/skills` | L2 — Cloud / Containers | [microsoft/skills](https://github.com/microsoft/skills) *(Official)* | `npx skills add microsoft/skills` |
| `migration` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `mui` | L2 — Web Frontend / UI | [davila7/claude-code-templates](https://github.com/davila7/claude-code-templates) | `npx skills add davila7/claude-code-templates --skill mui` |
| `neon-postgres` | L2 — Backend / API / DB | [neondatabase/agent-skills](https://github.com/neondatabase/agent-skills) | `npx skills add neondatabase/agent-skills` |
| `neon-postgres-egress-optimizer` | L2 — Backend / API / DB | [neondatabase/agent-skills](https://github.com/neondatabase/agent-skills) | `npx skills add neondatabase/agent-skills` |
| `nodejs-backend-patterns` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill nodejs-backend-patterns` |
| `organization-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `performance` | L2 — Web Frontend / UI | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `playwright-skill` | L2 — E2E / Browser QA | [tech-leads-club/agent-skills](https://github.com/tech-leads-club/agent-skills) | `npx skills add tech-leads-club/agent-skills` |
| `polish` | L2 — Web Frontend / UI | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `npx skills add pbakaus/impeccable` |
| `ponytail` | L1 — Universal Core | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `npx skills add DietrichGebert/ponytail` |
| `ponytail-review` | L1 — Universal Core | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `npx skills add DietrichGebert/ponytail` |
| `pr` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `prisma/skills` | L2 — ORM / Schema | [prisma/skills](https://github.com/prisma/skills) *(Official)* | `npx skills add prisma/skills` *(or `npx prisma skills sync`)* |
| `receiving-code-review` | L2 — Workflow *(optional)* | [obra/superpowers](https://github.com/obra/superpowers) | `npx skills add obra/superpowers` |
| `safe-refactor` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `security-audit` | L2 — Auth & Security | [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | `npx skills add cloudflare/security-audit-skill` |
| `seo` | L2 — Zero-Extra-Repo | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `setup-pre-commit` | L2 — Zero-Extra-Repo | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `shadcn` | L2 — Web Frontend / UI | [shadcn/ui](https://github.com/shadcn/ui) | `npx skills add shadcn/ui` |
| `spec-review-best-practices` | L1 — Bundled Custom | This repo ([skills/](../skills/spec-review-best-practices/SKILL.md)) | `npx skills add ahmad-elshowair/spec-kit-playbook` or Section 2 |
| `speckit-*` *(9 core commands)* | Prerequisite — Core | [github/spec-kit](https://github.com/github/spec-kit) | `uv tool install specify-cli --from git+https://github.com/github/spec-kit.git` |
| `speckit-code-review` | L1 — Bundled Custom | This repo ([skills/](../skills/speckit-code-review/SKILL.md)) | `npx skills add ahmad-elshowair/spec-kit-playbook` or Section 2 |
| `speckit-playbook` | L1 — Bundled Orchestrator | This repo ([skills/](../skills/speckit-playbook/SKILL.md)) | `npx skills add ahmad-elshowair/spec-kit-playbook` or Section 2 |
| `stripe` | L2 — Payments & Billing | [Stripe](https://docs.stripe.com) *(Official)* | `stripe agent setup` or `npx skills add https://docs.stripe.com` |
| `supabase` | L2 — Backend / API / DB | [supabase/agent-skills](https://github.com/supabase/agent-skills) | `npx skills add supabase/agent-skills` |
| `supabase-postgres-best-practices` | L2 — Backend / API / DB | [supabase/agent-skills](https://github.com/supabase/agent-skills) | `npx skills add supabase/agent-skills` |
| `surgical-patch` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `systematic-debugging` | L2 — Workflow *(optional)* | [obra/superpowers](https://github.com/obra/superpowers) | `npx skills add obra/superpowers` |
| `tailwind-design-system` | L2 — Web Frontend / UI | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill tailwind-design-system` |
| `tdd` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `two-factor-authentication-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `typescript-advanced-types` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill typescript-advanced-types` |
| `vercel-cli` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `vercel-composition-patterns` | L2 — Web Frontend / UI | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `npx skills add vercel-labs/agent-skills` |
| `vercel-functions` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `vercel-react-best-practices` | L2 — Web Frontend / UI | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `npx skills add vercel-labs/agent-skills` |
| `verify-and-stop` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `web-design-guidelines` | L2 — Web Frontend / UI | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | `npx skills add vercel-labs/agent-skills` |
| `webapp-testing` | L2 — E2E / Browser QA | [anthropics/skills](https://github.com/anthropics/skills) | `npx skills add anthropics/skills` |
