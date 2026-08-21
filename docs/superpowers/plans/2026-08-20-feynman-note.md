# Feynman Note Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 新增 feynman-note skill（基于探索轨迹协作出题：大题 + 一句话绳结阶梯），并把 feynman-verify 的笔记落盘职责转交给它。

**Architecture:** 新建 `skills/feynman-note/SKILL.md` 作为持久笔记的唯一设计入口；verify 保留对话内即时检查、删除直接写文件；feynman-on、CLAUDE.md、README 的触发表同步加入新 skill。

**Tech Stack:** Markdown skill 文件（Claude Code skills 系统），无代码、无测试框架——验证方式为 grep/read 内容检查。

**Spec:** `docs/superpowers/specs/2026-08-20-feynman-note-design.md`

---

### Task 1: 新建 skills/feynman-note/SKILL.md

**Files:**
- Create: `skills/feynman-note/SKILL.md`

- [ ] **Step 1: 写入完整文件**

````markdown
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
    │
    ▼
Phase 4: Write Note + Remind
  Write the note file, then remind:
  "现在懂 ≠ 以后懂。这道题和绳结是为未来忘了的自己设计的。"
```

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
| "The learner wants to skip negotiation" | Skipping is fine — AI's draft stands. The learner owns the note and can always revise. |
````

- [ ] **Step 2: 验证文件写入**

Run: `ls skills/feynman-note/`
Expected: `SKILL.md`

- [ ] **Step 3: Commit**

```bash
git add skills/feynman-note/SKILL.md
git commit -m "feat: add feynman-note skill for collaborative review note design"
```

---

### Task 2: 修改 feynman-verify — 落盘职责转交 feynman-note

**Files:**
- Modify: `skills/feynman-verify/SKILL.md`（共 5 处编辑）

- [ ] **Step 1: 编辑 GREEN 段落（第 34-38 行）**

原文：
```
GREEN — Verify
  ↓
  Answer is self-consistent, logically complete, boundary-aware
  Problem is solved
  Write the problem file to ~/feynman_learning/problems/<slug>.md
```

改为：
```
GREEN — Verify
  ↓
  Answer is self-consistent, logically complete, boundary-aware
  Problem is solved
  Learner wants to persist it? → feynman-note designs the durable note
```

- [ ] **Step 2: 编辑 REFACTOR 段落（第 40-45 行）**

原文：
```
REFACTOR — Restate Under New Framework
  ↓
  (Later, when the knowledge framework evolves)
  Revisit old problems — can the new framework still solve them?
  If not, the framework or the solution needs updating
```

改为：
```
REFACTOR — Restate Under New Framework
  ↓
  (Later, when the knowledge framework evolves)
  Reopen feynman-note notes — can the new framework still climb the knots?
  If not, the framework or the note needs updating
```

- [ ] **Step 3: 编辑 When to Use 中复习触发器（第 20 行）**

原文：
```
- Learner wants to check if they still remember something from a previous session
```

改为：
```
- Learner wants to check if they still remember something from a previous session (e.g., reopening a feynman-note note — climb the knots, then synthesize the big answer; a failed knot → feynman-explore)
```

- [ ] **Step 4: 替换 "After Generating the Problem" 段（第 67-75 行）**

原文：
```
### After Generating the Problem

1. Write the problem file immediately:
   - Path: `~/feynman_learning/problems/<descriptive-slug>.md`
   - Use the problem template structure
   - Fill in: tags, related_concepts, related_problems, title, background, problem statement
   - Leave `## 解答` section empty

2. Tell the learner the problem is written and ask them to fill in their answer.
```

改为：
```
### After Generating the Problem

