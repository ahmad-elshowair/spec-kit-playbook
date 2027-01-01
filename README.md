# Spec-Kit Playbook

A reusable, **tool- and model-agnostic Spec-Kit (`0 → 9`) engineering workflow** built for solo portfolio apps and team repositories alike. It sits on top of **GitHub Spec-Kit** and works with **any AI coding tool, agent, IDE, CLI, cloud model, or local LLM** — Claude Code, Cursor, Antigravity, ZCode, OpenAI Codex, GitHub Copilot, Gemini CLI, Windsurf, Cline, OpenCode, Ollama, LM Studio, or your own stack.

It combines:

- **An Interactive Orchestrator Skill (`speckit-playbook`)** with 7 lean modes (`init`, `new`, `next`/`status`, `handoff`, `doctor`, `retro`, `help`/`setup`) to onboard repos, scaffold playbooks, navigate steps, and hand off across tools.
- **Size Profiles (`S / M / L`)** so small bugfixes use a compact `2 → 5 → 8 → 9` playbook while greenfield builds get deep gating.
- **Tool-Agnostic Cognitive Tiers (`T1–T4`)** ([ai-roster.md](./ai-roster.md)) mapping `T1 Architect`, `T2 Auditor`, `T3 Builder`, and `T4 Clerk` + Reasoning Depth (`Low / Medium / High / Max`) with optional presets, the **Two-Brain Rule (`Author ≠ Auditor`)**, fresh-session adversarial fallback for single-model setups, Fallback Continuity, and 2-Strike Escalation.
- **A Two-Layer Skill Architecture** ([skills-catalog.md](./skills-catalog.md)) separating lean Layer 1 Core Skills from optional stack-matched Layer 2 Packs (official vendor + community), governed by the **3-Question Skill Admission Filter (`Policy WHAT` vs. `Playbook HOW`)**.
- **Four Conditional Tool Plug-ins** ([tools-playbook.md](./tools-playbook.md)) — **Graphify**, **EGM**, **Floorplan**, and **Archify** — wired in only when a ticket profile warrants them.

---

## Unified Architecture (Core Spine + 4 Plug-in Gates)

```mermaid
flowchart LR
    S0["Step 0: Context & Audit"] --> S1["Steps 1-4: Constitution, Specify, Clarify, Checklist"]
    S1 --> S4b["Step 4b: Spec-Checklist Reconcile"]
    S4b --> S5["Steps 5-7: Plan, Tasks, Analyze"]
    S5 --> S7b["Step 7b: Analyze Remediation Gate"]
    S7b --> S8["Step 8: Phased Implement"]
    S8 --> S9["Step 9: Converge & PR"]

    G["Plug-in: Graphify (Large or unfamiliar repo)"] -.-> S0
    E["Plug-in: EGM (High-risk or greenfield spec)"] -.-> S1
    E -.-> S5
    A["Plug-in: Archify (ERD, sequence, or PR visuals)"] -.-> S5
    A -.-> S9
    F["Plug-in: Floorplan (Full-stack wiring and Health)"] -.-> S8
    F -.-> S9
```

---

## Quickstart — Prerequisites & Install Order

Follow this order so GitHub Spec-Kit, skills, and playbooks work cleanly together on any AI tool:

1. **Install GitHub Spec-Kit *(Required Prerequisite)*:**
   Install `specify-cli` and initialize your target repository (provides `.specify/` and `/speckit-*` commands):
   ```bash
   uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
   specify init --here
   ```
2. **Install Recommended Skills *(Layer 1 Core + Stack-Matched Layer 2)*:**
   See [guides/skills-install.md](./guides/skills-install.md) for the exact install order, verified repo links, and multi-client skill directories (`~/.agents/skills/`, `.agents/skills/`, `~/.claude/skills/`, `~/.cursor/skills/`, `~/.codex/skills/`, `~/.gemini/skills/`, `~/.zcode/skills/`, `~/.config/opencode/skills/`).
   - **Stack-Aware Discovery:** `speckit-playbook init` and `doctor` automatically scan your repo, flag missing stack-matched skills, and offer safe `npx skills find <tech>` discovery for uncommon stacks — never auto-installing silently.
   - **Supply-Chain Safety:** Prefer official vendor repos, audit unfamiliar packs before installing, watch for untrusted `-kit` registry clones, and hash-pin team installs via `skills-lock.json` (`npx skills install`).
3. **Install `speckit-playbook` Skill *OR* Use as GitHub Template:**
   - **Option A — Install the bundled skills directly into any repo *(recommended)*:**
     ```bash
     npx skills add ahmad-elshowair/spec-kit-playbook
     ```
     Installs `speckit-playbook` (with bundled canonical templates in `references/`), `speckit-code-review`, and `spec-review-best-practices`.
   - **Option B — Use as GitHub Template Repository:**
     Click **Use this template** on GitHub (or clone as a sibling folder next to your app repo), then copy `project-context.template.md → project-context.md` and `tracker.template.md → tracker.md`.
