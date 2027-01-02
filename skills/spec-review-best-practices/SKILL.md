---
name: spec-review-best-practices
description: 'Review specs and codebases for structural refactoring best practices. Use when reviewing a spec for app structure refactoring, decomposing god components, extracting hooks, creating feature contexts, removing dead code, or planning directory reorganization. Triggers: "review spec", "refactor review", "structure review", "god component", "app structure", "spec review".'
metadata:
  author: Ahmad Elshowair
  version: "1.0.0"
  license: MIT
  repository: https://github.com/ahmad-elshowair/spec-kit-playbook
---

# Spec & Codebase Review Best Practices

> **Author:** Ahmad Elshowair · Part of [spec-kit-playbook](https://github.com/ahmad-elshowair/spec-kit-playbook)

A curated set of best practices distilled from multi-round reviews of real-world TypeScript/React web applications. Apply these when reviewing specs for structural refactors, writing new specs, or auditing codebases.

---

## 1. Verify Spec Against Reality First

**Before reviewing any spec, audit the actual codebase.** Specs become stale fast.

- **Line counts**: Count actual lines in key files. Don't trust spec-stated numbers.
- **File existence**: Verify every file the spec references exists (or doesn't). Orphans may have been deleted in prior work.
- **Directory structure**: Run `ls` or `find` to confirm the current tree matches the spec's "current state" section.
- **Import grep**: Search for actual imports to verify orphan claims and dependency usage.
- **Dependencies**: Check `package.json` for dead dependencies (installed but never imported).

**Rule**: If the spec's "current state" section doesn't match reality, stop and flag it before reviewing anything else.

---

## 2. God Component Decomposition

When a component exceeds ~150 lines, it likely violates SRP. Decomposition strategy:

### Extract by concern, not by size

- **Hooks**: State management + business logic → `use[Concern].ts`
- **Data**: Hardcoded arrays/objects → `data/*.ts`
- **Types**: Shared interfaces → `types/*.ts`
- **Constants**: Magic numbers and timing values → `constants/*.ts`
- **Composition shell**: The component becomes JSX layout + hook calls only

### Target line counts

| File type | Target |
|-----------|--------|
| App shell (composition only) | 40–80 lines |
| Custom hooks | 30–60 lines |
| Data files | Varies, but pure data only |
| Presentational components | 50–150 lines |

### Key principle

> The composition shell should be understandable in 30 seconds. If you need to scroll, extract more.

---

## 3. Hook Extraction Best Practices

### Keep hooks pure and testable

- **Do not** read from React Context inside extracted hooks unless the hook is explicitly a "context consumer" hook (like `useThemeMode`).
- **Do** pass data as parameters. Hooks should be deterministic given the same inputs.

```ts
// Bad: hidden context dependency
function useScheduleState(currentTime: Date) {
  const { t } = useLanguage(); // hidden dep — can't test without provider
  // ...
}

// Good: explicit dependency
function useScheduleState(currentTime: Date, labels: Record<ScheduleKey, string>) {
  // ... pure, testable with plain arguments
}
```

### Memoize derived arrays

If a hook builds an array from context data + static data, memoize it keyed on the context-dependent value:

```ts
const items = useMemo(
  () => DEFAULT_SCHEDULE_ITEMS.map(item => ({ ...item, label: labels[item.key] })),
  [labels]
);
```

### Timer hooks

- Use `setTimeout` recursion (not `setInterval`) for scheduling — avoids drift.
- If a countdown component needs time, derive from a `currentTime` prop + `openedAt` ref — don't add a new timer.
- Document any `setInterval` that must remain as a justified exception.

---

## 4. Type Architecture

### Explicit interfaces over derived types

```ts
// Fragile: tied to data shape
export type Translations = (typeof translations)["en"];

// Robust: contractual, decoupled from data
export interface Translations {
  appName: string;
  schedule: Record<ScheduleKey, string>;
  events: EventData[];
  // ... every field explicit
}
```

**Why**: Derived types create circular dependency risk when splitting types from data. Explicit interfaces are contractual — the data conforms to the type, not the other way around.

### Use `as const` for union types with runtime needs

```ts
// Manual: must keep array and type in sync
type ScheduleKey = "alpha" | "beta" | "gamma" | "delta";
const SCHEDULE_KEYS = ["alpha", "beta", "gamma", "delta"];

// Single source of truth: runtime array + compile-time type
export const SCHEDULE_KEYS = ["alpha", "beta", "gamma", "delta"] as const;
export type ScheduleKey = (typeof SCHEDULE_KEYS)[number];
```

### Separate data types from merged types

When static data (API-ready) and presentation data (language-dependent) have different shapes:

```ts
// Data layer: what the API returns
interface ScheduleItem {
  key: ScheduleKey;
  startsAt: string;
  endsAt: string;
}

// Presentation layer: what components consume
interface ScheduleViewItem extends ScheduleItem {
  label: string; // resolved from translations
}
```

---

## 5. Context Design

### Follow existing patterns

If the project already has a `theme/ThemeContext.tsx` + `ThemeProviderWrapper.tsx` pattern, mirror it for new contexts (e.g., `i18n/LanguageContext.tsx` + `LanguageProvider.tsx`).

### What to put in context

Context should provide derived values, not just raw state:

```ts
interface LanguageContextValue {
  language: Language;
  setLanguage: (lang: Language) => void;
  toggleLanguage: () => void;
  t: Translations;           // derived: translations[language]
  dir: "rtl" | "ltr";        // derived: getDirection(language)
}
```

Including `dir` prevents consumers from calling helper functions and keeps language + direction synchronized.

### Provider wrapping order matters

```
ThemeProviderWrapper > ErrorBoundary > FeatureProvider > App
```

**ErrorBoundary must wrap everything that can throw.** If `FeatureProvider` is above `ErrorBoundary`, errors in the provider crash the app without recovery. ErrorBoundary sits as high as possible (below only ThemeProvider, which is needed for error UI styling).

This also means ErrorBoundary **cannot** use context hooks from providers it wraps — use static data objects for fallback error strings instead.

---

## 6. Dead Code, Dependencies, and Assets

### Audit checklist

| Artifact | How to detect | Action |
|----------|---------------|--------|
| Dead component | `grep -rE 'ComponentName' src/` returns 0 imports | Delete |
| Dead dependency | Listed in `package.json` but `grep -rE 'import.*dep-name' src/` returns 0 | Remove |
| Dead bundler plugin | Plugin registered in build config but its feature is never used | Remove |
| Dead asset | File in `assets/` but `grep -rE 'import.*filename' src/` returns 0 | Delete |
| Dead helper function | Function exported but `grep -rE 'functionName' src/` shows only definition | Delete |

### Constitution enforcement

Zero dead code includes: unused imports, unused exports, unused dependencies, unused bundler plugins, and unused assets. Check all five categories against the project's constitution.

---

## 7. Directory Structure Best Practices

### Feature-grouped components

```
components/
  header/
    index.ts          # barrel
    Header.tsx
  schedule/
    index.ts
    ScheduleCard.tsx
    CountdownBar.tsx
  events/
    index.ts
    EventSlideshow.tsx
    ImageCarousel.tsx
```

### Where things live

| Concern | Location | Why |
|---------|----------|-----|
| Types | `types/*.ts` | Shared contracts, imported by everyone |
| Static data | `data/*.ts` | API-ready, centralized |
| Custom hooks | `hooks/*.ts` | Reusable stateful logic |
| Constants | `constants/*.ts` | Magic numbers, timing values |
| Theme-aware styles | `theme/sharedStyles.ts` | Needs theme parameter, co-located with theme |
| Pure helpers | `utils/*.ts` | No React, no context, just functions |
| Context/Providers | `i18n/*.ts` or `context/*.ts` | Mirror `theme/` pattern |

### Barrel files

- Add barrels for **feature directories** (`components/*/index.ts`) and **cross-cutting directories** (`hooks/`, `i18n/`).
- Skip barrels for **single-file directories** (`constants/`, `types/`) — direct imports are clearer.
- Barrels should re-export named exports only, never default exports.

### Path alias strategy

- Use `@/app/types`, `@/app/hooks`, etc. for **cross-boundary** imports.
- Use **relative paths** (`./Component`) within the same feature directory.
- Don't mix styles — pick one per import relationship and be consistent.

---

## 8. Phase Ordering for Refactors

### Safe phase sequence

```
Phase 0: Tooling (formatter only, no full lint code-quality rules yet)
Phase 1: Dead code removal (no active code touched)
Phase 2: Foundation (additive only — new dirs/files, nothing moved)
Phase 3: Hook/context extraction (new files, existing code untouched)
Phase 4a: Mechanical moves (git mv + import path updates, no logic changes)
Phase 4b: Logic fixes (one commit per fix: a11y, UI kit compliance, DRY, timers)
Phase 5: Integration (App.tsx + entrypoint refactor — the critical phase)
Phase 6: Verification (typecheck, build, grep, structure, a11y)
```

### Key principles

1. **Run `<typecheck-cmd>` after every phase**, not just at the end.
2. **Additive before destructive** — create new files before deleting old ones.
3. **Separate mechanical moves from logic changes** — this is critical for `git bisect`.
4. **Phase 5 is the only phase with behavioral risk** — everything before it should be type-safe and zero-risk.
5. **Tests before risky phases** — add test infrastructure in Phase 0, write hook tests in Phase 3, giving regression coverage before Phases 4–5.

### Phase 0 nuance

For formatting: formatter-only (e.g., Prettier) is correct. Full linter code-quality rules before a refactor create hundreds of noisy findings. Adopt code-quality linting after the refactor when the structure is stable.

---

## 9. Testing for Refactors

### Minimum viable test strategy

For a structural refactor (no new features), add tests **before** the risky phases:

1. **Phase 0**: Install your test runner (e.g., `vitest` + `@testing-library/react`) as devDependencies.
2. **Phase 3**: Write unit tests for extracted hooks and pure functions:
   - `useScheduleState` — given static data + time, returns correct active/next item
   - `useBannerScheduler` — given window boundaries, shows/hides at correct times
   - `getCurrentItem`, `getNextItem`, `getTimeToNextItem` — pure functions, easy to test
3. **Phase 5**: Run tests to verify behavioral parity after integration.

### Why this matters

> A structural refactor without tests is a leap of faith. The extracted hooks are pure logic — the easiest things to test in the entire codebase. There's no excuse not to.

---

## 10. Spec Quality Checklist

When reviewing any spec, check for:

- [ ] **Reality check**: Does the "current state" section match the actual codebase?
- [ ] **Line counts**: Are stated line counts accurate?
- [ ] **File existence**: Do all referenced files exist (or not exist)?
- [ ] **God components**: Are ALL oversized components identified, not just the root shell?
- [ ] **Type-level gaps**: Does every data structure have a matching type definition?
- [ ] **Hidden dependencies**: Does any proposed hook read from context silently?
- [ ] **Wrapping order**: Is the provider hierarchy correct (ErrorBoundary above everything throwable)?
- [ ] **Dead code completeness**: Are dead dependencies, bundler plugins, and assets covered (not just dead components)?
- [ ] **Import migration table**: Is every import path change documented (old → new)?
- [ ] **Phase isolation**: Can each phase complete with `<typecheck-cmd>` passing?
- [ ] **Mechanical vs logic**: Are file moves separated from bug fixes?
- [ ] **Test coverage**: Are tests planned before the riskiest phases?
- [ ] **Translations/i18n**: Are all hardcoded strings flagged for centralization?
- [ ] **Constitution violations**: Are active constitution violations identified with fixes?
- [ ] **Acceptance criteria**: Is every problem matched by a verifiable acceptance criterion?

---

## 11. Common Anti-Patterns to Flag

| Anti-pattern | Detection | Fix |
|-------------|-----------|-----|
| Hidden context dependency | Hook calls `useContext()` internally but spec doesn't mention it | Pass data as parameters |
| Identity mapping (no-op transform) | `.map()` where every field maps to itself | Remove or justify as adapter boundary |
| Type derived from data | `typeof obj["key"]` instead of explicit interface | Define explicit interface |
| Missing data vs. view type split | Static data has same type as presentation data | Separate into data type + merged view type |
| Provider wrapping ErrorBoundary | `Provider > ErrorBoundary` instead of `ErrorBoundary > Provider` | Reorder — ErrorBoundary wraps providers |
| Phase combines moves + fixes | "Move components AND fix bugs" in one phase | Split into mechanical moves + logic fixes |
| No tests for pure logic | Spec identifies "no tests" then never adds them | Add unit test runner + hook tests before risk phases |
| Barrel files for single-file dirs | `constants/index.ts` re-exporting one file | Direct import is clearer |
| `setInterval` for countdown | Component owns a timer for countdown | Derive from `currentTime` prop + `openedAt` ref |
| Helper functions becoming dead | `getDirection()`, `isRTL()` after context provides `dir` | Audit after refactor, delete if unused |

---

## 12. Review Presentation Standards

When delivering a review:

1. **Verify reality first** — never review a spec without auditing the codebase.
2. **Prioritize findings** — use a P0/P1/P2/P3 table, not a flat list.
3. **Distinguish analysis from solution** — if the analysis is right but your solution is wrong, say so. Wrong solutions undermine credibility even when the problem is real.
4. **Acknowledge scope boundaries** — if something is "out of scope," don't add follow-up notes. File a separate issue.
5. **Skip noise** — trailing newline debates, 1-line-count discrepancies. These waste reviewer capital.
6. **Coupled findings** — if two items are only valuable together (e.g., hook purity + adding tests), say so explicitly. Don't prioritize them independently.
7. **Bottom line first** — lead with must-do items, then should-do, then nice-to-have. Senior devs want the 3 things that matter, not 15 equally-weighted observations.
