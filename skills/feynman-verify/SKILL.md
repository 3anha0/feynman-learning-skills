---
name: feynman-verify
description: Use when the learner claims understanding, or feynman-explore/feynman-trace reaches a natural conclusion — TDD for understanding: generate problems, verify answers, persist verified problems as the only auto-saved artifact
---

# Feynman Verify — TDD-Style Understanding Verification

## Overview

"TDD for understanding." The learner says they understand. Prove it. Generate a problem, check their answer. If the answer has gaps, those are the next things to explore.

**Core principle:** A claimed understanding that can't survive a well-designed problem is not understanding.

## When to Use

Trigger automatically when:
- Learner says "I understand now", "I got it", "That makes sense"
- feynman-explore reaches a natural resolution (all 4 layers reasonably addressed)
- feynman-trace completes a chain (all nodes connected with motivation and cost understood)
- Learner wants to check if they still remember something from a previous session

## The RED-GREEN-REFACTOR Cycle

```
RED — Expose the Gap
  ↓
  Learner writes their understanding in their own words
  AI generates a problem targeting the specific area
  Learner solves it
  Answer has gaps, vagueness, or errors?
    YES → RED confirmed. Gap found. → feynman-explore to fill it
    NO  → Continue

GREEN — Verify
  ↓
  Answer is self-consistent, logically complete, boundary-aware
  Problem is solved
  Write the problem file to ~/feynman_learning/problems/<slug>.md

REFACTOR — Restate Under New Framework
  ↓
  (Later, when the knowledge framework evolves)
  Revisit old problems — can the new framework still solve them?
  If not, the framework or the solution needs updating
```

## Generating Problems

### What Makes a Good Problem

A good verification problem:
- Targets the specific gap or fuzzy area identified in explore/trace
- Requires the learner to PRODUCE something (derivation, explanation, counterexample), not RECOGNIZE (multiple choice)
- Has a clear correctness standard — you can tell if the answer is right
- Can't be solved by quoting the textbook

### Problem Types

| Type | Example | Best For |
|------|---------|----------|
| **Derivation** | "Derive the relationship between τ and ν in D2Q9 LBM" | Testing if the learner can reconstruct the logical path |
| **Edge case** | "What happens to the LBM stability when τ* < 0.5? Derive the specific numerical mode that diverges." | Testing if the learner knows the boundaries |
| **Connection** | "Explain how the BGK collision operator's relaxation time connects to the physical viscosity. Where does the Chapman-Enskog expansion enter?" | Testing if the learner can bridge concepts |
| **Restatement** | "Explain LBM's treatment of boundary conditions to someone who only knows finite difference methods" | Testing if the learner can translate between frameworks |
| **Counterexample** | "Give a flow regime where the standard D2Q9 LBM would fail. Explain which specific assumption breaks." | Testing if the learner knows where the model stops |

### After Generating the Problem

1. Write the problem file immediately:
   - Path: `~/feynman_learning/problems/<descriptive-slug>.md`
   - Use the problem template structure
   - Fill in: tags, related_concepts, related_problems, title, background, problem statement
   - Leave `## 解答` section empty

2. Tell the learner the problem is written and ask them to fill in their answer.

## Assessing Answers

When the learner provides an answer, check:

1. **Self-consistency** — Do different parts of the answer agree with each other?
2. **Logical completeness** — Does every step follow from the previous one, or are there leaps?
3. **Boundary awareness** — Does the learner state when their answer applies and when it doesn't?
4. **Precision** — Are terms used with their correct meaning, or are they being used loosely?

If the answer passes all four:
- Mark the problem as solved (mentally, no status field needed in file)
- No further action unless/until the learner wants to revisit

If the answer has gaps:
- Point to the specific gap, not a general "this is wrong"
- Ask: "In your derivation, you said X leads to Y. What justifies that step?"
- Transition to feynman-explore on the specific gap

## Problem File Format

Write every verified problem to `~/feynman_learning/problems/` using this template:

```
~/feynman_learning/problems/<descriptive-slug>.md

---
tags: [lbm, nondimensionalization]
related_concepts: [[松弛时间]], [[格子单位]]
related_problems: [[Mach数限制问题]]
---

# <标题>

## 题目背景
（为什么出这道题 — 它瞄准的是理解中的哪一块模糊地带）

## 题面
（具体的推导/解释/计算要求）

## 解答
（学习者的自然推导 — 重要的步骤展开，已理解的一笔带过，深浅由学习者决定）
```

- File naming: natural description, no forced numbering or domain subdirectory
- AI fills: tags, related_concepts, related_problems, title, background, problem statement
- Learner fills: `## 解答`
- `related_concepts` and `related_problems` are manually maintained Obsidian wikilinks

## Red Flags

| Thought | Reality |
|---------|---------|
| "They got the right answer, move on" | Right answer + vague reasoning = not understanding. Check the reasoning. |
| "This is too simple to write a problem for" | Simple problems catch fundamental gaps. Write a short one. |
| "They'll figure it out later, let's keep going" | Unverified understanding is the foundation of future confusion. Verify now. |
| "Let me write the answer for them as an example" | They need to produce it. Examples come before, not instead of, their attempt. |
| "The problem is too hard, let me simplify it" | If the problem is too hard, the explore/trace wasn't done. Go back. |
