#!/usr/bin/env bash
set -euo pipefail

echo "=== Test: feynman-trace structure ==="

SKILL_FILE="skills/feynman-trace/SKILL.md"

grep -q "name: feynman-trace" "$SKILL_FILE" && echo "  ✓ name set" || exit 1
grep -q "description:" "$SKILL_FILE" && echo "  ✓ description set" || exit 1

grep -q "Thought\|思想\|intuition\|motivation\|直觉\|动机" "$SKILL_FILE" && echo "  ✓ 'Thought' check found" || exit 1
grep -q "Assumption\|假设\|precondition\|前提" "$SKILL_FILE" && echo "  ✓ 'Assumption' check found" || exit 1
grep -q "Concept\|概念\|term\|术语" "$SKILL_FILE" && echo "  ✓ 'Concept' check found" || exit 1
grep -q "Transformation\|改造\|transform\|preserve\|keep\|discard\|丢弃\|保留" "$SKILL_FILE" && echo "  ✓ 'Transformation' check found" || exit 1
grep -q "Cost\|代价\|cost\|limitation\|限制\|fail\|失效" "$SKILL_FILE" && echo "  ✓ 'Cost' check found" || exit 1

grep -q "endpoint\|起点\|终点\|start.*end\|起点.*终点" "$SKILL_FILE" && echo "  ✓ Endpoint interaction described" || exit 1

echo "=== feynman-trace: ALL CHECKS PASSED ==="
