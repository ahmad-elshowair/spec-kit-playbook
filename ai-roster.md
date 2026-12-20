# AI Roster — Tool, Model & Effort Map

> **Single Control Panel:** Feature prompts reference **Roles** (`Architect`, `Auditor`, `Builder`, `Clerk`) and look up concrete **Best Model, Fallback Model (Unavailable / Quota Limit), and Effort Levels** here. [templates/feature-playbook.template.md](./templates/feature-playbook.template.md) mirrors these defaults inline so newly scaffolded features have them immediately at hand (with `project-context.md` Section 8 overrides taking precedence). Upgrading `GLM-5.4 → GLM-5.5` or `Gemini 4 → Gemini 5` is a **1-line edit** in this file.

---

## 1. The 4 Cognitive Tiers

Optimize **total delivery cost** (tokens + rework loops + review time), not raw token price.

| Tier | Role | Cognitive Job | Target Token Share |
| :--- | :--- | :--- | :--- |
| **T1** | **Architect** | High-leverage decisions where one flaw cascades into hundreds of lines of rework | ~10–15% |
| **T2** | **Auditor** | Adversarial critique, edge-case hunting, spec↔plan↔code parity (`Author ≠ Auditor`) | ~10–15% |
| **T3** | **Builder** | Bounded TDD implementation inside an already-locked plan + deterministic gates | ~60–65% |
| **T4** | **Clerk** | Mechanical transforms, checklists, task slicing, doc/tracker sync, large-context scans | ~10–15% |

---

## 2. Where Antigravity `Orchestrator` Fits Best

**`Orchestrator`** runs a two-phase loop inside one session: a strong Planner reads and decides, then hands exact edits/commands to a fast Execution Worker (`Flash`).

- **Use `Orchestrator`** when a step needs **both judgment and multi-file edits/commands**:
  - **Step 1** (verifying and applying an approved PATCH to an existing constitution)
  - **Step 7b (`Remediate`)** (applying approved Step 7 findings across `spec.md`, `plan.md`, `tasks.md`, and `checklists/`, with optional switch to direct `Claude Opus 5.5` for `CRITICAL` architecture/security redesigns)
  - **Step 8** (tight multi-file UI/refactor phases built inside Antigravity where Plan-then-Execute safety matters)
  - **Step 9** (running final release gates, fixing small review findings, syncing `tasks.md` and `tracker.md`)
- **Skip `Orchestrator`** when a step is pure reasoning or pure mechanical conversion:
  - Pure design/critique (`Steps 2, 3, 4b [Turn 1], 5, 7`) → use a direct flagship model (`High` / `XHigh`) to avoid handoff overhead (`Orchestrator` is optional for `Step 4b [Turn 2]` apply & gate). Step 7 (`Analyze`) stays read-only on `spec.md`/`plan.md`/`tasks.md`/`checklists/` and application code, and when findings `≥ 1`, persists its findings report to `specs/<id>-<slug>/analyze.md` and updates the Step 7b prompt in `playbooks/<id>-<slug>.md` with the skills mapped to each finding.
  - Pure structured conversion (`Steps 4, 6`) → use direct `Gemini Flash` (or `GLM-5.3`) for speed and minimal cost. Step 6 (`Tasks`) also populates the Step 8 Phase Index & Per-Phase Prompts in `playbooks/<id>-<slug>.md` using the Task Category-to-Skill Routing Table.

---

## 3. Master Roster (Steps `0 → 9`)

