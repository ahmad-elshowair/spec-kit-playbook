# AI Roster — Tool-Agnostic Cognitive Tiers & Example Presets

> **Single Control Panel:** Base playbooks and prompts are **tool- and model-agnostic**. They reference **Cognitive Tiers (`T1–T4`)** and **Reasoning Depth (`Low / Medium / High / Max`)** rather than locking you to any specific IDE, agent, or vendor. Map your own stack in [project-context.md](./project-context.template.md) Section 8 (which takes precedence over presets here). Swapping models later is a **1-line edit**.

---

## 1. The 4 Cognitive Tiers (`T1–T4`)

Optimize **total delivery cost** (tokens + rework loops + review time), not raw token price.

| Tier | Role | Cognitive Job | Typical Steps | Default Depth | Target Token Share |
| :---: | :--- | :--- | :--- | :--- | :---: |
| **`T1`** | **Architect / Author** | High-leverage decisions where one flaw cascades into hundreds of lines of rework | `1` (new), `2`, `5`, `8D` Rescue | `High / Max` | ~10–15% |
| **`T2`** | **Auditor / Reviewer** | Adversarial critique, edge-case hunting, spec↔plan↔code parity (`Author ≠ Auditor`) | `3`, `4b`, `7`, `9A` | `High / Max` | ~10–15% |
| **`T3`** | **Builder** | Bounded TDD implementation inside an already-locked plan + deterministic gates | `7b`, `8A` (API/DB/E2E), `8B` (UI/Refactor), `8C` (Tests/Lint) | `Low / Medium / High` | ~60–65% |
| **`T4`** | **Clerk / Scout** | Mechanical transforms, checklists, task slicing, doc/tracker sync, large-context scans | `0`, `1` (patch), `4`, `6`, `9B` | `Low / Medium` | ~10–15% |

---

## 2. Tool- & Model-Agnostic Master Matrix (Steps `0 → 9`)

| Step | Cognitive Tier & Role | Default Reasoning Depth | Tool / Model Slot *(from §8)* | Fallback Rule *(unavailable / quota limit)* | Notes & Escalation |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **0. Pre-Spec Audit** | `T4` Long-Context Scout | `Medium` *(or `Low` if Graphify indexed)* | `T4 Primary` | `T4 Secondary` → `T3 Fast` | Bump to `High` on messy monorepos. |
| **1. Constitution** | `T1` (new) · `T4` (patch) | **New:** `High` · **Patch:** `Medium` | **New:** `T1 Primary` · **Patch:** `T4 Primary` | **New:** `T1 Secondary` · **Patch:** `T3 Standard` | Use `Max` only for strict greenfield compliance rules. |
| **2. Specify** | `T1` *(Author)* | `High` *(`Max` for multi-role/payment/sec)* | `T1 Primary` | `T1 Secondary` *(flip `3`/`4b` if family changes)* | Keep `Author ≠ Auditor` with Steps `3` & `4b`. |
| **3. Clarify** | `T2` *(Auditor)* | `High / Max` | `T2 Primary` | `T2 Secondary` *(keep ≠ Step 2 family)* | Add **EGM** on Profile `L` / greenfield. |
| **4. Checklist** | `T4` *(Clerk)* | `Low` | `T4 Fast` | `T4 Secondary` → `T3 Fast` | Mechanical conversion of locked FR/SC — never needs `High`/`Max`. |
| **4b. Reconcile** | `T2` *(Auditor)* | `High` *(`Max` on Profile `L`)* | `T2 Primary` | `T2 Secondary` *(keep ≠ Step 2 family)* | 2-turn audit of `checklists/` vs `spec.md` + `constitution.md` before Plan; skip on Profile `S`. |
| **5. Plan** | `T1` *(Architect)* | `High / Max` *(`Medium` for Profile `S`)* | `T1 Primary` | `T1 Secondary` *(flip `7` if family changes)* | Bump to `Max` only on Profile `L` greenfield, auth, or DB migrations. |
| **6. Tasks** | `T4` *(Clerk)* | `Low` *(`Medium` on 5+ phases)* | `T4 Fast` | `T4 Secondary` → `T3 Fast` | Mechanical slicing of locked `plan.md`; populates Step 8 phase prompts & matched skills. |
| **7. Analyze** | `T2` *(Auditor)* | `High` *(`Max` on `L` / multi-service)* | `T2 Primary` | `T2 Secondary` *(keep ≠ Step 5 family)* | Read-only audit; writes `analyze.md` & updates Step 7b prompt when findings `≥ 1`. |
| **7b. Remediate** | `T1 / T3` *(Remediator)* | `Medium / High` *(`Max` for `CRITICAL`)* | `T3 Primary` *(or `T1 Primary` for `CRITICAL`)* | `T1 Secondary` → `T3 Secondary` | Applies approved findings using pre-populated skills (`≤ 3`/batch); skip on `S` or `0` findings. |
| **8. Implement** *(phased)* | `T3` *(Builder)* + `T1` Rescue | **A (API/DB/E2E):** `Medium / High`<br>**B (UI/Refactor):** `Medium`<br>**C (Tests/Lint):** `Low`<br>**D (Rescue):** `Max` | **A:** `T3A Builder`<br>**B:** `T3B Builder`<br>**C:** `T3C Fast`<br>**D:** `T1 Rescue` | **A:** `T3B` → `T3 Secondary`<br>**B:** `T3A` → `T3 Secondary`<br>**C:** `T4 Fast` → `T3A`<br>**D:** `T2 Primary (Max)` | Each category-aligned phase gets its own prompt, skills (`≤ 3` heavy), and **fresh chat session**. |
| **9. Converge** | `T2` Review + `T4` Docs | **A (Review):** `High` *(`Max` auth/sec)*<br>**B (Gates/Docs):** `Low / Medium` | **A:** `T2 Reviewer`<br>**B:** `T4 Docs` | **A:** `T2 Secondary` *(keep ≠ Step 8 family)*<br>**B:** `T4 Fast` → `T3C Fast` | Enforces `Author (Step 8) ≠ Reviewer (Step 9A)`. |

