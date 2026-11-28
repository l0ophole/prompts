# Mode guide: when to use each mode, and typical chains

## When to use each mode

The test for each is the state you're in. Pick the mode that fits it.

| Mode | Use it when... | Signal you need it | Don't use it when... |
|---|---|---|---|
| **discuss** | The target is fuzzy, or you want to think aloud | "I'm not sure what I actually want" | You already know the problem and need output |
| **brainstorm** | You need options, not answers | "What could we do about X?" | You're ready to compare or pick |
| **analyze** | You have facts or options to examine | "What are the tradeoffs? Why is this happening?" | You want a verdict (that's advise or decide) |
| **map** | You need the structure around a target | "What depends on what? What's missing?" | You want to rank or choose |
| **advise** | You want Claude's opinion | "What would you do?" | You want a neutral comparison (analyze) |
| **decide** | A choice is blocking progress and needs a recorded verdict | A fork you keep circling | The choices aren't laid out yet |
| **design** | You know what you're building and need how it works | "How should this be structured?" | The problem is still unclear |
| **plan** | A design is approved and you need ordered work | "What's the order of work?" | Open design questions remain |
| **implement** | An approved slice is ready to build | A named slice and done-when criteria | There's no approved plan |
| **test** | Something is built or claimed and needs checking | "Does this actually hold?" | You want it fixed (that's implement) |
| **summarize** | You need a handoff, a checkpoint or a recap | End of a session, or a long thread | You want new thinking |

Three quick contrasts:
- **Discuss vs. brainstorm:** discuss clarifies the target, and brainstorm
  generates options for it.
- **Analyze vs. advise:** analyze tells you what's true, and advise tells you
  what Claude would pick.
- **Advise vs. decide:** advise is Claude's view, and decide is your verdict,
  which gets recorded.

## Typical chains

The order is a convention, and any mode can follow any other. These are the
common paths.

**1. New and vague, from idea to code (the full chain)**
`discuss -> brainstorm -> analyze -> advise -> decide -> design -> plan -> implement -> test -> summarize`
Use this for something new with several plausible approaches. See
`example-workflow.md`. The decide step can occur anywhere a fork appears, not
only at that point.

**2. Clear goal, known approach (short chain)**
`discuss -> design -> plan -> implement -> test`
Skip brainstorm, analyze and advise when you already know the approach. A quick
discuss confirms scope, and the rest follows.

**3. Diagnosing a problem**
`discuss -> analyze -> brainstorm -> analyze -> advise -> decide`
The target type is `problem`. Analyze finds causes, brainstorm generates fixes,
and a second analyze compares them. This chain ends at a decision and doesn't
have to continue into building.

**4. Stuck on a single choice**
`analyze -> advise -> decide`
Use this for one fork, such as which library to use. If the options aren't laid
out yet, start with brainstorm.

**5. Managing many targets (portfolio or dependency work)**
`map -> analyze -> advise -> decide -> plan`
The target type is `feature-portfolio` or `project`. Map first so you see the
structure and gaps. Analyze weighs the features or dependencies, and decide
records what's in or out. Then plan sequences the work.

**6. Building: the inner loop**
`implement -> test -> implement -> test -> ...`
Repeat this per slice until the slice meets its done-when criteria. Test never
fixes anything. It reports, and you go back to implement.

**7. Resuming work in a new session**
`summarize -> (the mode you need next)`
Paste the summary plus `targets/<id>.md`, then continue. Run summarize at the
end of the previous session to make this easy.

**8. Reviewing something that already exists**
`map -> analyze -> test -> decide`
Map what's there, analyze how it behaves and where the risks are, test the
doubtful parts, then decide what to change. From there it goes into the normal
chain at design or plan.

## Loops and backtracking

Backtracking is normal, and it's a sign the process is working:
- **Test -> implement** when a check fails.
- **Implement -> decide** when the code deviates from the plan. Flag it, decide,
  and then continue or replan.
- **Plan -> decide** when the plan raises an open decision.
- **Design -> analyze** when a design choice needs evidence.
- **Anything -> discuss** when you realize the target itself was misunderstood.

An approved design or plan is not frozen. If implementation exposes a flaw, go
back to design or plan, get a new verdict, and the version bumps again.

## Common mistakes

- **Skipping straight to implement** without an approved plan. The mode refuses,
  so this costs you time rather than causing damage.
- **Using advise as decide.** A recommendation isn't a verdict. Unless you
  approve it in decide, nothing is recorded and the version doesn't change.
- **Brainstorming and judging at once.** Mixing the two kills ideas early.
  Brainstorm first, then analyze.
- **Planning before the design is settled.** The plan then fills up with hidden
  open decisions.
- **Saving working material.** Brainstorms and analyses don't need to reach
  `targets/`. Save only the outcomes you signed off on.
