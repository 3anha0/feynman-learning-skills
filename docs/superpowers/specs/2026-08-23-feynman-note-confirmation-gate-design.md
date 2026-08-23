# Feynman Note 确认闸门 — 落盘时机修正设计

## 问题

feynman-note 在实际使用中会在协商定稿前直接落盘：AI 在 Phase 2 提出初稿后，跳过 Phase 3 协商，直接把笔记写进文件。学习者还没确认，磁盘上已经出现了笔记。

病根在技能文本：

- Phase 3 的 "Learner can stop at any time" 与 Red Flags 里 "Skipping is fine — AI's draft stands" 合在一起，让 AI 把"协商"当成可选项，初稿一出就写盘
- Phase 3 → Phase 4 之间没有明确的确认闸门，AI 自行判断"什么时候算谈完"

同时发现三处"协同残留"（移交落盘职责时没清干净）：

- feynman-verify 的 frontmatter description 仍写着 "persist verified problems as the only auto-saved artifact"，与正文 "Verify no longer writes problem files directly" 矛盾，且该 description 会出现在技能列表里给 AI 看
- feynman-on 技能表中 verify 一行仍写着 "persist"
- tests/test-verify.sh 仍在检查已搬走的模板字段（题目背景/题面/解答、feynman_learning/problems/ 路径），当前处于失败状态（exit code 1）

## 核心原则

**协商可跳，确认不可跳。** 学习者可以直接接受初稿（"初稿就行"），但预览全文 + 明确确认永远不能省。写盘只发生在确认之后，一次会话只有一次写盘。

**出题者是学习者，AI 是编辑和陪练。** 维持原设计不变。

## 设计决策

- **定稿确认形式**：预览全文（即将写入文件的全部内容）+ 学习者明确确认
- **跳过协商的行为**：协商可跳，确认不可跳

## 方案选择

在三个候选方案中选 A + 修正残留：

| 方案 | 内容 | 结论 |
|------|------|------|
| A | feynman-note/SKILL.md 加硬性确认闸门 | 采纳 |
| B | A + 显式状态机 | 拒绝，过度工程 |
| C | A + 顺带修正 verify 交接措辞 | 采纳，扩展为"协同残留修正"：description、feynman-on 表格、测试 |

## 改动设计

### 1. feynman-note/SKILL.md — 确认闸门（核心）

新流程（原 Phase 4 拆为预览和写盘两步）：

```
Phase 1: Review History         （不变）
Phase 2: Propose Draft          （不变）
Phase 3: Learner Negotiates     （不变，加：协商期间禁止写任何文件）
Phase 4: Preview & Confirm      （新）
  AI 展示完整预览：frontmatter、标题、题目背景、题面、
  绳结全文、文件路径 —— 即将写入文件的全部内容
  等待学习者明确确认
  被要求修改 → 回到 Phase 3，改完重新预览
Phase 5: Write + Remind         （原 Phase 4）
  只有收到明确确认后才写文件，并提醒：
  "现在懂 ≠ 以后懂。这道题和绳结是为未来忘了的自己设计的。"
```

配套规则：

1. **硬闸门**：学习者明确确认之前，禁止写文件；协商期间也禁止写任何文件（包括草稿文件）。一次会话只有一次写盘，发生在确认之后。
2. **"明确确认"的定义**：肯定语句才算（"落盘/可以/就这样写/没问题"等）；含糊回应（"嗯"）不算，AI 必须追问"是要我落盘吗？"。
3. **协商可跳、确认不可跳**：学习者说"初稿就行"可以直接进预览，但预览 + 明确确认永远不能省。
4. **Red Flags 改写**：删除易误导的 "Skipping is fine — AI's draft stands"，换成两条：
   - "The learner accepted the draft without negotiating" → 协商可跳，确认不可跳：初稿可以直接用，但预览+明确确认永不可省
   - "Negotiation seems done, let me write it" → 没有学习者明确确认就没有定稿，AI 不得自行判断"谈得差不多了"

### 2. feynman-verify frontmatter description 修正

- 旧：`...generate problems, verify answers, persist verified problems as the only auto-saved artifact`
- 新：`...TDD for understanding: generate problems, check answers for gaps; verify writes no files — hands off to feynman-note when the learner wants to persist`

### 3. feynman-on 技能表 verify 一行修正

- 旧：`TDD for understanding: generate problems, check answers, persist`
- 新：`TDD for understanding: generate problems, check answers, hand off to feynman-note to persist`

### 4. 测试修正

- `tests/test-verify.sh`：删除模板字段检查（题目背景/题面/解答、feynman_learning/problems/ 路径），改为检查交接措辞（"transition to feynman-note"、"no longer writes"）
- 新增 `tests/test-note.sh`：检查模板字段、路径，以及确认闸门关键字符串（"Preview"、"明确确认"、"确认不可跳"等）

## 不改动清单

- CLAUDE.md、feynman-explore/trace/orient/build、feynman-deepseek-prompt.md 不动
- feynman-verify 正文不动（"After Generating the Problem" 段落已是正确的交接措辞）
- docs 下历史 spec/plan 是记录，不改

## 风险评估

- **纯文字约束的固有边界**：闸门靠文本约束 AI 行为，AI 仍可能违反。缓和：闸门用硬性措辞 + Red Flags 双保险 + 测试锁定关键字符串，多道防线。
- **流程变长风险**：多一步预览确认会让"快速留存"变慢。缓和：协商可跳（"初稿就行"），预览+确认一步到位，不强制多轮。
- **"明确确认"误判风险**：含糊回应（"嗯"）被当成确认。缓和：规则中明确定义，含糊必追问。

## 成功标准

- 学习者在协商定稿（或明确接受初稿）之前，磁盘上不会出现任何笔记文件
- 落盘前学习者能看到即将写入的全文
- verify 的 description、feynman-on 表格、测试与"verify 不落盘"的事实一致
- tests/test-verify.sh 与新增 tests/test-note.sh 全部通过
