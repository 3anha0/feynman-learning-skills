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

echo "=== feynman-verify: ALL CHECKS PASSED ==="
