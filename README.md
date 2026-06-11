# Feynman Learning

Claude Code 插件 —— 费曼学习法技能套件。AI 作为苏格拉底式学习伙伴，通过追问帮你发现理解的边界，在需要时提供思维脚手架。

## 技能概览

| 技能 | 触发方式 | 做什么 |
|------|---------|--------|
| feynman-explore | 讨论新概念、回答模糊时自动触发 | 4 层苏格拉底追问，找到理解的真正边界 |
| feynman-trace | "A 是怎么推导出 B 的"、论证有跳跃 | 追踪完整推理链，标记断掉的环节 |
| feynman-verify | "我理解了"、探索自然结束时 | TDD 式验证：出题、答题、留存 |
| feynman-build | "让我严格定义一下"（手动触发） | 从第一性原理构建定义-引理-定理 |
| feynman-on | 会话启动自动加载 | 建立方法论，确保其他技能自动触发 |

## 安装

```bash
# 1. 克隆仓库到本地
git clone https://github.com/s3anha0/feynman-learning.git <你选择的安装路径>
```

在目标项目的 `.claude/settings.json` 中添加：

```json
{
  "extraKnownMarketplaces": {
    "feynman-local": {
      "source": {
        "source": "directory",
        "path": "<你选择的安装路径>"
      }
    }
  },
  "enabledPlugins": {
    "feynman-learning@feynman-local": true
  }
}
```

重启 Claude Code 会话即可生效。

## 更新

```bash
cd <安装路径>
git pull
```

重启 Claude Code 会话，新版本技能即生效。

## 验证安装

打开新会话，说一句：

> 我想理解一下傅里叶变换

如果 AI 没有直接解释，而是追问你的现有理解，插件已生效。
