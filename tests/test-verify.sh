#!/usr/bin/env bash
set -euo pipefail

echo "=== Test: feynman-verify structure ==="

SKILL_FILE="skills/feynman-verify/SKILL.md"

grep -q "name: feynman-verify" "$SKILL_FILE" && echo "  ✓ name set" || exit 1

grep -q "RED" "$SKILL_FILE" && echo "  ✓ RED phase" || exit 1
grep -q "GREEN" "$SKILL_FILE" && echo "  ✓ GREEN phase" || exit 1
grep -q "REFACTOR" "$SKILL_FILE" && echo "  ✓ REFACTOR phase" || exit 1

grep -q "题目背景" "$SKILL_FILE" && echo "  ✓ 题目背景 in template" || exit 1
grep -q "题面" "$SKILL_FILE" && echo "  ✓ 题面 in template" || exit 1
grep -q "解答" "$SKILL_FILE" && echo "  ✓ 解答 in template" || exit 1

grep -q "feynman_learning/problems/" "$SKILL_FILE" && echo "  ✓ feynman_learning/problems/ path" || exit 1

echo "=== feynman-verify: ALL CHECKS PASSED ==="
