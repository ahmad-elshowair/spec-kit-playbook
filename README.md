# Spec-Kit Playbook Template

A reusable **Spec-Kit (`0 → 9`) engineering workflow template** built for solo portfolio apps and team repositories alike. It combines:

- **Size Profiles (`S / M / L`)** so small bugfixes stay fast and greenfield builds get deep gating.
- **A Master AI Roster** ([ai-roster.md](./ai-roster.md)) mapping Tool + Best Model + Fallback Model (Unavailable / Limit) + Effort Level + `Orchestrator` placement + the Two-Brain Rule (`Author ≠ Auditor`), Fallback & Quota Continuity, and 2-Strike Escalation.
- **A Two-Layer Skill Architecture** ([skills-catalog.md](./skills-catalog.md)) separating Universal Core Skills from App-Type Skill Packs, governed by the **3-Question Skill Admission Filter (`Policy WHAT` vs. `Playbook HOW`)** (soft cap `≤ 3` heavy domain skills per step/phase), **Step 7b Finding-to-Skill Routing**, and **Step 8 Task Category-to-Skill Routing**.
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

## Quickstart

1. **Create your playbook workspace:** Click **Use this template** on GitHub (or clone this repo as a sibling folder next to your target app repository).
2. **Configure project context & tracker:**
   ```bash
   cp project-context.template.md project-context.md
   cp tracker.template.md tracker.md
   ```
   Fill in `{{PLACEHOLDERS}}` in `project-context.md` (stack, paths, quality gates) and toggle on only the Layer 2 Skill Packs your app uses.
3. **Install the skills you need:** See [guides/skills-install.md](./guides/skills-install.md) for verified repo links and install commands (plus two bundled custom skills in [skills/](./skills/)). Only **GitHub Spec-Kit** is required — Layer 1 & Layer 2 skills are optional packs you can install or omit.
4. **Review your AI Roster:** Open [ai-roster.md](./ai-roster.md) once to verify your active Best Models, Fallbacks (when unavailable or quota-limited), and Effort Levels. Feature playbooks mirror these defaults inline per step while keeping `ai-roster.md` as the single upgrade panel; per-project overrides go in `project-context.md` Section 8.
5. **Generate a feature playbook:**
   ```bash
   ./scripts/init-feature.sh FEAT-001 user-profiles M
   ```
   This creates `playbooks/feat-001-user-profiles.md` pre-configured for the chosen Size Profile (`S`, `M`, or `L`) with per-step Best Model, Fallback Model, and Effort Level ready to run (pass `--out <dir>` if writing outside `./playbooks`).
6. **Run the workflow & converge:** Execute Steps `0 → 7b` in fresh chat sessions (keeping artifacts local until Step `7b` closes), cut your Step 8 branch from an up-to-date `main` for phased TDD implementation with atomic Conventional Commits, and finish in Step 9 with a cross-family diff review, fresh gates on the exact final commit SHA, a Conventional Commits PR title (`≤ 72` chars), and an evidence-separated PR summary.

---

## Size Profiles (`S / M / L`)

| Profile | Best For | Active Spec-Kit Steps | Plug-in Gates |
| :--- | :--- | :--- | :--- |
| **`S` — Small** | Bugfixes, small UI tweaks, copy/style fixes | `2 (Specify) → 5 (Plan) → 8 (Implement) → 9 (Converge)` *(skips `0, 1, 3, 4, 4b, 6, 7, 7b`)* | None (zero ceremony overhead) |
| **`M` — Medium** *(default)* | Standard full-stack features, new endpoints/screens | Full `0 → 9` incl. `4b` & `7b` *(skip `7b` when Step 7 reports `0` findings)* | **Floorplan** at Steps 8–9 (+ **Archify** if DB schema or auth changes) |
| **`L` — Large** | Greenfield products, auth/DB overhauls, unfamiliar repos | Full `0 → 9` incl. `4b` & `7b` *(skip `7b` when Step 7 reports `0` findings)* | **Graphify** (Step 0) + **EGM** (Pre-Step 5) + **Archify** (Step 5/9) + **Floorplan** (Step 8/9) |

---

## Key Safeguards & Quality Gates

