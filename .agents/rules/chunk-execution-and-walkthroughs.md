# Rule: Mandatory Cross-Repo Task Chunk Execution & Walkthroughs

> **Applies to:** All agents (Antigravity, Gemini, Grok, Claude, etc.) operating in this workspace.  
> **Authority:** AI Delivery Loop & Zero-Lock-In Standard.

---

## 1. The Cross-Repo Division of Responsibility

Tasks and code exist across separated repositories:
- **Product Brain (`ProjectBrain-*/Work-Agents/Tasks*/`):**
  Owns the **Master Board** for planning, high-level requirements, and contract sign-off:
  - `CONTRACT.md`
  - `PLAN.md`
  - `TASKLIST.md` (Checklist of tasks & links to concrete code-repo walkthroughs)
  - `VALIDATION.md` (End-of-packet gate & sign-off)

- **Target Code Repositories (`[Code Repo]/Work-Agents/Tasks/<bucket>/<NNN-kebab>/<n-slug>/`):**
  Owns the **Concrete Implementation Chunks & Evidence**:
  - `HANDOFF.md` (Task/chunk scope, architecture constraints, acceptance tests)
  - `WALKTHROUGH.md` (Real evidence: exact terminal output, lints, database results, screenshots)
  - `REVIEW.md` (Independent verification: PASS / REVISE decision)
  - Append to `[Code Repo]/docs/delivery/LOG.md` (One line per completed chunk)

---

## 2. Hard Execution Gate (Never Skip)

**An agent MUST NEVER execute code directly without creating the chunk execution folder in the code repo.**

When picking up any task or being told to "proceed" / "execute":
1. **Identify the concrete target repo** from `Work-Agents/Create/CODE_REPOS.md`:
   - Mobile app code → `App-<Slug>/`
   - Backend API or Supabase BaaS → `Backend-<Slug>/` or `Backend-Supabase/`
   - Web frontend → `Website-<Slug>/` or `Core-<Slug>/`
   - Desktop app → `Desktop-<Slug>/`
2. **Scaffold the chunk directory** in the code repo:
   `[Code Repo]/Work-Agents/Tasks/<bucket>/<NNN-kebab>/<n-slug>/`
   Bucket formula: `001-020/`, `021-040/`, etc.
3. **Write `HANDOFF.md`** defining in-scope files and acceptance criteria.
4. **Implement the code & execute commands** in the code repo or via MCP tools.
5. **Write `WALKTHROUGH.md`** in that same chunk directory, pasting **actual evidence** (e.g. tests passing, `flutter analyze` exit 0, SQL query outputs, deployed edge function IDs).
6. **Write `REVIEW.md`** with the `PASS` decision.
7. **Append one line** to `[Code Repo]/docs/delivery/LOG.md`.
8. **Update the Brain Board:**
   - Tick `[x]` on `TASKLIST.md` in `ProjectBrain-*/Work-Agents/Tasks*/.../TASKLIST.md`.
   - Add the clickable link to the code repo `WALKTHROUGH.md` under the task.
   - Update `VALIDATION.md` only after all chunks have passed.

---

## 3. Strict Audit Prohibition

- ⛔ **PROHIBITED:** Marking tasks `[x]` in `ProjectBrain-*/` without writing `WALKTHROUGH.md` and `REVIEW.md` in the code repo.
- ⛔ **PROHIBITED:** Writing walkthroughs in `docs/delivery/chunks/` (retired).
- ⛔ **PROHIBITED:** Writing walkthroughs inside the product brain instead of the code repo.
