---
description: Multi-agent, feedback + test-driven delivery loop (Agent A architect ↔ Agent B executor ↔ human)
---

# AI Delivery Loop

How we build the app in **small, test-gated chunks** with a human-relayed feedback loop, so quality stays high and regressions are traceable. Progressive, validation-driven, low margin for error.

## Roles (agent-agnostic)
Roles are defined by function, not by model. Defaults shown; any role can be filled by another capable agent.
| Role | Default · Fallback | Brief | Owns |
|---|---|---|---|
| **Architect / Reviewer** | Agent A | [`architect-reviewer`](../subagents/architect-reviewer.md) | Specs, contracts, **chunk decomposition**, **HANDOFF** + **chat paste prompts**, **REVIEW** (PASS/REVISE), session-close |
| **Executor** | Agent B | [`executor`](../subagents/executor.md) | Implements **one chunk** per the **chat paste** (contract of record), runs tests / Stitch, writes a **WALKTHROUGH** |
| **Orchestrator** | Founder (human) | — | Relays paste blocks ↔ WALKTHROUGH; runs interactive steps; approves gates |

> **Independence rule:** the Reviewer must be a **separate session** from the Executor — never the same context approving its own work. Tests + CI (or opened `stitch.png`) are the model-independent quality gate.

### Standard Executor paste format

**Template:** [`Work-Agents/_TEMPLATES/EXECUTOR_PASTE_PROMPT_TEMPLATE.md`](../../Work-Agents/_TEMPLATES/EXECUTOR_PASTE_PROMPT_TEMPLATE.md)  
Modes: **PLAN** · **GENERATE** · **REVISE**. Architect pastes the **full block in chat** — founder does not open files to copy.  
Also: `Work-Agents/ROLE-ASSIGNMENTS.md` · `_OS/packages/delivery-relay`.

### Design-phase variant (Stitch / UI)

Same roles, different artifacts: paste = Stitch generate/revise prompt · WALKTHROUGH = screen IDs + `downloadUrl` · REVIEW = visual QA on `stitch.png` until **Satisfied**.  
Full playbook: [`CRAFT/04-Form/04_05_UI-Designs/STITCH_MCP_MULTI_LLM_LOOP.md`](../../CRAFT/04-Form/04_05_UI-Designs/STITCH_MCP_MULTI_LLM_LOOP.md).  
Do not start **`Website-*` / `App-*` code** until the design contract says so.

## A chunk
The smallest shippable unit — one vertical slice or one component — that has its **own acceptance tests**. If a chunk can't be described in one HANDOFF with clear pass/fail tests, it's too big — split it.

## The loop (per chunk)
```
Agent A: fill EXECUTOR_PASTE (PLAN) [+ optional HANDOFF.md]  ──►  Human → Agent B
Agent B: write implementation_plan.md  ──►  Human → Agent A  (plan-first gate)
Agent A: plan APPROVE/REVISE  ──►  corrections → Human → Agent B  |  approved →
Agent A: fill EXECUTOR_PASTE (GENERATE)  ──►  Human → Agent B
Agent B: implement + evidence + write WALKTHROUGH.md  ──►  Human → Agent A
Agent A: REVIEW  ──►  PASS → next chunk
                     REVISE → EXECUTOR_PASTE (REVISE) → loop
```

1. **Paste + optional HANDOFF (Agent A):** chat paste from `Work-Agents/_TEMPLATES/EXECUTOR_PASTE_PROMPT_TEMPLATE.md` is the **contract of record**. Optional file HANDOFF: `Work-Agents/_TEMPLATES/HANDOFF_TEMPLATE.md`.
2. **Plan-first gate (Agent B → Agent A):** when paste says PLAN, Agent B produces **implementation_plan** and pauses. Architect APPROVE/REVISE **before** GENERATE.
3. **Execute (Agent B):** GENERATE/REVISE paste only; do not exceed scope.
4. **WALKTHROUGH (Agent B):** evidence paths / test output / downloadUrl. Template: `Work-Agents/_TEMPLATES/WALKTHROUGH_TEMPLATE.md`.
5. **REVIEW (Agent A) — reproduce, don't trust:** open every artifact named; for code re-run gate + `git diff HEAD`. PASS or REVISE (thin paste). Template: `Work-Agents/_TEMPLATES/REVIEW_TEMPLATE.md`.
6. **Record:** tick the chunk in the execution `TASKLIST`; on the last chunk, complete `VALIDATION`.

## Where artifacts live (cross-repo)
Execution artifacts live in the **code repo** under a **Tasks-only replica** of the brain board layout; the **board** (CONTRACT / TASKLIST / VALIDATION) stays in the product brain. Do **not** copy role charters or ROLE-ASSIGNMENTS into the code repo.
```
[Code Repo]/Work-Agents/Tasks/                               ← Tasks-only replica (execution artifacts)
  <bucket>/<NNN-execution>/<n-slug>/
    HANDOFF.md      (Agent A → Executor)
    WALKTHROUGH.md  (Executor → Agent A; + append LOG.md)
    REVIEW.md       (Agent A: PASS / REVISE)
docs/delivery/LOG.md                                            ← append-only execution log

[Project Name]/Work-Agents/Tasks/<bucket>/NNN-<execution>/TASKLIST.md  ← the board (chunk list + status, links to code-repo Tasks)
```
**Bucket folders:** same numbering convention on both sides, every 20 executions grouped into a 3-digit-zero-padded range folder (`021-040/`, etc.) so the folder tree stays scannable as chunks accumulate into the hundreds — canonical rule: `Work-Agents/Tasks/README.md`.

The Founder points the Executor at a **file path in its own repo** (e.g. "implement `Work-Agents/Tasks/001-020/002-execution/1-monorepo/HANDOFF.md`") — no long copy-paste.

**Where each role opens (cwd):** Executor → `[Code Repo]` (self-contained; tests run here). Architect → needs both repos (brain for specs/board; code repo for bridge + review) via cross-path, a 2-repo workspace, or the Founder couriering.

## Rules
- **No chunk is "done" without a PASS review and green acceptance tests.** No big-bang merges.
- **Reproduce, don't trust:** the Reviewer re-runs the gate + `git diff HEAD` + opens named artifacts before any PASS. A WALKTHROUGH's "clean/done" prose is not evidence until reproduced.
- **Test-first where possible:** the HANDOFF states the tests before the code exists.
- **Stay in scope:** Executor implements only the HANDOFF; out-of-scope ideas go back to Architect as notes, not code. A surprise in `git diff HEAD` is a REVISE.
- **Commit & credentials:** the Executor never commits/pushes/tags unless asked (founder owns the commit flow); secrets never appear in a prompt, WALKTHROUGH, or commit — use split execution (script written here, run locally by the founder against gitignored env / CI secrets).
- **Relay hygiene (mandatory, every relay without exception):** the Architect **must always** wrap every relay block in `---` fence lines — one line before, one line after — so the founder can identify and copy the exact block with zero guesswork. This covers every outbound relay (HANDOFF, plan approval, correction, REVISE, REVIEW) and every inbound relay (plan, WALKTHROUGH). Omitting the fences is a process violation, not a stylistic choice.
- **Traceability:** every change maps to one chunk's HANDOFF/WALKTHROUGH/REVIEW — a regression is reversible to that chunk.
- **Architecture guardrails** are restated as constraints in each HANDOFF so the executor can't drift.
- Respect human gates; surface blockers in the WALKTHROUGH rather than guessing.
