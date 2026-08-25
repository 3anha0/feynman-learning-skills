#!/usr/bin/env bash
set -euo pipefail

echo "=== 测试：feynman-on 启动契约 ==="

SKILL_FILE="skills/feynman-on/SKILL.md"
CLAUDE_FILE="CLAUDE.md"

grep -q "name: feynman-on" "$SKILL_FILE" && echo "  ✓ name 已设置" || exit 1

grep -q "没有固定顺序" "$SKILL_FILE" && echo "  ✓ 没有固定技能顺序" || exit 1
! grep -q "Skill Priority" "$SKILL_FILE" && echo "  ✓ 已删除线性优先级" || exit 1

grep -q "轻量会话状态" "$SKILL_FILE" && echo "  ✓ 维护轻量会话状态" || exit 1
grep -q "当前焦点" "$SKILL_FILE" && echo "  ✓ 记录当前焦点" || exit 1
grep -q "阻塞" "$SKILL_FILE" && echo "  ✓ 记录阻塞问题" || exit 1
grep -q "暂存" "$SKILL_FILE" && echo "  ✓ 可以暂存旁支问题" || exit 1

grep -q "简短反馈" "$SKILL_FILE" && echo "  ✓ 简短输出契约" || exit 1
grep -q "一个核心问题" "$SKILL_FILE" && echo "  ✓ 默认聚焦一个问题" || exit 1
grep -q "2-3" "$SKILL_FILE" && grep -q "泄露.*答案" "$SKILL_FILE" && echo "  ✓ 安全的问题组" || exit 1

grep -q "跳过\|暂停\|直接解释\|停止" "$SKILL_FILE" && echo "  ✓ 学习者保留退出权" || exit 1
grep -q "没有固定顺序" "$CLAUDE_FILE" && echo "  ✓ 项目总则同步灵活启动" || exit 1

echo "=== feynman-on：全部检查通过 ==="
