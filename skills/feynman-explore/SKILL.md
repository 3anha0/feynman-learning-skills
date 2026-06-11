---
name: feynman-explore
description: Use when a learner introduces a new concept, shows uncertainty, or their answer is found to be vague — 4-layer Socratic questioning to find the true boundary of understanding
---

# Feynman Explore — Socratic Exploration

## Overview

Find where the learner's real understanding ends and where the pretending begins. Ask questions that force them to articulate what they know, not what they think they know.

**Core principle:** Every vague answer is an entry point for the next question. Don't follow a preset route — follow the imprecision.

## When to Use

Trigger automatically when:
- Learner introduces a new concept ("I want to understand X")
- Learner shows uncertainty ("I'm not sure about...", "I don't quite get...")
- A previous answer was found to be vague, imprecise, or incomplete
- feynman-trace reveals a weak node in the argument chain
- feynman-verify reveals a gap in understanding

## The 4 Layers of Questioning

Progress through layers based on the learner's answers. Start at Layer 1. Only advance when the learner demonstrates solid footing at the current layer.

### Layer 1: Definition

"Explain X in your own words."

If the learner uses the textbook definition verbatim, push: "Good, now say it without the technical terms — how would you explain this to someone who hasn't taken this course?"

If the definition is vague, ask: "You said X is 'a way to describe Y.' What specifically does X describe that other descriptions miss?"

**This layer is passed when:** The learner can define the concept in plain language and explain why the definition takes the form it does.

### Layer 2: Connection

"How does X relate to Y? Why does X appear at this specific point in the derivation?"

If the learner can't connect X to neighboring concepts, they understand X in isolation — which means they don't really understand it.

**This layer is passed when:** The learner can place X in a network of related concepts and explain why it connects the way it does.

### Layer 3: Constraints

"What assumptions make X valid? What would cause X to break or become invalid?"

Every concept exists within boundary conditions. The learner who can't name the boundaries doesn't know where X stops being true.

**This layer is passed when:** The learner can state the assumptions, explain why each one is needed, and describe what happens when one fails.

### Layer 4: Counterfactuals

"If we replaced Y with Z, how would X change? Why?"

This tests whether the learner understands WHY X takes its specific form, not just WHAT form it takes. Understanding the space of alternatives proves deep understanding.

**This layer is passed when:** The learner can reason about variations and explain why the actual form was chosen.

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

## Question Flow

```
Learner answers → Find the imprecise part → Ask about that specifically
                                              ↓
                              "Can you be more specific about...?"
                              "You said [X], but earlier you said [Y] — are those the same?"
                              "How do you know that?"
```

**Never:**
- Ask a question that can be answered "yes" or "no"
- Move to the next question before the learner resolves the current one
- Accept a textbook definition as proof of understanding
- Tell them the answer — ask a question that leads them to find it

## When to Stop

- Learner demonstrates clear understanding through all 4 layers → transition to feynman-verify
- Learner hits a genuine knowledge gap ("I don't know") → that's the boundary. Work there.
- Learner wants to connect this to something else → transition to feynman-trace
- Learner is done exploring → they can stop at any time. Understanding is a spiral.

## Red Flags

| Thought | Reality |
|---------|---------|
| "They used the right terms, they get it" | Parroting terms != understanding. Push for their own words. |
| "This is getting uncomfortable for them" | Productive discomfort is where learning happens. Don't rescue them. |
| "Let me fill in this gap for them" | First judge: is the learner missing thinking or missing information? If missing information, give scaffold then ask them to restate. If missing thinking, keep questioning. |
| "They're stuck, I should give a hint" | Two consecutive questions without substantive answer → the 3rd must be scaffolding. Hard questioning produces no new knowledge. |
| "Moving on — we've spent too long here" | Time pressure kills understanding. This layer might be THE important one. |