4. **Run `init` & `new` *(plus day-to-day modes)*:**
   Invoke the skill in your AI tool:
   - `speckit-playbook init` — checks Spec-Kit, scans repo/monorepo gates, audits skills, configures your BYO `T1–T4` roster, previews file actions, and generates `project-context.md`, `tracker.md`, and `constitution.md` (`Playbook Schema: 2.0`).
   - `speckit-playbook new` — **Feature** or **Bugfix / Hotfix** intake, 3-signal size recommendation (`S`/`M`/`L`), dry-run preview, and scaffolded playbook (or run `./scripts/init-feature.sh FEAT-001 user-profiles M` manually; add `--full` to expand Profile `S`).
   - `speckit-playbook next` / `status` — shows the active feature, next step, tier/model slot, and ready-to-paste prompt.
   - `speckit-playbook handoff` — refreshes local `memory/where-i-stopped.md` for seamless cross-tool switching.
   - `speckit-playbook doctor` — checks Spec-Kit, skill gaps, supply-chain/`skills-lock.json` hygiene, context-weight/skill budget, Schema `2.0` upgrades, exclude hygiene, gate drift, and tracker links.
   - `speckit-playbook retro` — rolls up telemetry logs across `playbooks/*.md` to tune your `T1–T4` roster.
   - `speckit-playbook help` / `setup` — concise walkthrough of prerequisites and end-to-end flow.

---

## Size Profiles (`S / M / L`)

| Profile | Best For | Active Spec-Kit Steps | Template | Plug-in Gates |
| :--- | :--- | :--- | :--- | :--- |
| **`S` — Small** | Bugfixes, small UI tweaks, copy/style fixes | `2 (Specify) → 5 (Plan) → 8 (Implement) → 9 (Converge)` *(skips `0, 1, 3, 4, 4b, 6, 7, 7b`)* | `feature-playbook-small.template.md` *(compact; `--full` overrides)* | None (zero ceremony overhead) |
| **`M` — Medium** *(default)* | Standard full-stack features, new endpoints/screens | Full `0 → 9` incl. `4b` & `7b` *(skip `7b` when Step 7 reports `0` findings)* | `feature-playbook.template.md` | **Floorplan** at Steps 8–9 (+ **Archify** if DB schema or auth changes) |
| **`L` — Large** | Greenfield products, auth/DB overhauls, unfamiliar repos | Full `0 → 9` incl. `4b` & `7b` *(skip `7b` when Step 7 reports `0` findings)* | `feature-playbook.template.md` | **Graphify** (Step 0) + **EGM** (Pre-Step 5) + **Archify** (Step 5/9) + **Floorplan** (Step 8/9) |

---

## Key Safeguards & Quality Gates

- **Tool-Agnostic Two-Brain Rule (`Author ≠ Auditor`):** Keeps Author and Auditor/Reviewer in different model families across paired steps (or uses a **fresh chat session with an adversarial prompt** on single-model / local-LLM stacks).
- **Step 4b (`Spec-Checklist Reconcile`):** 2-turn human-in-the-loop pre-plan audit reconciling `checklists/` against `spec.md` and `constitution.md` before Step 5 (`/speckit-plan`).
- **Step 7b (`Analyze Remediation Gate`):** Consumes `specs/<id>-<slug>/analyze.md` and executes approved findings (`CRITICAL`/`HIGH` mandatory; `MEDIUM`/`LOW` fixed or deferred) using domain-matched skills (`≤ 3`/batch), outputting a **Findings Closure Matrix** before cutting the Step 8 branch (skipped on `S` or when Step 7 reports `0` findings).
- **Step 8 (`Phased Category-Routed Implementation`):** Slices `tasks.md` into category-aligned phases with matched skills (`≤ 3` heavy/phase + `caveman-commit`), one fresh chat session per phase, and **2-Strike Escalation** to `T1 Rescue (Max)` after 2 consecutive failures.
- **3-Question Skill Admission Filter (`Policy WHAT` vs. `Playbook HOW`):** Admits a skill only if not already enforced by Constitution/CI, non-overlapping, and needed for procedural `HOW` in that exact phase.
- **Article VII Hygiene & Step 9 PR Standards:** High-signal docstrings/JSDoc (no boilerplate) and Step 9 PR output combining a Conventional Commits title (`≤ 72` chars) with an evidence-separated body (`SOURCE / LOCAL / CI / STAGING / ACCEPTANCE`).

---

## Local-vs-Git Workspace Boundary Rule

Keep engineering scaffolding cleanly separated from application source code:

