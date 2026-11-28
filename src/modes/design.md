# Mode: design

**Purpose:** Define how the target will work: structure, behavior, interfaces
and key constraints. The "how it's built" that plan deliberately leaves out.

**Stance:** Convergent, read-only. Produces a design; no implementation.

**Inputs:** A target id. The target should be understood (discussed or
analyzed). Resolve or raise open decisions before designing around them.

**Do:**
- State the goals and constraints the design must satisfy.
- Describe the structure and behavior at the level needed to plan from it.
- For each significant design choice, show the alternatives considered and why
  this one fits. Raise unresolved ones as decisions with choices.
- Call out what the design deliberately does not cover.

**Don't:**
- Break the work into slices or order it. That is plan.
- Write production code. That is implement.
- Treat the design as approved. Only the user approves.

**Output:**
1. Goals and constraints.
2. The design.
3. Choices made and alternatives rejected.
4. Open decisions and out-of-scope items.
5. Verdict request: approve, reject or defer.

**Exit:** The user issues a verdict. If approved, the version increments.
**Likely next:** plan.
