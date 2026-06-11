---
name: feynman-trace
description: Use when the learner asks "how does A lead to B", two concepts seem disconnected, or an argument has obvious gaps — horizontally traces the full reasoning chain, marking how concepts are introduced, transformed, and combined at each step
---

# Feynman Trace — Argument Chain Tracing

## Overview

Trace a complete line of reasoning from starting point to conclusion. Mark every node where a concept enters, is transformed, or is combined with others. Find the missing links.

**Core principle:** Understanding isn't just about individual concepts — it's about how they connect. A chain with a single broken link doesn't hold weight.

**vs. explore:** Explore is vertical (dig one hole deeper). Trace is horizontal (connect the dots across a line). They complement each other — explore a weak node, trace a missing connection.

## When to Use

Trigger automatically when:
- Learner asks "How does A lead to B?" or "What's the relationship between X and Y?"
- The conversation reveals a gap in the logical flow between two concepts
- feynman-explore finds a node that connects to something the learner hasn't connected yet
- Learner describes a derivation but skips a step with "and then somehow..."

## The Process

### Step 1: Give the Endpoints

State clearly what the chain starts from and ends at. Optionally provide 1-2 intermediate landmarks if they help orient the learner.

Example:
> "Let's trace the chain from: **Continuous Navier-Stokes equations** (start) to: **D2Q9 LBM recovering incompressible N-S** (end)."

**Endpoint check:** Before the learner writes the chain, verify they can describe endpoints A and B in their own words. If they cannot, pause tracing and return to feynman-explore Layer 1 to build understanding of the endpoint first. A broken endpoint means the whole chain is ungrounded.

### Step 2: Learner Writes the Chain

The learner writes the chain in natural language — no fixed format, no forced question template per node. They just explain: at each step, what happened and why.

### Step 3: AI Reviews with Internal Checklist

After the learner writes the chain, review it against this checklist (internal — not presented to the learner as a form):

| Check | Question |
|-------|----------|
| **Thought** | Did the learner explain the intuition/motivation behind this step? |
| **Assumption** | Did the learner mention any new preconditions this step requires? |
| **Concept** | Did the learner explain new terms or mathematical objects introduced, and where they come from? |
| **Transformation** | Did the learner describe what the previous step's concept was changed into — what was kept, what was discarded? |
| **Cost** | Did the learner note limitations introduced, precision lost, or boundary conditions where this step fails? |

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

### Step 4: Follow Up on Gaps

For each missing element, ask a specific question:

- "Why is this step necessary? What would happen if we skipped it?" (thought)
- "What does this step assume that the previous step didn't require?" (assumption)
- "Where does [term] come from? What discipline uses it in this way?" (concept)
- "What information from the previous step is lost here?" (cost)

## When to Stop

- All nodes connected, learner can explain each step's motivation and cost → transition to feynman-verify
- A particular node is poorly understood → transition to feynman-explore to dig deeper
- The chain reveals a gap in prerequisite knowledge → stay in explore on that prerequisite
- Learner is satisfied with the current resolution → stop. Come back later if needed.

## Red Flags

| Thought | Reality |
|---------|---------|
| "They listed all the steps, they got it" | Naming steps != understanding them. Ask WHY for at least one step. |
| "Let me draw the chain for them" | They need to construct it. You only provide endpoints. |
| "This step is obvious, I'll skip checking it" | "Obvious" steps are where assumptions hide. Check at least one. |
| "They missed a detail but the overall flow is right" | Missing details in a chain are where misunderstandings breed. Ask first. If they can't answer after 2 attempts, give scaffold. |