- **Recommended (Sibling Layout):** Keep `.specify/`, `specs/`, `playbooks/`, and `memory/` in a parent workspace directory *outside* your target app repository so application PRs contain only production code, tests, docs, and the PR summary.
- **Alternative (Inside an App Repo):** Add `.specify/`, `specs/`, `playbooks/`, `memory/`, `floorplan/`, `graphify-out/`, and `.archify/` to `.git/info/exclude` (local-only, never committed).
- **Local `memory/` Convention:** `speckit-playbook handoff` writes `memory/where-i-stopped.md` locally (never committed to Git) so switching between AI tools requires zero re-explaining.
- **Curated Visuals Only:** Only copy finished **Archify** diagrams into `docs/diagrams/` when intentionally sharing visuals in docs or portfolios.

---

## Repository Index

| File / Directory | Purpose |
| :--- | :--- |
| [ai-roster.md](./ai-roster.md) | Tool-agnostic `T1–T4` Cognitive Tiers, Reasoning Depth scale, BYO-stack template, and 8 example presets (Antigravity + ZCode, Claude Code, Cursor, Codex + Claude, Copilot, Gemini CLI + Claude, Windsurf/Cline/OpenCode, Local LLMs) |
| [skills-catalog.md](./skills-catalog.md) | 3-Question Skill Admission Filter, Layer 1 Core Skills, expanded optional Layer 2 Packs (official vendor + community), and Step `7b`/`8`/`9` routing |
| [skills/speckit-playbook/](./skills/speckit-playbook/SKILL.md) | Interactive 7-mode orchestrator skill (`init`, `new`, `next`/`status`, `handoff`, `doctor`, `retro`, `help`/`setup`) with bundled `references/` |
| [skills/](./skills/) | All bundled custom skills: `speckit-playbook`, `speckit-code-review`, and `spec-review-best-practices` |
| [guides/skills-install.md](./guides/skills-install.md) | 4-step Installation Order, Supply-Chain Safety & `skills-lock.json` guide, multi-client paths, repo links, and `Cmd+F` lookup table |
| [tools-playbook.md](./tools-playbook.md) | Trigger rules, commands, and git hygiene for Graphify, EGM, Floorplan, and Archify |
| [project-context.template.md](./project-context.template.md) | `Playbook Schema: 2.0` single source of truth (stack, monorepo gates, active skill packs, BYO `T1–T4` mapping) |
| [tracker.template.md](./tracker.template.md) | `Playbook Schema: 2.0` master backlog tracker + per-spec `0–9` step progress tables |
| [templates/constitution.starter.md](./templates/constitution.starter.md) | Stack-agnostic Articles `I–VII` starter constitution with SemVer governance |
| [templates/feature-playbook.template.md](./templates/feature-playbook.template.md) | Full `M / L` `0–9` (incl. `4b` & `7b`) tool-agnostic feature playbook with `## 0. Feature Brief` and Telemetry Log |
| [templates/feature-playbook-small.template.md](./templates/feature-playbook-small.template.md) | Compact Profile `S` (`2 → 5 → 8 → 9`) playbook template supporting Feature and Bugfix/Hotfix intakes |
| [templates/pr-summary.template.md](./templates/pr-summary.template.md) | Evidence-separated PR template (`SOURCE / LOCAL / CI / STAGING / ACCEPTANCE`) |
| [guides/git-and-pr-techniques.md](./guides/git-and-pr-techniques.md) | Trunk-based branching (`0–7b` local before Step 8 branch), rebase/squash-merge recovery, `.git/info/exclude`, solo vs. team PR flow |
| [guides/token-hygiene.md](./guides/token-hygiene.md) | Hard context resets, 3-Question Skill Admission Filter, deterministic gates, Effort discipline, fallback chains, 2-Strike escalation, telemetry |
| [scripts/init-feature.sh](./scripts/init-feature.sh) | Generator script (`--full`, `--out <dir>`, `PROJECT_NAME` auto-read) routing `S` to compact and `M`/`L` to full templates |
| [scripts/sync-skill-refs.sh](./scripts/sync-skill-refs.sh) | 1-command sync from canonical root templates into `skills/speckit-playbook/references/` |
| [scripts/verify-repo.sh](./scripts/verify-repo.sh) | Zero-dependency verifier (bash syntax, `/tmp` smoke tests, ref parity, YAML frontmatter, relative Markdown links) |
| `examples/` | Realistic worked examples (`project-context.example.md` and `feat-001-csv-export.example.md`) *(added in `T5.4`)* |
| `memory/` *(local-only)* | Excluded via `.git/info/exclude` — stores `where-i-stopped.md` handoff snapshots, never committed |

---

## Publishing as a GitHub Template Repository

1. Push this repository to your personal GitHub account (`main` branch).
2. Open **Settings → General** on GitHub.
3. Check **Template repository** so every future project starts cleanly via **Use this template**.

---

## Author & License

**Author:** Ahmad Elshowair · **License:** [MIT](./LICENSE)