- **Step 4b (`Spec-Checklist Reconcile`):** 2-turn human-in-the-loop pre-plan audit reconciling `checklists/` against `spec.md` and `constitution.md` before Step 5 (`/speckit-plan`).
- **Step 7b (`Analyze Remediation Gate`):** Consumes the persisted Step 7 findings report (`specs/<id>-<slug>/analyze.md`) and the Step 7b prompt's per-finding skill list auto-populated by Step 7 in `playbooks/<id>-<slug>.md` (written only when Step 7 finds `≥ 1` issue while keeping `spec.md`/`plan.md`/`tasks.md`/`checklists/` and app code read-only), executes approved findings (`CRITICAL`/`HIGH` mandatory; `MEDIUM`/`LOW` fixed or explicitly deferred) across `spec.md`, `plan.md`, `tasks.md`, and `checklists/` using each finding's domain-matched skills (`≤ 3`/batch), and outputs a **Findings Closure Matrix** before cutting the Step 8 branch (skipped on Profile `S` or when Step 7 reports `0` findings).
- **Step 8 (`Phased Category-Routed Implementation`):** Step 6 slices `tasks.md` into category-aligned phases and auto-populates per-phase prompts in `playbooks/<id>-<slug>.md` with category-matched best skills (`≤ 3` heavy/phase + `caveman-commit`) and builder tracks (`8A`/`8B`/`8C`), one fresh chat session per phase (synced by Step 7b; populated by Step 5 on Profile `S`).
- **3-Question Skill Admission Filter (`Policy WHAT` vs. `Playbook HOW`):** Admits a skill only if not already enforced by Constitution/CI, non-overlapping, and needed for procedural `HOW` in that exact phase (soft cap `≤ 3` heavy domain skills/step or phase; `4` if strictly orthogonal; `5+` signals splitting the phase).
- **Two-Brain Rule, Fallback Continuity & 2-Strike Escalation:** Keeps `Author ≠ Auditor` across paired steps even when dropping to a fallback model during outages or quota limits; escalates Step 8 builders to `T1 Rescue` (`Claude Opus 5.5` at `XHigh`/`Max`) for 1 diagnostic turn after 2 consecutive failures.
- **Article VII Hygiene & Step 9 PR Standards:** High-signal JSDoc/docstrings (intent, invariants, preconditions, outcomes — no zero-value `@param` boilerplate) and Step 9 PR output combining a Conventional Commits title (`≤ 72` chars) with an evidence-separated body (`SOURCE / LOCAL / CI / STAGING / ACCEPTANCE`).

---

## Local-vs-Git Workspace Boundary Rule

Keep engineering scaffolding cleanly separated from application source code:

- **Recommended (Sibling Layout):** Keep `.specify/`, `specs/`, and `playbooks/` in a parent workspace directory *outside* your target app repository so application PRs contain only production code, tests, docs, and the PR summary.
- **Alternative (Inside an App Repo):** Add `.specify/`, `specs/`, `playbooks/`, `floorplan/`, `graphify-out/`, and `.archify/` to `.git/info/exclude` (local-only, never committed).
- **Curated Visuals Only:** Only copy finished **Archify** diagrams into `docs/diagrams/` inside your app repo when intentionally sharing visuals in docs or portfolios.

---

## Repository Index

| File | Purpose |
| :--- | :--- |
| [ai-roster.md](./ai-roster.md) | 4-Tier Brain Architecture, `Orchestrator` guidance, Step `0–9` (incl. `4b` & `7b`) Best/Fallback models, Effort scale, `Author ≠ Auditor`, Fallback Continuity, and 2-Strike Escalation |
| [skills-catalog.md](./skills-catalog.md) | 3-Question Skill Admission Filter (`Policy WHAT` vs. `Playbook HOW`), Layer 1 Core Skills, Layer 2 App-Type Packs, Step 7b Finding-to-Skill Routing, and Step 8 Task Category-to-Skill Routing |
| [skills/](./skills/) | Bundled custom skills included with this template (`spec-review-best-practices`, `speckit-code-review`) |
| [guides/skills-install.md](./guides/skills-install.md) | Verified source repo links, install commands, Antigravity plugins, and `Cmd+F` directory for every referenced skill |
| [tools-playbook.md](./tools-playbook.md) | Trigger rules, commands, and git hygiene for Graphify, EGM, Floorplan, and Archify |
| [project-context.template.md](./project-context.template.md) | Single source of truth per project (stack, paths, quality gates, active skill packs, local `ai-roster.md` overrides) |
| [tracker.template.md](./tracker.template.md) | Master backlog tracker + per-spec `0–9` (incl. `4b` & `7b`) step progress tables |
| [templates/constitution.starter.md](./templates/constitution.starter.md) | Stack-agnostic Articles `I–VII` starter constitution (incl. Article VII JSDoc/docstring hygiene) with SemVer governance |
| [templates/feature-playbook.template.md](./templates/feature-playbook.template.md) | Parameterized `0–9` (incl. `4b` & `7b`) feature playbook with inline Best/Fallback models, Artifact Map, Step 8 category-routed per-phase prompts, Step 9 Conventional Commits PR title, and Telemetry Log |
| [templates/pr-summary.template.md](./templates/pr-summary.template.md) | Evidence-separated PR template (`SOURCE / LOCAL / CI / STAGING / ACCEPTANCE`) |
| [guides/git-and-pr-techniques.md](./guides/git-and-pr-techniques.md) | Trunk-based branching (`0–7b` local before Step 8 branch), rebase/squash-merge recovery, `.git/info/exclude`, solo vs. team PR flow |
| [guides/token-hygiene.md](./guides/token-hygiene.md) | Hard context resets, 3-Question Skill Admission Filter, deterministic gates, Effort discipline, fallback chains, 2-Strike escalation, telemetry |
| [scripts/init-feature.sh](./scripts/init-feature.sh) | Generator script (`--out <dir>` supported) to scaffold `playbooks/<id>-<slug>.md` for Profile `S`, `M`, or `L` |

---

## Publishing as a GitHub Template Repository

1. Push this repository to your personal GitHub account (`main` branch).
2. Open **Settings → General** on GitHub.
3. Check **Template repository** so every future project starts cleanly via **Use this template**.

---

## License

[MIT](./LICENSE)
