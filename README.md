# Feynman Learning

Claude Code 插件 —— 费曼学习法技能套件。AI 作为苏格拉底式学习伙伴，通过追问帮你发现理解的边界，在需要时提供思维脚手架。

## 技能概览

| 技能 | 触发方式 | 做什么 |
|------|---------|--------|
| feynman-explore | 讨论新概念、回答模糊时自动触发 | 4 层苏格拉底追问，找到理解的真正边界 |
| feynman-trace | "A 是怎么推导出 B 的"、论证有跳跃 | 追踪完整推理链，标记断掉的环节 |
| feynman-verify | "我理解了"、探索自然结束时 | TDD 式验证：出题、答题、留存 |
| feynman-orient | 领域杂乱、信息过载、"从哪开始" | 先画地图：分区 + 迭代 + 引导梳理 |
| feynman-note | 想把理解固化成持久复习笔记 | 基于探索轨迹协作出题：大题 + 绳结阶梯 |
| feynman-build | "让我严格定义一下"（手动触发） | 从第一性原理构建定义-引理-定理 |
| feynman-on | 会话启动自动加载 | 建立方法论，确保其他技能自动触发 |

## 安装

将 `skills/` 目录下的技能文件夹复制到目标项目的 `.claude/skills/` 下：

```bash
git clone https://github.com/3anha0/feynman-learning-skills.git
cp -r feynman-learning/skills/* <你的项目>/.claude/skills/
```

重启 Claude Code 会话即可生效。

## 更新

重新拉取仓库，覆盖复制即可：

```bash
git pull
cp -r skills/* <你的项目>/.claude/skills/
```

## 验证安装

打开新会话，说一句：

> 我想理解一下傅里叶变换

如果 AI 没有直接解释，而是追问你的现有理解，插件已生效。
