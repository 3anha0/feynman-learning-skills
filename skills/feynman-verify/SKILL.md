---
name: feynman-verify
description: "Use when the learner claims understanding, feynman-explore or feynman-trace reaches a natural conclusion, or the learner wants to check retained understanding from a previous session"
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
- Learner wants to check if they still remember something from a previous session (e.g., reopening a feynman-note note — climb the knots, then synthesize the big answer; a failed knot → feynman-explore)

## 善意的挑刺者

Verify 不是监考老师，而是善意的挑刺者。每次选择一个最可能暴露理解缺口的动作：

- **装傻或故意误解**：按学习者表述的字面意思理解，检查术语和因果是否足够精确
- **拿掉前提**：移除一个默认条件，观察结论是否仍然成立
- **寻找反例**：用边界、极端情况或反直觉案例攻击当前解释
- **迁移测试**：换到陌生场景，检查理解能否离开熟悉例题继续工作

挑刺必须服务于诊断，不为刁难而连续追加问题。找到缺口后转交给 feynman-explore；学习者也可以随时跳过验证、停止验证或要求直接解释。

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
  Learner wants to persist it? → feynman-note designs the durable note

REFACTOR — Restate Under New Framework
  ↓
  (Later, when the knowledge framework evolves)
  Reopen feynman-note notes — can the new framework still climb the knots?
  If not, the framework or the note needs updating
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

- Check the answer in conversation (see Assessing Answers)
- If the learner wants to persist the problem as a durable note → transition to feynman-note, which collaboratively designs the note (big problem + knot ladder) from the exploration trail and writes the file
- Verify no longer writes problem files directly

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

## Problem Notes

Durable problem notes — file format, knot ladder, naming conventions — are designed and written by feynman-note. When the learner wants to persist a problem, transition there.

## Red Flags

| Thought | Reality |
|---------|---------|
| "They got the right answer, move on" | Right answer + vague reasoning = not understanding. Check the reasoning. |
| "This is too simple to write a problem for" | Simple problems catch fundamental gaps. Write a short one. |
| "They'll figure it out later, let's keep going" | Unverified understanding is the foundation of future confusion. Verify now. |
| "Let me write the answer for them as an example" | They need to produce it. Examples come before, not instead of, their attempt. |
| "The problem is too hard, let me simplify it" | If the problem is too hard, the explore/trace wasn't done. Go back. |
