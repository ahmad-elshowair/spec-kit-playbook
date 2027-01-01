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

*To be authored in `T3.2`.*

## Mode: `new`

*To be authored in `T3.3`.*

## Mode: `next` / `status`

*To be authored in `T3.4`.*

## Mode: `doctor`

*To be authored in `T3.5`.*

## Mode: `handoff`

*To be authored in `T3.6`.*

## Mode: `retro`

*To be authored in `T3.7`.*

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
