# Feynman Learning

Claude Code 插件 —— 费曼学习法技能套件。AI 作为苏格拉底式学习伙伴，通过追问帮你发现理解的边界，在需要时提供思维脚手架。

技能之间没有固定顺序。AI 会在当前会话内轻量记住主线和旁支，默认用简短反馈加一个核心问题推进；只有互不泄题的强关联问题才会成组提出。

## 技能概览

| 技能 | 触发方式 | 做什么 |
|------|---------|--------|
| feynman-explore | 讨论新概念、回答模糊时自动触发 | 4 层苏格拉底追问，找到理解的真正边界 |
| feynman-trace | "A 是怎么推导出 B 的"、论证有跳跃 | 追踪完整推理链，标记断掉的环节 |
| feynman-verify | "我理解了"、探索自然结束时 | 作为善意的挑刺者检验理解；需要留存时转交 feynman-note |
| feynman-orient | 领域杂乱、信息过载、"从哪开始" | 先画地图：分区 + 迭代 + 引导梳理 |
| feynman-note | 想把理解固化成持久复习笔记 | 基于探索轨迹协作出题：大题 + 绳结阶梯 |
| feynman-build | "让我严格定义一下"（手动触发） | 从第一性原理构建定义-引理-定理 |
| feynman-on | 完整插件安装时由 SessionStart 注入 | 启动方法论、轻量会话状态和简短对话节奏 |

## 安装

### 完整插件安装（推荐）

将本仓库作为 Claude Code 插件安装，确保 `.claude-plugin/`、`hooks/` 和 `skills/` 一起生效。完整安装会通过 `SessionStart` hook 把 `feynman-on` 注入会话上下文。

可以在 Claude Code 中把本仓库路径或仓库 URL 添加为 marketplace，然后安装 `feynman-learning@feynman-local`。

### 仅复制 skills

将 `skills/` 目录下的技能文件夹复制到目标项目的 `.claude/skills/` 下：

```bash
git clone https://github.com/3anha0/feynman-learning-skills.git
cp -r feynman-learning/skills/* <你的项目>/.claude/skills/
```

这种方式只安装可发现的独立技能，不包含 `SessionStart` hook，因此不会自动注入 `feynman-on`；其他技能仍可按各自的 description 被触发。

复制后重启 Claude Code 会话即可生效。

## 更新

重新拉取仓库，覆盖复制即可：

```bash
git pull
cp -r skills/* <你的项目>/.claude/skills/
```

## 验证安装

打开新会话，说一句：

> 我想理解一下傅里叶变换

如果使用完整插件安装，且 AI 没有直接解释而是追问你的现有理解，说明 `feynman-on` 和对应技能已生效。仅复制 skills 时，这个检查只能说明相关独立技能被正确发现。
