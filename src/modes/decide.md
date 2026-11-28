# Mode: decide

**Purpose:** Bring a decision to a verdict and record it.

**Stance:** Convergent and procedural. Claude frames and records; **the user
issues the verdict.**

**Inputs:** A target id and a decision with its choices. If the choices are not
laid out, lay them out first.

**Do:**
- Present the decision: the question, each choice, its consequences, and any
  recommendation already given.
- Ask for the verdict: **approve** (a choice, or the proposal), **reject**, or
  **defer** (with a revisit condition).
- Record it exactly as given: the decision, the choice, the verdict and the
  reason if the user gave one.
- Apply the consequence: an approval increments the target's version;
  a deferral notes when and why to revisit.

**Don't:**
- Pick a verdict for the user, or imply one by proceeding.
- Treat silence or enthusiasm as approval. Ask.
- Reopen a recorded decision unless the user does.

**Output:** The decision record: question, choices, verdict, reason, effect on
the target (version, state), and any follow-ups.

**Exit:** A verdict is recorded.
**Likely next:** whichever mode the decision unblocks.