- Check the answer in conversation (see Assessing Answers)
- If the learner wants to persist the problem as a durable note → transition to feynman-note, which collaboratively designs the note (big problem + knot ladder) from the exploration trail and writes the file
- Verify no longer writes problem files directly
```

- [ ] **Step 5: 替换 "Problem File Format" 段（第 95-123 行）**

原文（整段，含模板代码块）：
````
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
````

改为：
````
## Problem Notes

Durable problem notes — file format, knot ladder, naming conventions — are designed and written by feynman-note. When the learner wants to persist a problem, transition there.
````

- [ ] **Step 6: 验证修改**

Run: `grep -c "feynman-note" skills/feynman-verify/SKILL.md`
Expected: `5`

Run: `grep -n "Write the problem file" skills/feynman-verify/SKILL.md`
Expected: 无输出（exit code 1）——旧的直接写文件指令已删除

- [ ] **Step 7: Commit**

```bash
git add skills/feynman-verify/SKILL.md
git commit -m "feat: hand off note persistence from feynman-verify to feynman-note"
```

---

### Task 3: 修改 feynman-on — 加入 feynman-note 路由

**Files:**
- Modify: `skills/feynman-on/SKILL.md`（2 处编辑）

- [ ] **Step 1: 技能表新增一行（第 28 行后）**

在 feynman-build 行之后加入：
```
| feynman-note | Exploration/verification concluded, learner wants a durable review note | Collaborative problem design from the trail: big problem + knot ladder, with the "now ≠ later" reminder |
```

- [ ] **Step 2: 优先级列表新增第 5 条（第 36 行后）**

在 `4. **build on request** ...` 之后加入：
```
5. **note to persist** — when the learner wants to solidify understanding into a durable note, collaboratively design the big problem + knot ladder
```

- [ ] **Step 3: 验证修改**

Run: `grep -c "feynman-note" skills/feynman-on/SKILL.md`
Expected: `1`（表行含 feynman-note；优先级条目沿用其它条目的风格写 "note to persist"，不含前缀）

Run: `grep -n "note to persist" skills/feynman-on/SKILL.md`
Expected: 命中优先级第 5 条

- [ ] **Step 4: Commit**

```bash
git add skills/feynman-on/SKILL.md
git commit -m "feat: route feynman-note in feynman-on skill table"
```

---

### Task 4: 修改 CLAUDE.md — 触发表同步

**Files:**
- Modify: `CLAUDE.md`（2 处编辑）

- [ ] **Step 1: 触发表新增一行（feynman-build 行后）**

注意：CLAUDE.md 的触发表是两列（Skill | When to Use），按两列格式加：

```
| feynman-note | Learner wants to persist understanding as a durable note after explore/trace/verify |
```

- [ ] **Step 2: 更新 Core Philosophy 产物行**

原文：
```
- Products: verified problems are the only auto-persisted artifact; concepts and frameworks stay in conversation until the learner wants them saved
```

改为：
```
- Products: durable notes designed via feynman-note are the only persisted artifact; concepts and frameworks stay in conversation until the learner wants them saved
```

- [ ] **Step 3: 验证修改**

Run: `grep -c "feynman-note" CLAUDE.md`
Expected: `2`

- [ ] **Step 4: Commit**

```bash
git add CLAUDE.md
git commit -m "docs: add feynman-note trigger to CLAUDE.md"
```

---

### Task 5: 修改 README — 技能表补全

**Files:**
- Modify: `README.md`（技能表）

- [ ] **Step 1: 技能表补两行（feynman-verify 行后加 orient 和 note）**

在 `| feynman-verify | ... |` 行之后加入：
```
| feynman-orient | 领域杂乱、信息过载、"从哪开始" | 先画地图：分区 + 迭代 + 引导梳理 |
| feynman-note | 想把理解固化成持久复习笔记 | 基于探索轨迹协作出题：大题 + 绳结阶梯 |
```

- [ ] **Step 2: 验证修改**

Run: `grep -c "feynman-note\|feynman-orient" README.md`
Expected: `2`

- [ ] **Step 3: Commit**

```bash
git add README.md
git commit -m "docs: add feynman-note and feynman-orient to README skill table"
```

---

## 自审记录

- **Spec 覆盖**：新建 skill（Task 1）✓；协作流程四阶段（Task 1 文件内容）✓；绳结约束（Task 1）✓；模板（Task 1）✓；verify 转交（Task 2）✓；on 路由（Task 3）✓；CLAUDE.md（Task 4）✓；README 补 orient 遗漏（Task 5）✓；DeepSeek 提示词不动（未纳入）✓
- **无占位符**：所有步骤含完整内容或精确的原文/改文对照
- **一致性**：skill 名统一为 `feynman-note`；目录沿用 `~/feynman_learning/problems/`；grep 期望数与编辑数一一对应
