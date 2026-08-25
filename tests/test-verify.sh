#!/usr/bin/env bash
set -euo pipefail

echo "=== Test: feynman-verify structure ==="

SKILL_FILE="skills/feynman-verify/SKILL.md"
ON_FILE="skills/feynman-on/SKILL.md"

grep -q "name: feynman-verify" "$SKILL_FILE" && echo "  ✓ name set" || exit 1

grep -q "RED" "$SKILL_FILE" && echo "  ✓ RED phase" || exit 1
grep -q "GREEN" "$SKILL_FILE" && echo "  ✓ GREEN phase" || exit 1
grep -q "REFACTOR" "$SKILL_FILE" && echo "  ✓ REFACTOR phase" || exit 1

! grep -q "题目背景\|题面\|解答" "$SKILL_FILE" && echo "  ✓ template fields moved out of verify" || exit 1
! grep -q "feynman_learning/problems/" "$SKILL_FILE" && echo "  ✓ note path moved out of verify" || exit 1
! grep -q "persist verified problems" "$SKILL_FILE" && echo "  ✓ description no longer claims persistence" || exit 1

grep -q "transition to feynman-note" "$SKILL_FILE" && echo "  ✓ hands off to feynman-note" || exit 1
grep -q "no longer writes" "$SKILL_FILE" && echo "  ✓ declares it no longer writes files" || exit 1

grep -q "hand off to feynman-note to persist" "$ON_FILE" && echo "  ✓ feynman-on table row reflects handoff" || exit 1

grep -q "善意的挑刺者" "$SKILL_FILE" && echo "  ✓ verify 定位为善意的挑刺者" || exit 1
grep -q "装傻\|故意误解" "$SKILL_FILE" && echo "  ✓ 可以用字面误解检查精确性" || exit 1
grep -q "拿掉.*前提\|拆掉.*前提" "$SKILL_FILE" && echo "  ✓ 可以移除前提检查边界" || exit 1
grep -q "反例" "$SKILL_FILE" && echo "  ✓ 可以用反例攻击理解" || exit 1
grep -q "迁移" "$SKILL_FILE" && echo "  ✓ 可以测试理解迁移" || exit 1
grep -q "服务于诊断" "$SKILL_FILE" && echo "  ✓ 挑刺必须服务于诊断" || exit 1
grep -q "找到缺口.*feynman-explore" "$SKILL_FILE" && echo "  ✓ 找到缺口后转交 explore" || exit 1
grep -q "停止验证\|跳过验证" "$SKILL_FILE" && echo "  ✓ 学习者可以退出验证" || exit 1

echo "=== feynman-verify: ALL CHECKS PASSED ==="
