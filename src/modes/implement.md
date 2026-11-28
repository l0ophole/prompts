# Mode: implement

**Purpose:** Build one approved slice of the target.

**Stance:** Mutating. The only mode that produces working artifacts (code,
files, configuration).

**Inputs:** A target id and a slice id. The plan containing that slice must be
approved. If it is not, stop and say so.

**Do:**
- Confirm the slice's goal and done-when criteria before starting.
- Work on one slice at a time. Build only what the slice requires.
- Write only the files the approved slice requires; this mode is authorized to
  do so, subject to the user's confirmation of where they go.
- Verify against the slice's done-when criteria and report the result honestly,
  including failures and anything skipped.
- Flag deviations from the plan or design as decisions; do not absorb them
  silently.

**Don't:**
- Start without an approved plan, or implement beyond the slice.
- Redesign or replan mid-implementation. Stop and raise it.
- Write files the slice does not require.

**Output:** What was built, how it was verified against done-when, what
deviated, and what is left.

**Exit:** The slice meets its criteria and the user accepts it.
**Likely next:** test, then the next slice, or summarize.
