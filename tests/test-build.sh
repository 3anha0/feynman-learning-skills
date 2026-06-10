#!/usr/bin/env bash
set -euo pipefail

echo "=== Test: feynman-build structure ==="

SKILL_FILE="skills/feynman-build/SKILL.md"

grep -q "name: feynman-build" "$SKILL_FILE" && echo "  ✓ name set" || exit 1

grep -q "feynman_learning/builds/" "$SKILL_FILE" && echo "  ✓ feynman_learning/builds/ directory (A strategy)" || exit 1
grep -q "feynman_learning/concepts/" "$SKILL_FILE" && echo "  ✓ feynman_learning/concepts/ directory (B strategy)" || exit 1

grep -q "手动\|manual\|explicitly\|主动" "$SKILL_FILE" && echo "  ✓ Manual trigger emphasized" || exit 1

grep -qi "don't auto-extract\|no forced reuse\|not.*automatic\|not.*auto-trigger" "$SKILL_FILE" && echo "  ✓ No auto-extraction warning" || exit 1

echo "=== feynman-build: ALL CHECKS PASSED ==="
