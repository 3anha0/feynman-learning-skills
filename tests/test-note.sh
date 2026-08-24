#!/usr/bin/env bash
set -euo pipefail

echo "=== Test: feynman-note structure ==="

SKILL_FILE="skills/feynman-note/SKILL.md"

grep -q "name: feynman-note" "$SKILL_FILE" && echo "  ✓ name set" || exit 1

grep -q "题目背景" "$SKILL_FILE" && echo "  ✓ 题目背景 in template" || exit 1
grep -q "题面" "$SKILL_FILE" && echo "  ✓ 题面 in template" || exit 1
grep -q "攀登绳结" "$SKILL_FILE" && echo "  ✓ 攀登绳结 in template" || exit 1
grep -q "解答" "$SKILL_FILE" && echo "  ✓ 解答 in template" || exit 1

grep -q "feynman_learning/problems/" "$SKILL_FILE" && echo "  ✓ feynman_learning/problems/ path" || exit 1

grep -q "Preview & Confirm" "$SKILL_FILE" && echo "  ✓ Preview & Confirm phase" || exit 1
grep -q "明确确认" "$SKILL_FILE" && echo "  ✓ explicit-confirmation rule" || exit 1
grep -q "确认不可跳" "$SKILL_FILE" && echo "  ✓ confirmation-never-skippable red flag" || exit 1

echo "=== feynman-note: ALL CHECKS PASSED ==="
