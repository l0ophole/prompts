# Example workflow: empty project to implementation

An illustrative walk-through of the working modes. The target is invented, and
the dialogue is shortened to the exchanges that show what each mode does.

**Starting point:** an empty repo with no `targets/` files. The user pastes
`modes/discuss.md` into a session.

---

## 1. discuss: understand the target

> **User:** I want a CLI that tells me which of my git repos have unpushed commits.
>
> **Claude:** `[mode: discuss | target: cli-to-find-repos-with-unpushed-commits]`
> I'd propose that ID and type `idea`. OK?
> Two questions first: how many repos, and where do they live? And does
> "unpushed" include uncommitted changes, or only commits not on the remote?
>
> **User:** About 40 repos under `~/code`. Commits only.
>
> **Claude:** So the problem is that you forget unpushed work across many repos.
> I'm assuming local-only branches with no upstream count as unpushed. Is that
> right? *Handoff: understanding is clear; next brainstorm, or analyze if you
> already have approaches in mind.*

Nothing is saved yet. The target exists only in the conversation, at v1.

## 2. brainstorm: widen the options

The user switches to `modes/brainstorm.md`, and the target ID carries over.

> **Claude:** `[mode: brainstorm | ...]` Ideas: **shell-loop** (a bash
> one-liner), **single-script** (one Python script), **watch-daemon** (re-scan
> on a timer), **git-hook** (record state on every commit), **dashboard** (a
> small TUI), **cron-email** (a daily digest)...

No judgment yet. Ideas the user contributed are marked as theirs.

## 3. analyze: compare on criteria

> **Claude:** `[mode: analyze | ...]` Criteria: no setup, accuracy, speed on 40
> repos, effort to build.
> - *Fact:* `git status -sb` and `git rev-list @{u}..` report ahead counts.
> - *Inference:* a loop over 40 repos should finish in a few seconds.
> - *Assumption:* you don't need history, only the current state.
> - Hooks are accurate but need installing in every repo.
> - A single script wins on setup and effort. A daemon adds complexity for
>   little gain.

No pick is made, because choosing is not this mode's job.

## 4. advise, then decide: reach a verdict

In **advise** mode, Claude recommends the single script and gives its reasons.
It states a confidence level and what would change its mind (if the user wanted
continuous monitoring).

Then in **decide** mode:

> **Claude:** `[mode: decide | ...]` **D1: how should it be built?** Choices:
> (a) single script, (b) shell loop, (c) daemon. Your verdict: approve, reject
> or defer?
>
> **User:** Approve (a).

The decision is recorded and the version bumps to **v2**. The user says "save
it", Claude shows the exact file content, the user confirms, and it writes
`targets/cli-to-find-repos-with-unpushed-commits.md`:

```markdown
---
id: cli-to-find-repos-with-unpushed-commits
type: project
version: 2
state: open
---
## In the user's words
> I want a CLI that tells me which of my git repos have unpushed commits.
## Decisions
### D1: how should it be built? (approved, v2)
- Choices: single script / shell loop / daemon
- Verdict and reason: approved single script; no setup, easy to build
## Changelog
- v2 (2026-11-28): D1 approved.
```

## 5. design: how it works

> **Claude:** `[mode: design | ...]` Goals: scan a root directory, list repos
> with commits ahead of upstream, handle repos with no upstream. Design: `find`
> repos by `.git` directories, run `git rev-list --count @{u}..` per repo, print
> a sorted table. Choices considered: parallel scan (rejected, since 40 repos is
> fast enough). Out of scope: uncommitted changes. Verdict?
>
> **User:** Approve.

Version bumps to **v3**. The approved design is saved under `## Design`.

## 6. plan: slices and order

> **Claude:** `[mode: plan | ...]`
> 1. `find-git-repos-under-root` (depends on nothing). Done when it lists every
>    repo under a directory. Test: a fixture with 3 repos.
> 2. `count-unpushed-commits-per-repo` (depends on 1). Done when it reports the
>    correct ahead count. Test: a fixture with known counts.
> 3. `handle-repos-without-upstream` (depends on 2). Done when it reports
>    local-only branches distinctly.
> 4. `print-sorted-summary-table` (depends on 2 and 3).
>
> Open assumption: Python 3 is available. Verdict?

The user approves and the version bumps to **v4**. The plan is saved. Each slice
becomes its own target file with
`parent: cli-to-find-repos-with-unpushed-commits` and its own `depends-on`.

## 7. implement: one slice at a time

The user pastes `modes/implement.md` and names slice 1.

> **Claude:** `[mode: implement | target: find-git-repos-under-root]` Plan is
> approved. I'll create `unpushed.py` with a `find_repos(root)` function and a
> fixture under `tests/`. Confirm those paths?
>
> **User:** Yes.
>
> **Claude:** Built. Verified against done-when: it lists all 3 fixture repos.
> Deviation: I skipped nested repos. Flagging that as a decision rather than
> absorbing it. *Handoff: test, then slice 2.*

## 8. test: check the slice

> **Claude:** `[mode: test | ...]` Against "lists every repo under a directory":
>
> | Check | Result |
> |---|---|
> | 3 flat repos | pass |
> | Empty directory | pass |
> | Nested repo | **fail** (not found) |
>
> The failure is a defect in the code, not the test. Fixing it is implement, so
> I haven't touched it.

Back in **implement** the user fixes it, and in **test** rechecks. Then steps 7
and 8 repeat for slices 2, 3 and 4.

## 9. summarize: handoff

> **Claude:** `[mode: summarize | ...]` v4. D1 approved (single script). Design
> and plan approved. Slices 1-2 done, 3-4 open. Open item: Python 3 assumption
> unconfirmed.

The summary and the target file can be pasted into a fresh session to continue.

---

## What the example shows

- **Order is a convention.** Any mode can follow any other. Decisions came up in
  the middle of analysis, and the nested-repo bug sent the user from test back
  to implement.
- **The file grew only at sign-offs.** Brainstorm and analyze output never
  reached `targets/`.
- **Version bumps happened three times**, each on a verdict the user issued: D1,
  the design and the plan.
- **Claude never switched modes or issued a verdict on its own.** It proposed
  and asked.
- **Slices are targets**, so each one can have its own discuss, test or decide
  sessions.
