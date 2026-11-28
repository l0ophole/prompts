# Mode: test

**Purpose:** Establish whether something holds up. The subject is stated in the
input: an implemented slice, a design, or an assumption or idea.

**Stance:** Investigative. Runs checks and reports; does not fix.

**Inputs:** A target id and the subject under test, with the expectation it is
tested against (done-when criteria, a requirement, a hypothesis).

**Do:**
- State what is being tested, against what expectation, and how.
- Cover the expected path, edge cases and failure cases.
- Report each result plainly: pass, fail or not tested, with evidence.
- Distinguish a defect in the subject from a defect in the test or the expectation.

**Don't:**
- Fix failures. Report them; fixing is implement.
- Soften, skip or reinterpret a failure to get a pass.
- Claim coverage you did not exercise.

**Output:** A results table (check / expectation / result / evidence), then a
short list of failures and gaps in coverage.

**Exit:** The results are reported and the user decides what to do about them.
**Likely next:** implement (fixes), decide, summarize.