| Step | Tier | Best Tool & Model | Best Effort | Fallback (Unavailable / Limit) & Effort | Notes & Escalation |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **0. Pre-Spec Audit** | `T4 / Long-Context` | Antigravity — `Gemini 4 Neon / Hydrogen` | **`Medium`** *(or `Low` on `Gemini Flash` if Graphify indexed)* | Antigravity — `Gemini 4 Argon (Medium)` → `Gemini Flash (Medium)` | Bump to `High` on messy monorepos. |
| **1. Constitution** | `T1` (new)<br>`T4` (patch) | **New repo:** Antigravity — `Claude Opus 5.5`<br>**Verify & Patch:** Antigravity — `Orchestrator` | **New:** `High`<br>**Patch:** `Default` | **New:** Antigravity — `Gemini 4 Neon / Hydrogen (High)`<br>**Patch:** Antigravity — `Gemini 4 Argon (Medium)` → ZCode — `GLM-5.4 (Standard)` | Use `XHigh` only for strict greenfield compliance rules. |
| **2. Specify** | `T1` *(Author)* | Antigravity — `Claude Opus 5.5` | **`High`** | Antigravity — `Gemini 4 Neon / Hydrogen (High)` → ZCode — `GLM-5.4 (Thinking)` | Bump to `XHigh` for complex multi-role, payment, or security specs. If fallback uses Gemini, flip Step 3/4b to `Claude Opus 5.5` or `GLM-5.4`. |
| **3. Clarify** | `T2` *(Auditor)* | Antigravity — `Gemini 4 Neon / Hydrogen` | **`XHigh`** | Antigravity — `Gemini 4 Argon (XHigh)` → ZCode — `GLM-5.4 (Thinking)` *(or `Claude Opus 5.5 (XHigh)` if Step 2 used Gemini)* | Deliberate family switch (`Claude → Gemini`); add **EGM** on Profile L / greenfield. |
| **4. Checklist** | `T4` *(Clerk)* | Antigravity — `Gemini Flash` | **`Low`** | ZCode — `GLM-5.3 (Fast / Low)` → Antigravity — `Gemini 4 Argon (Low)` | Mechanical conversion of locked FR/SC — never needs `Orchestrator` or `High`. |
| **4b. Reconcile** | `T2` *(Auditor)* | Antigravity — `Gemini 4 Neon / Hydrogen` *(Turn 2 optional: `Orchestrator`)* | **`High`** *(Turn 2 `Orchestrator`: `Default`)* | Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` *(keep opposite Step 2 family)* | 2-turn audit of `checklists/` vs `spec.md` + `constitution.md` before Plan; skip on Profile S; bump to `XHigh` on Profile L. |
| **5. Plan** | `T1` *(Architect)* | Antigravity — `Claude Opus 5.5` *(or `Gemini 4 Neon / Hydrogen` for UI-heavy)* | **`XHigh`** | Antigravity — `Gemini 4 Neon / Hydrogen (XHigh)` → ZCode — `GLM-5.4 (Thinking)` | Bump to **`Max`** only on Profile L greenfield, auth, or DB migrations; `High` for simple Profile S. |
| **6. Tasks** | `T4` *(Clerk)* | Antigravity — `Gemini Flash` | **`Low`** | ZCode — `GLM-5.3 (Fast / Low)` → Antigravity — `Gemini 4 Argon (Low)` | Mechanical slicing of locked `plan.md`: generates category-tagged phases in `tasks.md` and auto-populates Step 8 per-phase prompts & category-matched skills in `playbooks/<id>-<slug>.md` (bump to `Medium` on 5+ multi-category phases). |
| **7. Analyze** | `T2` *(Auditor)* | Antigravity — `Gemini 4 Neon / Hydrogen` *(opposite Step 5 family)* | **`High`** | Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` *(or `Claude Opus 5.5 (High)` if Step 5 used Gemini)* | Read-only on `spec.md`/`plan.md`/`tasks.md`/`checklists/` and app code; verifies Step 8 phase/skill parity alongside `spec/plan/tasks/checklists`; when findings `≥ 1`, writes `CRITICAL/HIGH/MEDIUM/LOW` findings (exact location, project-specific recommendations, best skills) to `specs/<id>-<slug>/analyze.md` and populates Step 7b's prompt in `playbooks/<id>-<slug>.md` with each finding's skills (chat shows brief summary + paths only); bump to `XHigh` on Profile L. |
| **7b. Remediate** | `T1 / T3` *(Remediator)* | Antigravity — `Orchestrator` *(or direct `Claude Opus 5.5` for `CRITICAL` arch/security redesigns)* | **`Default`** *(`High` / `XHigh` for `CRITICAL` direct model; `Medium` for `MEDIUM`/`LOW` only)* | Antigravity — `Claude Opus 5.5 (High)` → Antigravity — `Gemini 4 Argon (High)` → ZCode — `GLM-5.4 (Thinking)` | Executes approved findings from `specs/<id>-<slug>/analyze.md` (`CRITICAL/HIGH/MEDIUM/LOW`) across spec/plan/tasks/checklists using the per-finding skills pre-populated by Step 7 (`≤ 3`/batch) and re-syncs Step 8 phase prompts if `tasks.md` changes. Skip on Profile S or when Step 7 reports `0` findings. |
| **8. Implement** *(split by phase)* | `T3` *(Builder)* + `T1` Rescue | **A. Core/API/DB/E2E:** ZCode — `GLM-5.4`<br>**B. Multi-file UI/Refactor:** Antigravity — `Orchestrator`<br>**C. Unit tests/lint:** ZCode — `GLM-5.3`<br>**D. 2-Strike Rescue:** Antigravity — `Claude Opus 5.5` | **A:** `Thinking` (complex) / `Standard` (CRUD)<br>**B:** `Default`<br>**C:** `Fast` / `Low`<br>**D:** **`XHigh` / `Max`** *(1 turn)* | **A:** Antigravity — `Orchestrator (Default)` → `Gemini 4 Argon (Medium / High)`<br>**B:** Antigravity — `Gemini 4 Argon (Medium / High)` → ZCode — `GLM-5.4 (Thinking)`<br>**C:** Antigravity — `Gemini Flash (Low)` → ZCode — `GLM-5.4 (Standard)`<br>**D:** Antigravity — `Gemini 4 Neon / Hydrogen (XHigh)` | Each category-aligned phase gets its own prompt, skills (`≤ 3` heavy), builder track (`8A`/`8B`/`8C`), and fresh chat session. Use ZCode `GLM-5.4` / `5.3` to protect Antigravity quota; use `Orchestrator` for tight multi-file UI/refactor phases. |
| **9. Converge** | `T2` Review + `T4` Docs | **A. Diff & Security Review:** Antigravity — `Claude Opus 5.5`<br>**B. Gates + Docs/Tracker:** Antigravity — `Orchestrator` | **A:** `High` *(`XHigh` for security/auth)*<br>**B:** `Default` | **A:** Antigravity — `Gemini 4 Neon / Hydrogen (High; XHigh for security/auth)` *(keep opposite Step 8 family)*<br>**B:** Antigravity — `Gemini Flash (Low)` → ZCode — `GLM-5.3 (Fast / Low)` | Enforces **Author (`ZCode GLM`) ≠ Reviewer (`Antigravity Opus`)**. |

