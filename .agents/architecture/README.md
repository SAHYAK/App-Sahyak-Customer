# Architecture & Discipline

This directory contains strict rules that AI agents must follow when writing code.

While `skills` tell an agent **how** to do a task, `architecture` tells an agent **what not to do**. It sets boundaries.

## Best Practices for Architecture Rules

1. **Be strict and specific**: "Keep files under 400 lines" is better than "Keep files small".
2. **Include code examples**: Show the difference between acceptable and unacceptable patterns.
3. **Mandate clean architecture**: Use rules to prevent agents from polluting UI components with business logic.
4. **Enforce formatting**: Rules like "Always use absolute package imports" prevent chaotic paths.

Agents should read these files before undertaking any major refactoring or feature creation.

## Enforced by ci (2026-10-22)

`check-size.mjs` + `size-ceilings.json` (this folder) are copied into every code repo's `scripts/` and run in its ci: a file over its limit fails the build; files already over it sit on a ceiling that can only go down. How to install: [`Work-Agents/Create/STANDARDS-GATE.md`](../../Work-Agents/Create/STANDARDS-GATE.md). Why: Coding_Standards.md §7.1.

## Task packet hard gate

Brain `Work-Agents/Tasks/` packets must include **Architecture Compliance (AC-ARCH-*)** on every CONTRACT. See:

- `Work-Agents/Tasks/README.md` — packet-before-code (including refactors)
- `CRAFT/05-Technology/01-Frontend-Platform/Frontend_Architecture_v00.00.md` §8 — copy-paste checklist (AC-ARCH-1…7)
- ADR `0001-same-package-layered-architecture_v00.00.md` — Flutter default (one package, layered folders)
- `Dashboard/Create/Flutter-App.md` Step 5 — day-0 `domain/` `data/` `di/` + import-boundary test
- `.agents/workflows/start-execution.md` — reject packets missing Architecture Compliance

These Coding Standards + SOLID files are the **numeric limits** (UI ≤400, services ≤200, DIP, etc.) that AC-ARCH rows enforce.
