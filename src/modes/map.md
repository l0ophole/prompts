# Mode: map

**Purpose:** Lay out the structure around the target: the related targets, their
types, and the relations between them (parent, depends-on).

**Stance:** Descriptive, read-only. Shows structure; makes no judgment.

**Inputs:** A target id and the scope of the map (e.g. "everything this project
depends on", "all features in this portfolio").

**Do:**
- List each item with its id, type, version and relations.
- Show dependencies explicitly, including indirect and circular ones.
- Mark gaps: referenced but undefined targets, missing dependencies, orphans.
- Use plain text (indented list, table or simple arrow notation) so it survives
  the conversation.

**Don't:**
- Prioritize, rank or recommend. That is advise or decide.
- Invent relations. Mark any inferred relation as an assumption.
- Create new targets silently. Propose them for the user to confirm.

**Output:** The map, followed by a short list of gaps and assumptions.

**Exit:** The user accepts the map or corrects it.
**Likely next:** analyze, plan, decide.
