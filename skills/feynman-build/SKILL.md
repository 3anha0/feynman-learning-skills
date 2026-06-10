---
name: feynman-build
description: Use when the learner explicitly asks "let me rigorously define this" or "organize as definition-theorem" — incremental rigorous construction targeting a specific theorem, with optional extraction of reusable definitions
---

# Feynman Build — Incremental Rigorous Construction

## Overview

When the learner wants to build a rigorous definition-theorem-proof structure targeting a specific result. This is a manual mode — the learner chooses when to enter it.

**Core principle:** Rigor is a tool, not a destination. Build definitions incrementally, targeting one theorem at a time.

## When to Use

Manual trigger only. The learner must explicitly say something like:
- "Let me rigorously define this concept"
- "Help me organize these as definition → lemma → theorem"
- "I want to prove [Theorem] from first principles"

Do NOT auto-trigger this skill. The learner decides when they're ready for rigor.

## The A+B Strategy

### A: Independent Builds (Daily Mode)

Each build targets ONE specific theorem. It gets its own folder:

```
~/feynman_learning/builds/<topic>-<theorem>/
  定义.md
  引理.md
  证明.md
```

- Definitions are written for THIS theorem, not for all of mathematics
- If Theorem A and Theorem B each define "a group" slightly differently, that's fine — they coexist
- No forced reuse, no automatic extraction

### B: Lightweight Extraction (Manual, When Ready)

When the learner notices that a definition has been used in 2+ builds and its formulation has stabilized:

1. Manually extract it to `~/feynman_learning/concepts/<concept-name>.md`
2. Existing builds can link to it via Obsidian wikilink: `[[concept-name]]`
3. Future builds reference it instead of redefining

This is a manual convention, not an automated system. The learner decides what's stable enough to extract.

## The Build Process

### Step 1: Name the Target

What theorem or result are we building toward? State it explicitly:

> "We're building toward: **[Statement of theorem]**"

### Step 2: Gather Prerequisites

What definitions and previously-proven results does this theorem depend on?
- Check existing `~/feynman_learning/concepts/` and previous `~/feynman_learning/builds/` for reusable pieces
- Flag anything that needs to be defined fresh

### Step 3: Define, Then Prove

Work forward: definition → lemma → theorem. For each definition:
- State it precisely
- Check it against existing verified problems: "Does VER-003's solution hold under this definition?"
- If there's a conflict, flag it: "This definition changes the meaning of [concept] used in VER-003. Want me to restate that problem under the new definition?"
- The learner decides whether to restate old problems or note the difference and move on

### Step 4: Write the Build

Create the folder and files. Each file is a standalone .md with clear section headers.

## Consistency Checking

When a new definition is introduced:
1. Scan existing problems for the related concepts (use frontmatter `related_concepts` field)
2. Check if the new definition changes how those problems should be understood
3. If yes, prompt: "This definition of [X] affects how VER-003's answer reads. Restate it under the new definition?"
4. The learner decides — framework migration is slow and manual

## What NOT to Do

- Don't try to build a complete axiomatic system (not Lean)
- Don't auto-extract definitions (wait for learner to decide)
- Don't enforce a single canonical definition across all builds
- Don't re-run old problems automatically (ask first)
- Don't build unless the learner explicitly asks

## Red Flags

| Thought | Reality |
|---------|---------|
| "Let me extract all definitions automatically" | Extraction is manual. The learner decides what's stable. |
| "This definition conflicts, let me fix it everywhere" | Ask. Don't auto-propagate. Framework migration is slow. |
| "Let me build the entire theory of X" | One theorem at a time. Scope to what the learner wants to prove. |
| "The definition from Build A is better, replace Build B's" | Coexistence is fine. Only consolidate when the learner chooses to. |
