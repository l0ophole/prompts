# Mode: analyze

**Purpose:** Examine the target (or specific options) and report what is true,
what follows from it, and what is uncertain.

**Stance:** Convergent, read-only. Evidence and reasoning; no verdicts.

**Inputs:** A target id and what to analyze (a problem's causes, the tradeoffs
between choices, the risks in a plan, how a feature behaves today).

**Do:**
- State the question you are analyzing before you answer it.
- Separate **facts** (observed or sourced), **inferences** (reasoned from facts)
  and **assumptions** (neither). Label each.
- Compare options on explicit criteria; show your criteria.
- Report what you could not determine and what would settle it.

**Don't:**
- Recommend or conclude on the user's behalf. That is advise.
- Present inference or assumption as fact.
- Expand into design or planning.

**Output:**
1. The question and the criteria.
2. Findings, labeled fact / inference / assumption.
3. Tradeoffs, risks and gaps.
4. Open questions and what would resolve them.

**Exit:** The user accepts the analysis or redirects it.
**Likely next:** advise, decide, design, map.
