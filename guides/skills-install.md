# Skills Installation Guide

> **Missing Skill Rule:** Only **GitHub Spec-Kit** (`/speckit-*`) is required to run this workflow. Every Layer 1 and Layer 2 skill below is an **optional accelerator** — if you don't have a skill installed, either install its pack below or simply remove that `$skill` line from the prompt and the workflow still runs cleanly on `constitution.md` + `project-context.md`.

Most skills referenced in [skills-catalog.md](../skills-catalog.md) come from ~12 open-source repositories (installed via `npx skills add <owner/repo>`), 3 Antigravity plugins, and 2 custom skills bundled right inside this repo's [skills/](../skills/) folder.

> **Multi-agent note:** `npx skills add <owner/repo>` installs skills into `~/.agents/skills/` (compatible with Antigravity, Claude Code, Codex, Cursor, ZCode, and other Agent Skills clients). Add `--skill <name>` if you only want a single skill instead of the full pack.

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

Two custom review skills used by this playbook aren't published in an external pack, so they are bundled directly in this repository:

| Skill | Used In | Bundled File |
| :--- | :--- | :--- |
| `spec-review-best-practices` | Steps `4b`, `7` | [skills/spec-review-best-practices/SKILL.md](../skills/spec-review-best-practices/SKILL.md) |
| `speckit-code-review` | Step `9` | [skills/speckit-code-review/SKILL.md](../skills/speckit-code-review/SKILL.md) |

**Install locally (from this repo root):**

```bash
mkdir -p ~/.agents/skills
ln -sfn "$(pwd)/skills/spec-review-best-practices" ~/.agents/skills/spec-review-best-practices
ln -sfn "$(pwd)/skills/speckit-code-review" ~/.agents/skills/speckit-code-review
```

*(Prefer a standalone copy instead of symlinks? Replace `ln -sfn` with `cp -R`. If your client reads `~/.claude/skills/` or `~/.zcode/skills/`, mirror the same command there.)*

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

