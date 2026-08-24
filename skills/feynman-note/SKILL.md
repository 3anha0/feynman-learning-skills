---
name: feynman-note
description: Use when the learner wants to turn understanding into a durable review note — collaboratively design a big problem plus a ladder of one-sentence knots based on the exploration history
---

# Feynman Note — Collaborative Review Note Design

## Overview

Turn hard-won understanding into a durable review note. Based on the exploration history, the AI and learner work together to design a note: one big problem, with a ladder of one-sentence knots below it. The learner is the designer; the AI is editor and sounding board.

**Core principle:** Understanding now ≠ understanding later. The note is for the future self who has forgotten. The knots are footholds for climbing back up.

**vs. verify:** Verify checks the present ("do you really understand right now?"). Note builds for the future ("can the future you climb back up?"). Verify's problem-writing hands off to note when the learner wants to persist.

## When to Use

Trigger automatically when:
- Exploration or tracing concludes and the learner wants to solidify understanding
- Verify passes and the learner wants to keep the problem
- Learner wants to design a self-test note for future review

**Do NOT trigger when:**
- It's an immediate in-conversation check — that's verify's RED-GREEN cycle

## The Process

```
Learner wants to persist understanding as a note
    │
    ▼
Phase 1: Review History
  AI reviews the exploration trail of this session:
  - Questions asked and resolved at each explore layer
  - Dimensions checked during trace (thought/assumption/concept/transformation/cost)
  - Scaffolds given (marks where information was missing — high-risk knots)
    │
    ▼
Phase 2: Propose Draft
  AI proposes: the big problem (题面) + candidate knots (3-8)
    │
    ▼
Phase 3: Learner Negotiates
  Learner adds, removes, rewrites knots; adjusts the problem wording — designs their own problem
  AI edits: checks knots against constraints, points out missing footholds
  Iterate until satisfied. Learner can stop at any time.
  No file writes during negotiation — not even draft files.
    │
    ▼
Phase 4: Preview & Confirm
  AI shows the full preview — frontmatter, title, 题目背景, 题面,
  knots, file path — everything about to be written, verbatim.
  Wait for the learner's explicit confirmation.
  Changes requested → back to Phase 3, then preview again.
    │
    ▼
Phase 5: Write Note + Remind
  Only after explicit confirmation: write the note file, then remind:
  "现在懂 ≠ 以后懂。这道题和绳结是为未来忘了的自己设计的。"
```

## The Confirmation Gate

协商可跳，确认不可跳 — negotiation may be skipped, confirmation may not.

The note is written once, only after the learner's explicit confirmation of the previewed draft.

- **No writes before confirmation.** No file — not the final note, not a draft file — is created until the learner has seen the full preview and explicitly confirmed. Negotiation stays in conversation.
- **"明确确认" means an affirmative statement** ("落盘吧", "可以", "就这样写", "没问题" etc.). Vague responses ("嗯") do not count — ask "是要我落盘吗？".
- **"初稿就行" skips negotiation, not confirmation.** The draft can stand as-is, but preview + explicit confirmation can never be omitted.

## Knot Design Constraints

- **One sentence to settle** — a foothold, not another big problem
- **Self-contained** — the future self who forgot everything can still understand what each knot asks, without session memory
- **Trail first** — prefer questions the learner has already climbed; no trail (e.g., new session, direct claim of understanding) → generate from explore's 4 layers (definition → connection → boundary → counterfactual)
- **3-8 knots**, scaled to problem size
- **Guidance, not exam** — knots need not each be answered; the final answer can naturally step through them. In future review, failing a knot means that spot loosened → back to feynman-explore

## Note File Format

Write to `~/feynman_learning/problems/<descriptive-slug>.md` (same directory as existing notes — no migration):

```
---
tags: [lbm, stability]
related_concepts: [[松弛时间]], [[格子单位]]
related_problems: [[Mach数限制问题]]
---

# <标题>

## 题目背景
（为什么出这道题 — 它瞄准的是理解中的哪一块模糊地带）

## 题面
（大题 — 具体的推导/解释/计算要求）

## 攀登绳结
1. <一句话就能答的小问题>
2. <一句话就能答的小问题>
...

## 解答
（沿着绳结一路爬上去的合成答案 — 重要的步骤展开，已理解的一笔带过，
深浅由学习者决定；也可在绳结旁随手记）
```

- AI fills: frontmatter, 题目背景, 题面, negotiated knots
- Learner fills: 解答 (and margin notes beside knots)
- File naming: natural description, no forced numbering — same as existing notes
- `related_concepts` and `related_problems` are manually maintained Obsidian wikilinks

## Future Review Loop

When the learner later reopens the note (verify's trigger: "check if they still remember something from a previous session"):
- Climb the knots first, then synthesize the big answer
- A knot that won't hold → the understanding loosened there → feynman-explore to re-tighten

## Red Flags

| Thought | Reality |
|---------|---------|
| "Let me just write the note for them" | The learner designs their own problem. AI proposes, learner decides. |
| "Knots are just the big problem split into pieces" | Knots must each be answerable in one sentence. A knot that needs a paragraph is another big problem. |
| "We discussed it, so the future note can reference the discussion" | The future self won't remember the discussion. Every knot must be self-contained. |
| "The learner accepted the draft without negotiating" | 协商可跳，确认不可跳 — the draft can stand as-is, but preview + explicit confirmation can never be omitted. |
| "Negotiation seems done, let me write it" | No explicit confirmation means no final draft. The AI never decides on its own that the discussion is settled. |