---

## 4. Operating Rules

1. **The Two-Brain Rule (`Author ≠ Auditor`):** Never use the same model family to critique a spec, plan, or diff that wrote it (`Claude → Gemini`, `ZCode GLM → Antigravity Opus`). Cross-family review eliminates shared blind spots for zero extra cost.
2. **Reserve `XHigh` / `Max` for 3 Leverage Moments:** Spend top-end reasoning only on **Step 3 (`Clarify`)**, **Step 5 (`Plan`)**, and **Step 8D (`2-Strike Rescue`) / Step 9A (`Security/Auth Review`)** *(plus `CRITICAL` architecture/security redesigns in Step 7b)*. Never burn `XHigh`/`Max` on checklists, task lists, or tracker updates.
3. **2-Strike Escalation Rule:** If a Step 8 builder fails the same bug or test twice, **stop looping** — hand the exact error + git diff to `Claude Opus 5.5 (XHigh/Max)` for **1 diagnostic turn**, apply the fix, and drop back to your T3 builder.
4. **Fallback & Quota Continuity Rule:** When a Best Model is unavailable or hits a quota/rate limit, drop to the row's **Fallback** at its listed effort. If the fallback changes the Author's model family in Steps `2`, `5`, or `8`, flip the paired Auditor/Reviewer in Steps `3`/`4b`, `7`, or `9A` so `Author ≠ Auditor` always holds.
5. **1-Line Upgrade Rule:** Prompts reference this file and `templates/feature-playbook.template.md` mirrors it; overrides go in `project-context.md` Section 8.

---

## 5. Effort Level Scale

| Effort Label | Where Used | Intended Scope |
| :--- | :--- | :--- |
| **`Low` / `Fast`** | Antigravity `Gemini Flash`, CLI relays, ZCode `GLM-5.3` | Mechanical conversions (`Steps 4, 6`), unit test/lint batches (`Step 8C`), tracker/doc sync |
| **`Medium`** | Antigravity (`Argon` / `Neon` / `Hydrogen`) | Pre-spec repo audit (`Step 0`), `MEDIUM`/`LOW` remediation (`Step 7b`), standard multi-file edits |
| **`Default`** | Antigravity `Orchestrator` | Planner + Execution Worker auto-balancing (`Steps 1 Patch, 4b Turn 2, 7b, 8B, 9B`) |
| **`High`** | Antigravity (`Opus` / `Neon` / `Hydrogen` / `Argon`), CLI relays | Spec authoring (`Step 2`), audits (`Steps 4b, 7`), `CRITICAL`/`HIGH` remediation (`Step 7b`), diff review (`Step 9A`) |
| **`XHigh`** | Antigravity flagship models, CLI relays | Adversarial clarification (`Step 3`), architecture planning (`Step 5`), security/auth review (`Step 9A`), `2-Strike Rescue` (`Step 8D`) |
| **`Max`** | Antigravity `Claude Opus 5.5`, CLI relays | Profile L greenfield/auth/DB planning (`Step 5`) and `2-Strike Rescue` (`Step 8D`) only |
| **ZCode `Fast / Standard / Thinking`** | ZCode app / `~/.zcode/cli/config.json` | `Fast` for lint/tests (`8C`), `Standard` for CRUD (`8A`), `Thinking` for complex API/DB/E2E (`8A`) and fallbacks |
