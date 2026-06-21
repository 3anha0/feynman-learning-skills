---
name: feynman-orient
description: Use when the learner faces a chaotic, information-rich domain — maps the landscape before diving deep, partitioning the domain into navigable sub-areas with guided Socratic questioning
---

# Feynman Orient — Structured Orientation in Chaotic Domains

## Overview

When a learner enters a messy, broad domain and doesn't know where to start, orient draws a map first. It partitions the domain into navigable sub-areas, lets the learner iterate on the structure, then guides them through each piece with Socratic questioning + scaffolding.

**Core principle:** You can't dig a hole until you know where to put the shovel. Orient gives you a map before explore gives you depth.

**vs. explore:** Explore is vertical (one concept, 4 layers deep). Orient is cartographic (one domain, partitioned into sub-areas, each skimmed for orientation).

**vs. trace:** Trace connects two known endpoints. Orient maps a landscape where the endpoints aren't even identified yet.

## When to Use

Trigger automatically when:
- Learner expresses feeling overwhelmed or directionless: "Too much information, I don't know where to start"
- Learner faces a new domain: "I want to understand quantum computing but everything is scattered"
- Learner explicitly asks for structuring: "Help me sort through compiler optimization techniques"
- feynman-on detects a topic too broad for direct explore

**Do NOT trigger when:**
- Learner has a specific concept to explore → skip orient, trigger feynman-explore
- Learner has clear A→B reasoning confusion → trigger feynman-trace

## The Process

```
Learner faces chaotic domain
    │
    ▼
Phase 1: Define Boundaries
  AI asks three things:
    1. Scope — what's the rough boundary of this domain?
    2. Familiarity — completely new / know a little / have foundation but it's messy
    3. Materials — do you have source materials to work from?
    │
    ▼
Phase 2: AI Proposes Partition
  AI partitions the domain into 3-6 sub-areas.
  For each sub-area: 1-2 sentence description.
  Annotate relationships: peer (any order) / sequential (A before B) / hierarchical (A nests B).
  Flag foundational blocks (prerequisites for others).
    │
    ▼
Phase 3: Learner Iterates Map
  Learner can add, remove, merge, or split sub-areas.
  AI revises accordingly.
  Iterate until satisfied. Learner can stop at any time: "This is enough, let's go."
    │
    ▼
Phase 4: Guided Walkthrough
  Work through sub-areas in logical order (foundational first).
  For each sub-area:
    - AI asks: "What do you already know about this area?"
    - Socratic questioning pulls out existing knowledge (see L1-L3 below)
    - Missing prerequisite info → scaffold (3-5 sentences → restate → resume)
    - When the sub-area has a clear outline, move to next
    │
    ▼
Phase 5: Handoff
  - Any sub-area needs deep dive → feynman-explore
  - Gaps between sub-areas → feynman-trace
  - Learner claims understanding → feynman-verify
```

## Phase 4 Questioning Strategy

Orient's goal is **sketching outlines**, not drilling to bedrock. Use a lighter structure than explore's 4 layers:

```
L1 — "What is this area about?"
  Describe the core problem/goal of this sub-area in your own words.
  Pass → L2. Fail → scaffold.

L2 — "What are the key concepts here?"
  Can you list 2-4 core concepts? How do they roughly relate?
  Pass → L3. Fail → list them, then move to L3.

L3 — "How does this connect to what you already know?"
  Find the anchor — tie this sub-area to your existing knowledge tree.
```

**Hard constraints:**
- Scaffolding rule: 2 consecutive questions without substantive answer → 3rd response MUST be scaffolding (same as explore/trace)
- Pace limit: max 3 rounds of dialogue per sub-area — don't get stuck, leave deeper work for explore

## Partition Details

- **Count:** 3-6 sub-areas — fewer is pointless, more keeps the chaos
- **Relationships:** label as peer (order doesn't matter), sequential (A must come before B), or hierarchical (A is a sub-field of B)
- **Foundation flag:** which blocks are prerequisites for others? Start there
- **Familiarity shapes granularity:** rougher partition for completely new domains, finer for domains where the learner has some footing

## Scaffolding Format (same as explore/trace)

```
1. Core definition — one sentence, plain language
2. Key relationship — how it connects to what the learner already knows
3. Concrete example or analogy — make the abstract tangible

After scaffolding, always ask: "Now restate what I just said in your own words."
```

## When to Stop

- Learner feels oriented and has a direction → transition to explore/trace
- Learner wants to stop iterating the map → proceed to Phase 4
- After Phase 4, any sub-area needs depth → feynman-explore
- Learner is satisfied → stop. Come back when ready.

## Red Flags

| Thought | Reality |
|---------|---------|
| "Let me just dive into this sub-area and explain everything" | Orient gives outlines, not depth. Deeper work belongs to explore. |
| "The learner's map is structured differently from mine" | The learner owns the map. AI's partition is a draft — they iterate it. |
| "We've spent too long on this sub-area, let me keep questioning" | 3 rounds max per sub-area. Flag it for explore and move on. |
| "This domain is too complex to partition" | Rough is fine. The map will improve with iteration. A bad map is better than no map. |
| "The learner listed all the concepts, they get it" | Listing ≠ orientation. Can they explain WHY each sub-area exists and HOW they relate? |
