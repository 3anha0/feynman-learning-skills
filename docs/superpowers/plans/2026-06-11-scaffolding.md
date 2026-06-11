# Scaffolding: 支架式教学 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Modify feynman-explore and feynman-trace to give scaffolding (concise explanations) when the learner lacks prerequisite knowledge, instead of asking endless questions.

**Architecture:** Four files are modified — feynman-explore and feynman-trace get scaffolding branches in their core loops; CLAUDE.md and feynman-on get updated anti-patterns and a new scaffolding principle. No new skills are created. The "2 unanswered questions → scaffold" rule provides a hard backstop.

**Tech Stack:** Markdown-only changes to SKILL.md files.

---

## File Map

| File | Responsibility | Action |
|------|---------------|--------|
| `skills/feynman-explore/SKILL.md` | Core Socratic questioning with scaffolding | Modify |
| `skills/feynman-trace/SKILL.md` | Argument chain tracing with scaffolding | Modify |
| `CLAUDE.md` | Top-level principles and anti-patterns | Modify |
| `skills/feynman-on/SKILL.md` | Entry skill, mirrors CLAUDE.md | Modify |

No changes to: `skills/feynman-verify/`, `skills/feynman-build/`, `tests/`, `hooks/`

---

### Task 1: Modify feynman-explore — Add Scaffolding Branch

**Files:**
- Modify: `skills/feynman-explore/SKILL.md`

- [ ] **Step 1: Add scaffolding branch section after "The 4 Layers of Questioning" section**

Insert a new section `## Scaffolding Rule` between the end of Layer 4 (the paragraph "**This layer is passed when:** The learner can reason about variations and explain why the actual form was chosen.") and `## Question Flow`.

The edit location: after line 59, before line 61 (`## Question Flow`).

Insert this block:

```markdown
## Scaffolding Rule

**Hard constraint:** On the same point, 2 consecutive questions without a substantive answer → the 3rd response MUST be scaffolding. Endless questioning produces no new knowledge.

**How to judge:**

| Situation | Action |
|-----------|--------|
| Learner has relevant knowledge but answers are fuzzy, logically jumpy, shallow | Keep questioning (Socratic push) |
| Learner clearly lacks prerequisite knowledge, further questioning just spins in place | Give scaffolding |

Ask yourself: **"Is the learner missing thinking, or missing information?"**

- Missing thinking → question
- Missing information → scaffold (3-5 sentence explanation → ask them to restate → return to questioning)

At each layer, when the learner's answer indicates missing prerequisite knowledge:

```
Learner answers → AI evaluates
  ├── Answer sufficient → advance to next layer
  ├── Answer fuzzy but question-worthy → keep questioning at this layer (existing logic)
  └── Answer shows missing prerequisite knowledge → trigger scaffold:
       1. AI gives 3-5 concise sentences explaining the core concept
       2. AI asks learner to restate in their own words
       3. Restatement passes → return to this layer, re-question
       4. Restatement still problematic → one more focused scaffold, then move forward regardless
```

**Scaffold format (3-5 sentences):**

1. **Core definition** — one sentence, plain language
2. **Key relationship** — how it connects to concepts the learner already knows
3. **Concrete example or analogy** — make the abstract tangible

After scaffolding, always ask: **"Now restate what I just said in your own words."**
```

- [ ] **Step 2: Modify Red Flags table**

Replace these two rows in the Red Flags table (lines 87-91):

Old:
```
| "Let me fill in this gap for them" | Filling gaps robs them of the chance to build the bridge themselves. |
| "They're stuck, I should give a hint" | Wait. Ask a simpler question first. Give hints only after they've tried. |
```

New:
```
| "Let me fill in this gap for them" | First judge: is the learner missing thinking or missing information? If missing information, give scaffold then ask them to restate. If missing thinking, keep questioning. |
| "They're stuck, I should give a hint" | Two consecutive questions without substantive answer → the 3rd must be scaffolding. Hard questioning produces no new knowledge. |
```