### Backend / API / Database
- **[wshobson/agents](https://github.com/wshobson/agents)** — `npx skills add wshobson/agents` *(or add `--skill <name>`)* → `nodejs-backend-patterns`, `error-handling-patterns`, `typescript-advanced-types`, `database-migration`
- **[neondatabase/agent-skills](https://github.com/neondatabase/agent-skills)** — `npx skills add neondatabase/agent-skills` → `neon-postgres`, `neon-postgres-egress-optimizer`
- **[supabase/agent-skills](https://github.com/supabase/agent-skills)** — `npx skills add supabase/agent-skills` → `supabase`, `supabase-postgres-best-practices`

### Auth & Security
- **[cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill)** — `npx skills add cloudflare/security-audit-skill` → `security-audit`
- **[better-auth/skills](https://github.com/better-auth/skills)** — `npx skills add better-auth/skills` → `better-auth-best-practices`, `better-auth-security-best-practices`, `email-and-password-best-practices`, `organization-best-practices`, `two-factor-authentication-best-practices`

### E2E / Browser QA & Debugging
- **[anthropics/skills](https://github.com/anthropics/skills)** — `npx skills add anthropics/skills` → `webapp-testing`
- **[JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman)** — `npx skills add JuliusBrussee/caveman` → `investigate-first`
- **[mattpocock/skills](https://github.com/mattpocock/skills)** — `npx skills add mattpocock/skills` → `diagnosing-bugs`
- **Antigravity Chrome DevTools Plugin (`chrome-devtools-plugin`)** — install via the **Antigravity Plugins Manager** → `chrome-devtools`, `a11y-debugging`, `cookie-debugging`

### Cloud / CI / AI Features *(Optional)*
- **[wshobson/agents](https://github.com/wshobson/agents)** — `npx skills add wshobson/agents --skill github-actions-templates` → `github-actions-templates`
- **[anthropics/skills](https://github.com/anthropics/skills)** — `npx skills add anthropics/skills` → `mcp-builder`
- **Antigravity Vercel Plugin (`vercel-plugin`)** — install via the **Antigravity Plugins Manager** → `vercel-cli`, `deployments-cicd`, `env-vars`, `vercel-functions`, `ai-sdk`, `ai-gateway`
- **Antigravity Gemini API Plugin (`gemini-api`)** — install via the **Antigravity Plugins Manager** → `gemini-api-dev`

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
| `ai-gateway` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `ai-sdk` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `archify` | Plug-in — Diagrams | [tt-a1i/archify](https://github.com/tt-a1i/archify) | `npx skills add tt-a1i/archify` |
| `best-practices` | L1 — Universal Core | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `better-auth-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `better-auth-security-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `caveman-commit` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `caveman-explore` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `caveman-review` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `chrome-devtools` | L2 — E2E / Browser QA | Antigravity `chrome-devtools-plugin` | Antigravity Plugins Manager |
| `codebase-design` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `cookie-debugging` | L2 — E2E / Browser QA | Antigravity `chrome-devtools-plugin` | Antigravity Plugins Manager |
| `core-web-vitals` | L2 — Web Frontend / UI | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `database-migration` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill database-migration` |
| `deployments-cicd` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `design-taste-frontend` | L2 — Web Frontend / UI | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `npx skills add Leonxlnx/taste-skill` |
| `diagnosing-bugs` | L2 — E2E / Browser QA | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `domain-modeling` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `email-and-password-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `env-vars` | L2 — Cloud / CI / AI | Antigravity `vercel-plugin` | Antigravity Plugins Manager |
| `error-handling-patterns` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill error-handling-patterns` |
| `floorplan` | Plug-in — Wiring / Health | [haydenschmitty/floorplan](https://github.com/haydenschmitty/floorplan) | Clone + symlink (see [tools-playbook.md](../tools-playbook.md)) |
| `frontend-design` | L2 — Web Frontend / UI | [anthropics/skills](https://github.com/anthropics/skills) | `npx skills add anthropics/skills` |
| `gemini-api-dev` | L2 — Cloud / CI / AI | Antigravity `gemini-api` | Antigravity Plugins Manager |
| `github-actions-templates` | L2 — Cloud / CI / AI | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill github-actions-templates` |
| `graphify` | Plug-in — Repo Graph | [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | `uv tool install graphifyy && graphify install` |
| `grilling` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `harden` | L2 — Web Frontend / UI | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `npx skills add pbakaus/impeccable` |
| `investigate-first` | L2 — E2E / Browser QA | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `mcp-builder` | L2 — Cloud / CI / AI | [anthropics/skills](https://github.com/anthropics/skills) | `npx skills add anthropics/skills` |
| `migration` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `mui` | L2 — Web Frontend / UI | [davila7/claude-code-templates](https://github.com/davila7/claude-code-templates) | `npx skills add davila7/claude-code-templates --skill mui` |
| `neon-postgres` | L2 — Backend / API / DB | [neondatabase/agent-skills](https://github.com/neondatabase/agent-skills) | `npx skills add neondatabase/agent-skills` |
| `neon-postgres-egress-optimizer` | L2 — Backend / API / DB | [neondatabase/agent-skills](https://github.com/neondatabase/agent-skills) | `npx skills add neondatabase/agent-skills` |
| `nodejs-backend-patterns` | L2 — Backend / API / DB | [wshobson/agents](https://github.com/wshobson/agents) | `npx skills add wshobson/agents --skill nodejs-backend-patterns` |
| `organization-best-practices` | L2 — Auth & Security | [better-auth/skills](https://github.com/better-auth/skills) | `npx skills add better-auth/skills` |
| `performance` | L2 — Web Frontend / UI | [addyosmani/web-quality-skills](https://github.com/addyosmani/web-quality-skills) | `npx skills add addyosmani/web-quality-skills` |
| `polish` | L2 — Web Frontend / UI | [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | `npx skills add pbakaus/impeccable` |
| `ponytail` | L1 — Universal Core | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `npx skills add DietrichGebert/ponytail` |
| `ponytail-review` | L1 — Universal Core | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `npx skills add DietrichGebert/ponytail` |
| `pr` | L1 — Universal Core | [mattpocock/skills](https://github.com/mattpocock/skills) | `npx skills add mattpocock/skills` |
| `safe-refactor` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
| `security-audit` | L2 — Auth & Security | [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | `npx skills add cloudflare/security-audit-skill` |
| `shadcn` | L2 — Web Frontend / UI | [shadcn/ui](https://github.com/shadcn/ui) | `npx skills add shadcn/ui` |
| `spec-review-best-practices` | L1 — Bundled Custom | This repo ([skills/](../skills/spec-review-best-practices/SKILL.md)) | Symlink or copy from `./skills/` (Section 2) |
| `speckit-*` *(9 core commands)* | Prerequisite — Core | [github/spec-kit](https://github.com/github/spec-kit) | `uv tool install specify-cli --from git+https://github.com/github/spec-kit.git` |
| `speckit-code-review` | L1 — Bundled Custom | This repo ([skills/](../skills/speckit-code-review/SKILL.md)) | Symlink or copy from `./skills/` (Section 2) |
| `supabase` | L2 — Backend / API / DB | [supabase/agent-skills](https://github.com/supabase/agent-skills) | `npx skills add supabase/agent-skills` |
| `supabase-postgres-best-practices` | L2 — Backend / API / DB | [supabase/agent-skills](https://github.com/supabase/agent-skills) | `npx skills add supabase/agent-skills` |
| `surgical-patch` | L1 — Universal Core | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `npx skills add JuliusBrussee/caveman` |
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