---

## 3. Operating Rules

1. **The Two-Brain Rule (`Author ≠ Auditor`):** Never use the same model family in the same context to critique a spec, plan, or diff it just wrote. Pair different families wherever possible (e.g., `Claude ↔ Gemini`, `Codex/GPT ↔ Claude`, `GLM ↔ Claude/Gemini`).
   - **Single-Model / Local-LLM Fallback:** If you only have access to one model family, run `T2` in a **brand-new chat session** with an explicit adversarial prompt (*"Assume this artifact has hidden bugs and unmet constraints; prove me wrong with `file:line` evidence"*) so prior reasoning cannot bias the audit.
2. **Reserve `Max` / Top Reasoning for Leverage Moments:** Spend top-end reasoning only on **Step 3 (`Clarify`)**, **Step 5 (`Plan`)**, **Step 8D (`2-Strike Rescue`)**, **Step 9A (`Security/Auth Review`)**, and `CRITICAL` Step 7b redesigns. Never burn it on checklists, task slicing, or tracker updates.
3. **2-Strike Escalation Rule:** If a Step 8 builder fails the same bug or test twice, **stop looping** — hand the exact error + `git diff` to `T1 Rescue (Max)` for **1 diagnostic turn**, apply the fix, and drop back to your `T3` builder.
4. **Fallback & Quota Continuity Rule:** When a Primary model is unavailable or rate-limited, drop to the Fallback slot at its listed depth. If the fallback changes the Author's model family in Steps `2`, `5`, or `8`, flip the paired Auditor/Reviewer in Steps `3`/`4b`, `7`, or `9A` so `Author ≠ Auditor` always holds.
5. **1-Line Upgrade Rule:** Prompts reference tiers (`T1–T4`), never hardcoded versions; override locally in `project-context.md` Section 8.

---

## 4. Reasoning Depth Scale

| Generic Depth | Intended Scope | Common Tool-Specific Equivalents |
| :--- | :--- | :--- |
| **`Low`** | Mechanical conversions (`Steps 4, 6`), unit tests/lint (`8C`), doc/tracker sync (`9B`) | `Fast`, `Low`, `Minimal`, `Flash` |
| **`Medium`** | Pre-spec repo audit (`Step 0`), CRUD implementation (`8A`), UI/refactor (`8B`), `MEDIUM`/`LOW` fixes (`7b`) | `Standard`, `Medium`, `Default` (planner/executor auto-balance) |
| **`High`** | Spec authoring (`Step 2`), audits (`Steps 4b, 7`), `CRITICAL`/`HIGH` remediation (`7b`), diff review (`9A`) | `High`, `Thinking`, `Reasoning` |
| **`Max`** | Complex multi-role/security specs (`2`), adversarial clarify (`3`), Profile `L` planning (`5`), `2-Strike Rescue` (`8D`) | `XHigh`, `Max`, `Deep Think` |

---

## 5. Bring-Your-Own-Stack Mapping (`project-context.md` §8)

Copy and fill this table inside your project's `project-context.md` Section 8:

```markdown
| Tier | Primary Tool / Agent & Model | Default Depth | Fallback *(unavailable / quota limit)* |
| :---: | :--- | :--- | :--- |
| `T1` | `<your-tool> — <flagship-reasoning-model>` | `High / Max` | `<backup-family-model>` |
| `T2` | `<your-tool> — <different-family-auditor>` | `High / Max` | `<fresh-session-adversarial-fallback>` |
| `T3` | `<your-tool> — <fast-coding-model>` | `Low / Medium / High` | `<T1-or-secondary-coder>` |
| `T4` | `<your-tool> — <cheap-fast-model>` | `Low / Medium` | `<T3-fast-mode>` |
```

