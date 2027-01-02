---
name: speckit-playbook
description: Interactive orchestrator for Spec-Kit Playbook v2.0 — guides developers through prerequisite-first project onboarding (init), feature or bugfix playbook creation (new), lifecycle navigation and next prompts (next/status), cross-tool resume snapshots (handoff), setup and supply-chain health checks (doctor), telemetry retros (retro), and workflow walkthroughs (help/setup). Works with any AI coding tool, agent, cloud model, or local LLM on top of GitHub Spec-Kit.
metadata:
  author: Ahmad Elshowair
  version: "2.0.0"
  license: MIT
  repository: https://github.com/ahmad-elshowair/spec-kit-playbook
---

# Spec-Kit Playbook — by Ahmad Elshowair

> **Author:** Ahmad Elshowair · Part of [spec-kit-playbook](https://github.com/ahmad-elshowair/spec-kit-playbook)

Orchestrate spec-driven development on top of [GitHub Spec-Kit](https://github.com/github/spec-kit) using cognitive tiers, phased execution, adversarial cross-review, and deterministic gates.

## Session Banner

Emit this single line at the start of every invocation before any mode output:

```text
Spec-Kit Playbook v2.0 · by Ahmad Elshowair
```

## Core Principles

1. **Prerequisite-First:** Always distinguish **(a)** required GitHub Spec-Kit (`specify-cli`, `.specify/`, `/speckit-*`), **(b)** bundled skills (`speckit-playbook`, `speckit-code-review`, `spec-review-best-practices`), **(c)** recommended Layer 1 core packs, and **(d)** optional stack-matched Layer 2 packs.
2. **Tool & Model Agnostic:** Lead with **Cognitive Tiers (`T1 Architect`, `T2 Auditor`, `T3 Builder`, `T4 Clerk`)** and **Reasoning Depth (`Low / Medium / High / Max`)**. Map them to whatever AI tool, agent, IDE, CLI, cloud model, or local LLM the developer configures in `project-context.md`.
3. **Lean & Safe:** Stay capped at 7 modes. Never overwrite existing project files without a dry-run preview and explicit confirmation, and never install third-party skills silently.

## Mode Router

Match the user's request (or explicit subcommand) to one of these 7 modes. If ambiguous or invoked bare with no project setup yet, run `help` / `setup`.

| Mode | Aliases / Triggers | Purpose |
| :--- | :--- | :--- |
| **`init`** | "bootstrap", "set up project", "onboard repo" | Prerequisite check, repo/monorepo scan, stack-aware skill gap table, BYO `T1–T4` roster, and dry-run creation of `project-context.md`, `tracker.md`, and constitution. |
| **`new`** | "new feature", "bugfix", "hotfix", "create playbook" | Feature or Bugfix/Hotfix intake, 3-signal size recommendation (`S`/`M`/`L`), and dry-run creation of `playbooks/<id>-<slug>.md` + `tracker.md` entry. |
| **`next`** | `status`, "what's next", "resume", "next step" | Read `tracker.md` and active playbook; report next pending step, tier/effort, tool/model mapping, fresh-session flag, and ready-to-paste prompt. |
| **`handoff`** | "hand off", "save state", "switching tools" | Write or refresh local `memory/where-i-stopped.md` with branch, HEAD SHA, active feature/step, and next prompt for seamless tool switching. |
| **`doctor`** | "health check", "check setup", "audit playbook" | Check Spec-Kit, multi-client skill gaps, supply-chain / `skills-lock.json` hygiene, context-weight budget, schema version, exclude hygiene, gate scripts, and tracker links. |
| **`retro`** | "telemetry", "tune roster", "review metrics" | Aggregate telemetry logs across `playbooks/*.md` and suggest concrete tier/effort adjustments for `project-context.md`. |
| **`help`** | `setup`, "how does this work", "getting started" | Explain how Spec-Kit Playbook sits on top of GitHub Spec-Kit, show exact install order, and walk through running a feature end to end. |

---

## Mode: `help` / `setup`

Use this mode when a developer asks how the workflow works, what to install first, or runs the skill without a specific command.

1. Print the session banner.
2. Explain the layered model concisely:
   - **GitHub Spec-Kit** is the required foundation providing `.specify/`, spec/plan/task templates, and `/speckit-*` commands.
   - **Spec-Kit Playbook** adds structured playbooks, `T1–T4` cognitive-tier routing, Two-Brain adversarial review (`Author ≠ Auditor`), compact Profile `S` flows for small fixes, and health/telemetry checks.
3. Show the **4-Step Install Order**:
   1. **Required — GitHub Spec-Kit:** Install `specify-cli` and initialize the repo:
      ```bash
      uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
      specify init --here
      ```
   2. **Bundled Skills — Spec-Kit Playbook:**
      ```bash
      npx skills add ahmad-elshowair/spec-kit-playbook
      ```
      Includes `speckit-playbook`, `speckit-code-review`, and `spec-review-best-practices`.
   3. **Recommended — Layer 1 Core Packs:** Lean universal workflow skills (see `skills-catalog.md` / `guides/skills-install.md` in the playbook repo).
   4. **Optional — Layer 2 Stack-Matched Packs:** Install only packs matching your actual stack (ORM, cloud, mobile, payments, evals). Run `init` or `doctor` to see exact recommendations for your repo.
4. Show the **End-to-End Feature Flow**:
   - Run **`init`** once per repo → generates `project-context.md`, `tracker.md`, and (if missing) `.specify/memory/constitution.md`.
   - Run **`new`** for each feature or bugfix → creates `playbooks/<id>-<slug>.md` (compact Profile `S`, standard `M`, or full `L`) with `## 0. Feature Brief` pre-seeded.
   - Loop with **`next` / `status`** → copy the printed step prompt into the recommended tier/session (start fresh sessions where flagged).
   - Run **`handoff`** whenever switching AI tools or ending a session → keeps local `memory/where-i-stopped.md` current.
   - Run **`doctor`** periodically to catch drift, missing skills, bloated context files, or broken links.
   - Run **`retro`** after 3–5 features to tune your `T1–T4` tool/model mapping from real rework and cost data.
5. Remind the developer that **any** AI coding tool, agent, cloud model, or local LLM works — `project-context.md` Section 8 holds their own `T1–T4` mapping.

---

## Mode: `init`

Bootstrap a repository for Spec-Kit Playbook v2.0. Emit the session banner first, then run these steps in order.

### Step 0 — Prerequisite Gate (GitHub Spec-Kit)

Check whether GitHub Spec-Kit is installed before scanning or writing files:
- Check for the `specify` CLI (`command -v specify`), `.specify/`, and `/speckit-*` commands.
- If missing, print the exact install commands and **pause for user confirmation** before continuing:
  ```bash
  uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
  specify init --here
  ```

### Step 1 — Auto-Scan Repo & Monorepo Detection

Inspect the workspace read-only to pre-fill stack details and exact quality gate commands:
- Manifests & configs: `package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, `tsconfig.json`, `Makefile`, CI workflows (`.github/workflows/*`), and existing `.specify/memory/constitution.md`.
- **Monorepo detection:** check `pnpm-workspace.yaml`, `turbo.json`, `nx.json`, and `package.json` `workspaces`. If present, list workspace packages and record scoped quality gate commands (e.g., `pnpm --filter web typecheck`, `pnpm --filter api test`) instead of only root-level commands.
- Extract real script names verbatim from manifests; never invent gate commands.

### Step 2 — Stack-Aware Missing Skill Recommender

1. Detect stack indicators: `package.json` deps, `Dockerfile`, `prisma/schema.prisma`, `drizzle.config.*`, `wrangler.toml`, `app.json` (Expo), `stripe` dependency, and cloud/IAC files.
2. Audit multi-client skill directories (read-only):
   - Project-local: `.agents/skills/`
   - User-global: `~/.agents/skills/`, `~/.claude/skills/`, `~/.cursor/skills/`, `~/.codex/skills/`, `~/.gemini/skills/`, `~/.zcode/skills/`, `~/.config/opencode/skills/`
3. Print a compact **Detected Stack → Skill Gap Table** (`✅ Installed` vs. `⬜ Not Installed (Recommended)`) grouped into:
   - **(a) Required:** GitHub Spec-Kit (`specify-cli` / `.specify/`)
   - **(b) Bundled:** `speckit-playbook`, `speckit-code-review`, `spec-review-best-practices`
   - **(c) Layer 1 Core (Recommended):** lean universal workflow skills
   - **(d) Layer 2 Stack-Matched (Optional):** only packs matching detected stack indicators, with exact copy-paste `npx skills add ...` commands
4. For uncommon stacks outside the curated catalog (e.g., Go, Rust, Laravel, Rails, GraphQL, Kubernetes), offer optional live discovery:
   ```bash
   npx skills find <tech>
   ```
5. **Never auto-install skills silently.** Record only currently installed packs as enabled in `project-context.md`.

### Step 3 — Local-vs-Git Boundary

Ask the developer where Spec-Kit and playbook artifacts should live:
- **In-repo (local-excluded via `.git/info/exclude`):** queue these exact lines to append (deduplicated):
  ```text
  .specify/
  specs/
  playbooks/
  memory/
  floorplan/
  graphify-out/
  .archify/
  ```
- **Sibling workspace (outside repo):** record the sibling path in `project-context.md` and leave `.git/info/exclude` untouched.

### Step 4 — Bring-Your-Own AI Roster (`T1–T4`)

Ask open-endedly what AI coding tool(s), agent(s), cloud model(s), or local LLM(s) the developer uses (never restrict to a fixed list). Map them to the 4 cognitive tiers in `project-context.md` Section 8:
- **`T1 Architect`** — framing, specs, plans, architecture decisions
- **`T2 Auditor`** — adversarial review, code review, security & drift checks
- **`T3 Builder`** — scoped implementation & test writing
- **`T4 Clerk`** — formatting, doc sync, commits, mechanical updates

Enforce the **Two-Brain Rule (`Author ≠ Auditor`)**. If the developer uses a single model family, configure a **fresh-session adversarial fallback** (new session, clean context, different role prompt) for `T2`.

### Step 5 — Constitution Starter (If Missing)

If `.specify/memory/constitution.md` does not exist, offer 3 starter presets built from `constitution.starter.md`:
1. **Strict Full-Stack Web** — strict typing, accessibility, browser QA, migration safety, comment hygiene
2. **API / Backend Service** — contract-first APIs, input validation, auth/authz boundaries, integration tests, rollback safety
3. **Fast Solo Prototype** — lean gates, minimal ceremony, strict secret/data hygiene, clear upgrade triggers

### Step 6 — Dry-Run File Action Preview & Write

Before modifying any file, print a compact preview table:
- `Create` / `Update` / `Skip` for `project-context.md`, `tracker.md`, `.specify/memory/constitution.md`, and `.git/info/exclude` (showing exact lines to append).
- Ask for a **single explicit confirmation**.

On confirmation, write the approved files using the canonical templates (`Playbook Schema: 2.0` stamped in both `project-context.md` and `tracker.md`). Skip any file the developer declines or that already exists unless approved for update.

### Step 7 — Team Setup Snippet Export (Optional / Team Mode)

When working in a team repo, output a copy-ready ~10-line **"Developer Setup"** Markdown block for `CONTRIBUTING.md` containing:
- Required GitHub Spec-Kit install + `specify init --here`
- Bundled skill install (`npx skills add ahmad-elshowair/spec-kit-playbook`)
- Required project skills (`npx skills add ...`, or `npx skills install` when `skills-lock.json` is committed)
- Reminder to run `init` / `doctor` and set their own `T1–T4` mapping in `project-context.md`.

## Mode: `new`

Create a new feature or bugfix playbook and register it in `tracker.md`. Emit the session banner first.

### Step 1 — Intake Branch (`Feature` vs. `Bugfix / Hotfix`)

Ask or infer the intake type from the user's input:

- **Feature:**
  - *Ticket / Brain-Dump ingestion:* accept a GitHub Issue, Linear ticket, or rough notes → extract `TICKET_ID`, kebab-case `slug`, title, use cases, edge cases, and non-goals → ask **only** for missing gaps.
  - *Guided intake:* if no brief is provided, ask concisely for goal, target personas & core use cases, constitution/governance delta, explicit non-goals/out-of-scope fences, and acceptance targets.
- **Bugfix / Hotfix:**
  - Populate `## 0. Feature Brief` with **Reproduction Steps**, **Expected vs. Actual**, **Blast Radius**, and **Regression Test Target** (replacing Personas & Use Cases).
  - Default to **Profile `S`** (escalate to `M` if auth, DB schema, or security is touched).
  - Pre-wire `investigate-first` / `diagnosing-bugs` + `surgical-patch` in Step 8.

### Step 2 — 3-Signal Auto-Size Recommender

Score these three yes/no signals and recommend a profile + optional plug-in gates:

1. **DB schema / migration?**
2. **Auth / payments / security boundary?**
3. **Greenfield or unfamiliar codebase area?**

| Signals "Yes" | Recommended Profile | Template | Optional Plug-In Gates |
| :---: | :---: | :--- | :--- |
| `0` | **`S`** (compact) | `feature-playbook-small.template.md` *(Steps `2→5→8→9`)* | None by default (`--full` overrides to full template) |
| `1` | **`M`** (standard) | `feature-playbook.template.md` | Enable `Graphify` if unfamiliar; `Floorplan` if UI-heavy |
| `2–3` | **`L`** (full) | `feature-playbook.template.md` | Recommend `Graphify`, `EGM`, `Archify`, and `Floorplan` as relevant |

Let the developer override the recommended profile or active plug-in gates.

### Step 3 — Dry-Run File Action Preview & Write

Before writing to disk, print a compact preview:
- `Create` / `Update` / `Skip` for `playbooks/<id>-<slug>.md` (showing chosen profile `S`/`M`/`L` and template) and `tracker.md` (new feature row + per-spec step tracker).
- Ask for a **single explicit confirmation**.

On confirmation:
1. Render `playbooks/<id>-<slug>.md` using the selected template (filling `TICKET_ID`, `SLUG`, `PROFILE`, `DATE`, `BRANCH_NAME`, and `PROJECT_NAME` from `project-context.md` when present) and pre-seed **`## 0. Feature Brief`**.
2. Append the feature row and per-spec step tracker to `tracker.md`.
3. Never overwrite an existing `playbooks/<id>-<slug>.md`; refuse and report if the target already exists.

## Mode: `next` / `status`

Navigate the active feature or playbook step without guessing. Emit the session banner first.

1. **Read state (read-only):**
   - `tracker.md` — identify the active feature row and its playbook path.
   - The active `playbooks/<id>-<slug>.md` — inspect the Artifact Map / step checklist to find the first pending step or phase.
   - `project-context.md` Section 8 — resolve the developer's `T1–T4` tool, model, reasoning depth, and fallback mapping (fall back to generic Cognitive Tier + Reasoning Depth labels if unset).
   - `memory/` plans (e.g., `memory/where-i-stopped.md`) if present — cross-check for paused context or active branch notes.
2. **Report concisely:**
   - **Active Feature:** `<TICKET_ID> — <slug>` (Profile `S`/`M`/`L`) and current branch
   - **Next Pending Step / Phase:** step ID, title, and prerequisite check (note any blocked dependency)
   - **Recommended Assignment:** Cognitive Tier (`T1–T4`), Tool / Model, Reasoning Depth (`Low / Medium / High / Max`), and **Fallback**
   - **Session Hygiene:** explicitly state **Fresh chat session required: Yes / No** (always **Yes** when switching Author → Auditor or entering a new phase)
3. **Print the exact ready-to-paste prompt** copied verbatim from that step/phase in the active playbook.
4. If no active feature exists in `tracker.md`, prompt the user to run **`new`** (or **`init`** if `project-context.md` is missing).

## Mode: `doctor`

Run a read-only setup, hygiene, and drift check across the current repository. Emit the session banner first, then report each check as `PASS`, `WARN`, or `FAIL` with an exact fix command. Never edit files silently.

1. **GitHub Spec-Kit Prerequisite (Check First):** verify `specify` CLI, `.specify/`, and `/speckit-*` commands. If missing, print:
   ```bash
   uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
   specify init --here
   ```
2. **Stack-Aware Skill Gap Table:** re-scan repo stack indicators and audit multi-client skill dirs (`.agents/skills/`, `~/.agents/skills/`, `~/.claude/skills/`, `~/.cursor/skills/`, `~/.codex/skills/`, `~/.gemini/skills/`, `~/.zcode/skills/`, `~/.config/opencode/skills/`). Print `✅ Installed` vs. `⬜ Missing (Recommended)` with exact `npx skills add ...` commands, plus optional `npx skills find <tech>` for uncommon stacks outside the curated catalog.
3. **Supply-Chain Safety & `skills-lock.json` Hygiene:**
   - Prefer official vendor repositories over forks or clones.
   - Flag suspicious installed skills: unexpected bundled binaries, obfuscated setup scripts, or untrusted `-kit` registry clones (per Snyk/JFrog *LeaderboardCoup* advisories).
   - Recommend hash-pinned `skills-lock.json` (`npx skills install`) for reproducible team installs.
4. **Context-Weight & Skill-Budget Guard:**
   - Warn if `project-context.md` or `.specify/memory/constitution.md` exceeds `> 200` lines.
   - Warn if any active playbook Step 8 phase lists `> 3` heavy domain skills.
5. **Non-Destructive Schema Upgrade Check:** compare `Playbook Schema` in `project-context.md` and `tracker.md` against this skill's version (`2.0`). If older or missing, list **only** newly added optional sections to merge manually — never overwrite user customizations.
6. **Boundary Hygiene:** verify `.git/info/exclude` (or sibling workspace setting) prevents accidental tracking of `.specify/`, `specs/`, `playbooks/`, `memory/`, `floorplan/`, `graphify-out/`, and `.archify/`. Run `git ls-files` against those paths and flag any tracked matches.
7. **Quality Gate Drift:** verify commands recorded in `project-context.md` still exist in `package.json`, `pyproject.toml`, `go.mod`, `Cargo.toml`, or `Makefile`.
8. **Tracker Link Integrity:** verify every playbook link in `tracker.md` resolves to an existing `playbooks/*.md` file.

## Mode: `handoff`

Write or refresh a compact local resume snapshot at `memory/where-i-stopped.md` so developers switching between AI tools (Antigravity, ZCode, Claude Code, Cursor, Codex, Gemini CLI, OpenCode, or any other agent) resume with zero re-explaining. Emit the session banner first.

1. **Verify local exclusion:** confirm `memory/` is listed in `.git/info/exclude` (never commit `memory/` to Git). If missing, warn and ask before appending `memory/`.
2. **Collect current state:**
   - Active Git branch, HEAD short SHA, and dirty/uncommitted status (`git status -sb && git log -n 3 --oneline`)
   - Active feature ID/slug and playbook path from `tracker.md`
   - Last completed step/task (with commit SHA or `uncommitted`) and the next pending step/task
   - Open decisions or blockers, if any
   - The exact ready-to-paste prompt (or command) to resume next
3. **Write/refresh `memory/where-i-stopped.md`** concisely (under ~30 lines), keeping a single-line timestamped history entry per session.
4. Confirm to the user that the handoff note is saved and stays local-only.

## Mode: `retro`

Aggregate **Cost & Rework Telemetry Logs** across `playbooks/*.md` (recommended after 3–5 completed features) to tune your `T1–T4` roster with evidence. Emit the session banner first.

1. **Scan read-only:** read the telemetry table in every `playbooks/*.md` file (skip files with empty/placeholder rows). If fewer than 3 features have logged data, note the small sample size before summarizing.
2. **Roll up by step and tier:** summarize total rework loops, recurring gate failures, escalations, and cost/token/time hotspots per step and Cognitive Tier (`T1–T4`).
3. **Output concrete suggestions** for `project-context.md` Section 8:
   - *Upgrade tier or reasoning depth* where rework loops repeat (`>= 2` retries on the same step).
   - *Downgrade tier or reasoning depth* where steps pass cleanly first-try at high cost.
   - *Adjust active skills/gates* if specific bug classes keep escaping to review or QA.
4. Never edit `project-context.md` automatically — present the proposed diff/changes for the developer to approve or apply.

---

## Bundled References & Sync Ownership

So `npx skills add ahmad-elshowair/spec-kit-playbook` works standalone in any repo, canonical templates are bundled inside `references/`:

- [feature-playbook.template.md](references/feature-playbook.template.md) — full playbook template (Profiles `M` / `L`)
- [feature-playbook-small.template.md](references/feature-playbook-small.template.md) — compact playbook template (Profile `S`)
- [constitution.starter.md](references/constitution.starter.md) — starter constitution for `init`
- [project-context.template.md](references/project-context.template.md) — project context template (Schema `2.0`)
- [tracker.template.md](references/tracker.template.md) — feature tracker template (Schema `2.0`)
- [pr-summary.template.md](references/pr-summary.template.md) — PR summary template
- [ai-roster.md](references/ai-roster.md) — cognitive tier architecture & roster quick-ref

The root repository files remain the **single source of truth**. Run `./scripts/sync-skill-refs.sh` before committing template changes; `./scripts/verify-repo.sh` enforces byte-for-byte parity.

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
