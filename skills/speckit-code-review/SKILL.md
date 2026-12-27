---
name: speckit-code-review
description: Post-implementation code review for Spec-Kit spec work. Run after speckit-implement or speckit-converge completes (or on any feature branch) to review the implemented code for clean-code and best-practice violations — DRY, KISS, YAGNI, SOLID, layering, framework idioms, and project conventions. Use when the user asks to review, audit, or critique the code produced for a spec, the branch diff, or "review what we built".
metadata:
  author: Ahmad Elshowair
  version: "1.0.0"
  license: MIT
  repository: https://github.com/ahmad-elshowair/spec-kit-playbook
---

# Post-implementation code review

> **Author:** Ahmad Elshowair · Part of [spec-kit-playbook](https://github.com/ahmad-elshowair/spec-kit-playbook)

Review the CODE a spec produced — not the spec itself (that is `speckit-converge`'s job) and not visual quality (that is the live browser gate). The deliverable is a severity-ranked findings report; nothing gets fixed until the user picks.

## Scope before judgment

1. Establish the diff: `git merge-base main HEAD` → `git diff --stat <base>..HEAD`. If the user names a spec, its branch is the scope. State the file list and diffstat before any finding — a review of the wrong scope is worse than no review.
2. Check scope creep: files touched outside the spec's planned file list (the spec's `plan.md` / `tasks.md` name them) get ONE P1 finding, not per-file noise.

## Enroll the lenses

Load the applicable lenses (when installed) BEFORE reading the diff, and state which ones are enrolled:

- `best-practices` — language/framework idioms, hooks/lifecycle rules, component and module boundaries
- `codebase-design` — layering, coupling/cohesion, SOLID, deep module interfaces
- `ponytail-review` *(optional)* — bloat, over-engineering, duplication (DRY), KISS/YAGNI

Depth lenses, only when the user asks or the diff touches that layer: `typescript-advanced-types` (type-level audit), `vercel-react-best-practices` (Next.js/React specifics), `security-audit` (auth/security boundaries).

## Project conventions (violations are findings)

Read `project-context.md` and `.specify/memory/constitution.md` before judging conventions, and flag violations of:

- **Article VII comment hygiene (universal):** Source comments express engineering intent, invariants, preconditions, and outcomes only — never cite ticket IDs, spec/FR numbers, Article numbers, or task numbers.
- **Declared folder layout & seams:** Enforce the project's documented locations for state stores, hooks/composables, pure utilities, components, routes, and shared types.
- **Dependency & architecture rules:** Enforce strict typing rules, approved libraries/UI kits, and any constitution bans on unapproved dependencies or ad-hoc event buses.

## Read the diff, not the repo

Review what changed. Pre-existing issues outside the diff are reported separately as "pre-existing, out of scope" — at most a one-line mention each, never mixed into the findings table.

Judge changed lines by the principle they violate, and name the principle: DRY, KISS, YAGNI, single responsibility, coupling, least surprise, fail-fast. A finding without a principle is taste; a principle without evidence is noise.

## Report format

One batched table, severity-ranked, then STOP:

| # | Sev | Location | Principle | Finding | Direction |
|---|-----|----------|-----------|---------|-----------|
| 1 | P0 | `src/path/File.ts:42` | fail-fast | what is broken and how it breaks | one-line fix direction |
| 2 | P1 | `src/other.ts:10` | DRY | what is duplicated | one-line direction |

- **P0** = defect (broken now or under a named edge case); **P1** = design/principle violation; **P2** = polish.
- Every finding carries `file:line` evidence, the principle, and a one-line suggested direction — not a patch.
- End with counts per severity and the explicit handoff: *"your pick — nothing changes until you choose."*

Never auto-fix. Never re-review after fixes unprompted; a fix pass is a new run of this skill.
