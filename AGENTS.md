# App-Sahyak-Customer — AI Agent Instructions

> **Framework Level:** Code Repository (Surface: Flutter Mobile App)  
> **Domain:** Everyday Homeowners & B2C Consumers (Customer Self-Service & Booking OS)

## Product Brain Link

> **Your product brain lives at:** [../ProjectBrain-Sahyak/](../ProjectBrain-Sahyak/)
>
> Before any significant coding task, read these files from the Brain:
> 1. Work-Agents/ROLE-ASSIGNMENTS.md — find your assigned role (Executor or Architect).
> 2. PROJECT-CONTEXT.md — understand the product domain, quality gates, and tech stack.
> 3. Your role charter (Work-Agents/EXECUTOR.md) — understand your mandate and constraints.
> 4. Improvements/README.md — the backlog of approved improvements (if exists).
>
> **Rules from the Brain:**
> - You are the **Executor**. You write code here. You **never edit** the Brain repo.
> - **Plan first:** produce implementation_plan.md and pause before writing code.
> - **Stay in scope:** implement only the assigned HANDOFF or approved improvement.
> - **Evidence, not prose:** paste actual terminal output in walkthroughs.
> - **Chunk Walkthrough Law**: Every task execution MUST create Work-Agents/Tasks/<bucket>/<NNN-kebab>/<n-slug>/ with HANDOFF.md, WALKTHROUGH.md, and REVIEW.md (PASS), and append to docs/delivery/LOG.md. Never mark a task [x] on the brain board without writing these real-time execution proofs.
> - Feedback on specs goes in the WALKTHROUGH, not by editing Brain docs.

## Coding standards (read before writing code)

[.agents/architecture/](.agents/architecture/): UI files <= 400 lines, services <= 200, enforced by
scripts/check-size.mjs in ci. Over the limit: split first, then add the feature. Never raise a ceiling
without the founder's OK.

## Architecture

Same-package layered architecture:
- lib/domain/ — pure Dart entities and repository contracts (no Flutter, no storage)
- lib/data/ — storage, models, and remote data sources
- lib/di/ — composition root
- lib/state/ — application state / providers (Riverpod)
- lib/ui/ — screens and reusable widgets (mapped directly to CRAFT screen inventory)
- lib/theme/ — styling, colors, and typography (100% crisp light mode)