---

## 6. Example Presets *(Optional Reference Configurations)*

Pick the preset closest to your setup — or mix and match any tools, agents, cloud models, or local LLMs.

| Preset | `T1` Architect / Author | `T2` Auditor / Reviewer | `T3` Builder | `T4` Clerk / Scout | How Two-Brain Rule (`Author ≠ Auditor`) Applies |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Antigravity + ZCode** *(Ahmad's Reference)* | Antigravity — `Claude Opus 5.5` (`High / Max`) | Antigravity — `Gemini 4 Neon / Hydrogen` (`High / XHigh`) | `A/C`: ZCode `GLM-5.4` / `5.3` · `B`: Antigravity `Orchestrator` | Antigravity — `Gemini Flash` (`Low`) / `Neon` (`Medium` Step 0) | Cross-family: `Claude → Gemini`, `ZCode GLM → Antigravity Opus` |
| **Claude Code** *(Single-Family)* | Claude Code — `Opus` (`High / Max`) | Claude Code — `Opus` *(fresh session, adversarial prompt)* | Claude Code — `Sonnet` (`Default`) | Claude Code — `Haiku` (`Low`) | **Fresh-session adversarial fallback** (same family, zero shared context) |
| **Cursor** *(Multi-Model IDE)* | Cursor — `Claude Opus` / `GPT` flagship (`High`) | Cursor — opposite family (`Gemini Pro` / `GPT` / `Claude`) | Cursor — `Sonnet` / `Composer` (Agent mode) | Cursor — fast/small model (`Low`) | Native cross-family switch via Cursor model picker |
| **OpenAI Codex + Claude** | Codex — flagship reasoning model (`High / Max`) | Claude (`Claude Code` or IDE) — `Opus` (`High`) | Codex — coding model (`Medium / High`) | Small/fast tier (`Low`) | Cross-family: `OpenAI ↔ Anthropic` |
| **GitHub Copilot** | Copilot — `Claude Opus` / `o`-series reasoning (`High`) | Copilot — opposite model family (`Gemini` / `GPT` / `Claude`) | Copilot — `Sonnet` / `GPT` coding (`Medium`) | Copilot — lightweight/fast model (`Low`) | Cross-family via Copilot Chat model selector |
| **Gemini CLI + Claude** | Gemini CLI — `Gemini Pro` (`High`) | Claude — `Opus / Sonnet` (`High`) | Gemini CLI — `Gemini Pro / Flash` (`Medium`) | Gemini CLI — `Gemini Flash` (`Low`) | Cross-family: `Google ↔ Anthropic` |
| **Windsurf / Cline / OpenCode** | Primary reasoning provider via API / BYO-key (`High`) | Secondary provider via BYO-key (`High`) | Fast coding model (`Medium`) | Smallest low-cost model (`Low`) | Cross-family using two configured API providers |
| **Single-Model / Local-LLM** *(Ollama, LM Studio, llama.cpp)* | Largest local coding/reasoning model (e.g., `Qwen` / `DeepSeek` / `Llama` 32B–70B+) | **Same model in a fresh session** *(adversarial checklist prompt)* | Mid-size local coding model (or same model, `Medium`) | Small local instruct model (`7B–14B`) | **Fresh-session adversarial fallback** + strict deterministic gates (tests/lint/typecheck) |

### Reference Detail: Antigravity + ZCode Preset

For developers using Ahmad's reference preset (**Antigravity** + **ZCode**):

- **Use Antigravity `Orchestrator`** *(Planner + fast `Flash` Execution Worker)* when a step needs **both judgment and multi-file edits/commands**: `Step 1 (Patch)`, `Step 7b (Remediate)`, `Step 8B (UI/Refactor)`, and `Step 9B (Gates/Docs)`.
- **Skip `Orchestrator`** for pure reasoning (`Steps 2, 3, 4b [Turn 1], 5, 7` → direct flagship `High/XHigh`) and pure mechanical transforms (`Steps 4, 6` → direct `Gemini Flash (Low)` or ZCode `GLM-5.3 (Fast)`).
- **ZCode Track Mapping:** `Fast` for lint/unit tests (`8C`), `Standard` for CRUD (`8A`), `Thinking` for complex API/DB/E2E (`8A`) and quota fallbacks.
- **Step 9A Review:** Run `Antigravity — Claude Opus 5.5 (High; XHigh for security/auth)` against `ZCode GLM` diffs to preserve `Author ≠ Reviewer`.

---

> Workflow powered by **Spec-Kit Playbook** by Ahmad Elshowair
