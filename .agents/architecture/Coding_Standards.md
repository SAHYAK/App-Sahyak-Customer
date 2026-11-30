# Coding Standards & Best Practices

## 1. Naming Conventions
*   **Classes/Enums/Typedefs:** `PascalCase`
*   **Variables/Functions/Methods:** `camelCase`
*   **Files/Directories:** `snake_case` (or project-specific standard)
*   **Constants:** `UPPER_SNAKE_CASE` or project-specific prefix.

## 2. Component Guidelines
*   **Extract Components:** Break large UI components or functions into smaller, separate named units.
*   *Why?* Better performance, clearer structure, and easier testing.
*   **Stateless vs Stateful:** Prefer stateless components where possible. Use stateful components only for local ephemeral state.

## 3. State Management & Controllers
*   **Logic Isolation:** UI components should only contain layout/rendering logic. Move business logic to Controllers or ViewModels.
*   **Naming:** Use `*Controller`, `*Service`, or `*ViewModel` suffixes consistently.

## 4. Layer Purity (Clean Architecture)

**Flutter default:** same-package layers (one pubspec). Arrows: `ui/state/features → domain ← data`. Bind in `di/composition_root.dart`.

*   **`domain/`:** MUST be pure. No Flutter, no Hive/SQLite/HTTP. Entities + ports only. This is the UI/state currency.
*   **`data/`:** Storage models, mappers, repository implementations. HiveObject / DTO never leave this layer.
*   **`di/`:** The only place that constructs concrete repositories.
*   **`ui/`:** No `package:hive`, no `data/models/` imports. Depend on domain types + Riverpod ports.
*   **Abstract interfaces:** Defined in the domain layer, implemented in the data layer.
*   **Import-boundary test** (`test/architecture/import_boundaries_test.dart`) must stay green.

## 5. Clean Code Rules
*   **Strong Typing:** Avoid `any` or `dynamic`. Define generic types explicitly.
*   **Linting:** Follow strict rules in the project's linter configuration. Resolve all warnings before merging.

## 6. Imports
*   **Absolute Package Imports ONLY:** Prefer using absolute imports (e.g., `@/components/Button` or `package:app/core/utils`) rather than deep relative paths (`../../../../core/`).
    *   *Why?* Relative paths become confusing, fragile, and prone to breaking when files are moved.

## 7. File Size Limits
*   **UI files:** Target <400 lines. Extract logic and sub-components.
*   **Service files:** Target <200 lines. Split God-classes into focused interfaces.

### 7.1 Enforced, not remembered (hard gate)
A limit only on paper loses to "add one more block to the file that already has the others": in one product a
panel file grew past 8,000 lines that way, and needed a week of splitting (2026-10-22). So:
*   Every code repo runs **`scripts/check-size.mjs`** in its ci / check command (copy it and `size-ceilings.json`
    from this folder). It fails when a file is over its limit.
*   A file already over the limit is listed in `size-ceilings.json` at its current length: it may shrink, **never
    grow**. After a split, `node scripts/check-size.mjs --update` lowers the ceilings. Raising one needs the founder's
    OK, written as its `note`.
*   A new file starts under the limit. When a feature would push a file over, split first (a sibling file per
    part / panel / section), then add the feature.
*   Every repo's `AGENTS.md` and `CLAUDE.md` link this folder, and every agent reads it before writing code.
*   Reviewers reject a change that grows a file past its limit, whoever wrote it.