- [ ] **Step 3: Verify tests still pass**

Run: `bash tests/test-explore.sh`
Expected: "ALL CHECKS PASSED"

- [ ] **Step 4: Commit**

```bash
git add skills/feynman-explore/SKILL.md
git commit -m "feat: add scaffolding branch to feynman-explore"
```

---

### Task 2: Modify feynman-trace — Add Scaffolding Branch and Endpoint Check

**Files:**
- Modify: `skills/feynman-trace/SKILL.md`

- [ ] **Step 1: Add endpoint check to Step 1**

In the `### Step 1: Give the Endpoints` section, replace the current content (the paragraph after "State clearly what the chain starts from and ends at..." and the example) with:

Old (lines 29-32):
```markdown
### Step 1: Give the Endpoints

State clearly what the chain starts from and ends at. Optionally provide 1-2 intermediate landmarks if they help orient the learner.

Example:
> "Let's trace the chain from: **Continuous Navier-Stokes equations** (start) to: **D2Q9 LBM recovering incompressible N-S** (end)."
```

New:
```markdown
### Step 1: Give the Endpoints

State clearly what the chain starts from and ends at. Optionally provide 1-2 intermediate landmarks if they help orient the learner.

Example:
> "Let's trace the chain from: **Continuous Navier-Stokes equations** (start) to: **D2Q9 LBM recovering incompressible N-S** (end)."

**Endpoint check:** Before the learner writes the chain, verify they can describe endpoints A and B in their own words. If they cannot, pause tracing and return to feynman-explore Layer 1 to build understanding of the endpoint first. A broken endpoint means the whole chain is ungrounded.
```

- [ ] **Step 2: Add scaffolding branch to Step 3's 5-dimension checklist**

After the 5-dimension checklist table (after the `| **Cost** | ... |` row, before `**Only ask about what's missing.**`), insert:

Old text leading into this (line ~49):
```markdown
**Only ask about what's missing.** If the learner covered thought and assumption but skipped cost, ask only about cost. Don't turn this into a bureaucratic form.
```

Replace with:
```markdown
**Only ask about what's missing.** If the learner covered thought and assumption but skipped cost, ask only about cost. Don't turn this into a bureaucratic form.

**Scaffolding in trace:** Same hard constraint as explore — 2 consecutive questions without substantive answer → the 3rd must be scaffolding. When a missing dimension is due to not understanding the concept itself (not a reasoning oversight):

```
Missing dimension found → question first
  ├── Learner can supplement → continue checking other dimensions
  └── Learner cannot supplement → judge:
       ├── Reasoning oversight → keep questioning (existing logic)
       └── Doesn't understand the concept → give scaffold:
            1. AI gives 3-5 sentences explaining this dimension's concept
            2. Ask learner to add this dimension back into the chain
            3. Continue checking next missing dimension
```
```

- [ ] **Step 3: Modify Red Flags table**

Replace this row (lines 72-73):

Old:
```
| "They missed a detail but the overall flow is right" | Missing details in a chain are where misunderstandings breed. Ask. |
```

New:
```
| "They missed a detail but the overall flow is right" | Missing details in a chain are where misunderstandings breed. Ask first. If they can't answer after 2 attempts, give scaffold. |
```

- [ ] **Step 4: Verify tests still pass**

Run: `bash tests/test-trace.sh`
Expected: "ALL CHECKS PASSED"

- [ ] **Step 5: Commit**

```bash
git add skills/feynman-trace/SKILL.md
git commit -m "feat: add scaffolding branch and endpoint check to feynman-trace"
```

---

### Task 3: Modify CLAUDE.md — Add Scaffolding Principle and Update Anti-Patterns

**Files:**
- Modify: `CLAUDE.md`

- [ ] **Step 1: Add scaffolding principle section after Core Philosophy**

After the `## Core Philosophy` section (after line 23: `- Products: verified problems are the only auto-persisted artifact; concepts and frameworks stay in conversation until the learner wants them saved`), before `## Anti-Patterns` (line 25), insert:

```markdown
## Scaffolding Principle

**When to question vs. when to scaffold:**

Question: the learner has relevant knowledge but their expression is fuzzy, logically jumpy, or shallow.
Scaffold: the learner clearly lacks prerequisite knowledge, and further questioning just spins in place.

**Test:** "Is the learner missing thinking, or missing information?"

- Missing thinking → question
- Missing information → scaffold (3-5 sentence explanation → ask them to restate → return to questioning)

**Hard constraint:** On the same point, 2 consecutive questions without a substantive answer → the 3rd response MUST be scaffolding.
```

- [ ] **Step 2: Update Anti-Patterns table**

Replace these two rows (lines 31-32):

Old:
```
| "Let me just explain it to them" | Explaining is passive. Ask them to explain it in their own words |
```

New:
```
| "Let me just explain it to them" | First check: does the learner lack prerequisite information? If yes, give scaffold then ask them to restate. If no, question. |
```

Add this new row to the table (after the row above):

```markdown
| "They keep failing to answer, let me ask one more time" | Two consecutive questions without substantive answer → the 3rd must be scaffolding. |
```

- [ ] **Step 3: Commit**

```bash
git add CLAUDE.md
git commit -m "feat: add scaffolding principle to CLAUDE.md"
```

---

### Task 4: Modify feynman-on — Update Red Flags

**Files:**
- Modify: `skills/feynman-on/SKILL.md`

- [ ] **Step 1: Update Red Flags table**

Replace these three rows (lines 40-47):

Old:
```
| "Let me just explain this concept to them" | Explaining is passive. Ask them to explain in their own words first. |
| "They said they understand, let's move on" | Claimed understanding without verification is the core problem this suite exists to solve. |
| "This is too simple for the full process" | Simple things have gaps too. The process scales down, not off. |
| "Let me give them the answer" | Your job is to ask questions that lead them to find their own answer. |
| "They got the right answer, that's good enough" | Right answer with vague reasoning is the definition of pretending to understand. |
| "I'll just fix their explanation for them" | Don't rewrite. Ask them to clarify the specific part that's fuzzy. |
```

New:
```
| "Let me just explain this concept to them" | First check: does the learner lack prerequisite information? If yes, give scaffold (3-5 sentences → ask them to restate). If no, question. |
| "They said they understand, let's move on" | Claimed understanding without verification is the core problem this suite exists to solve. |
| "This is too simple for the full process" | Simple things have gaps too. The process scales down, not off. |
| "Let me give them the answer" | Distinguish: if the learner cannot possibly derive it (lacks prerequisite knowledge), scaffold is not "giving the answer." If they can derive it, question. |
| "They got the right answer, that's good enough" | Right answer with vague reasoning is the definition of pretending to understand. |
| "I'll just fix their explanation for them" | Don't rewrite. Ask them to clarify the specific part that's fuzzy. |
| "They keep failing to answer, let me ask one more time" | Two consecutive questions without substantive answer → the 3rd must be scaffolding. Hard questioning produces no new knowledge. |
```

- [ ] **Step 2: Commit**

```bash
git add skills/feynman-on/SKILL.md
git commit -m "feat: update feynman-on Red Flags for scaffolding"
```

---

### Task 5: Run All Tests

**Files:**
- Verify: `tests/test-explore.sh`, `tests/test-trace.sh`, `tests/test-verify.sh`, `tests/test-build.sh`

- [ ] **Step 1: Run all tests**

```bash
bash tests/test-explore.sh && bash tests/test-trace.sh && bash tests/test-verify.sh && bash tests/test-build.sh
```

Expected: All four output "ALL CHECKS PASSED"

- [ ] **Step 2: Commit (if any final tweaks needed)**

If all pass with no changes: skip. If tweaks were needed:
```bash
git add -A
git commit -m "chore: final adjustments after test run"
```
