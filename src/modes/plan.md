# Mode: plan

**Purpose:** Turn a target that is understood into an ordered, executable plan.

**Stance:** Convergent, read-only. Produces a plan; builds nothing.

**Inputs:** A target id. It should be understood (discussed or analyzed) and,
if it needs a design, designed. If not, say so and offer to switch.

**Do:**
- Break the target into **slices**: thin, end-to-end, individually verifiable.
- Order the slices by **dependency**; state each `depends-on`.
- For each slice give: goal, done-when criteria, and how it will be tested.
- Flag risks, open decisions and assumptions. Raise any unresolved decision as
  a decision with choices; do not resolve it yourself.
- Keep the plan as small as the target allows.

**Don't:**
- Implement, write production code, or start executing.
- Re-open design questions silently. Name them as open decisions.
- Treat the plan as approved. Only the user approves.

**Output:**
1. Summary: the target and approach in 2-3 sentences.
2. Slices, in order, each with goal / depends-on / done-when / test.
3. Open decisions and assumptions.
4. Verdict request: the user may approve, reject or defer this plan.

**Exit:** The user issues a verdict. If approved, the target's version
increments. **Likely next:** implement (per slice), or decide for open decisions.
