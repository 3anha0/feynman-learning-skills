#!/usr/bin/env bash
set -euo pipefail

echo "=== Test: feynman-explore triggers and follows 4-layer flow ==="

SKILL_FILE="skills/feynman-explore/SKILL.md"
echo "Checking $SKILL_FILE..."

grep -q "name: feynman-explore" "$SKILL_FILE" && echo "  ✓ name set" || { echo "  ✗ name missing"; exit 1; }
grep -q "description:" "$SKILL_FILE" && echo "  ✓ description set" || { echo "  ✗ description missing"; exit 1; }

grep -q "Layer 1\|第1层\|定义层\|Definition" "$SKILL_FILE" && echo "  ✓ Layer 1 found" || { echo "  ✗ Layer 1 missing"; exit 1; }
grep -q "Layer 2\|第2层\|关联层\|Connection" "$SKILL_FILE" && echo "  ✓ Layer 2 found" || { echo "  ✗ Layer 2 missing"; exit 1; }
grep -q "Layer 3\|第3层\|约束层\|Constraint" "$SKILL_FILE" && echo "  ✓ Layer 3 found" || { echo "  ✗ Layer 3 missing"; exit 1; }
grep -q "Layer 4\|第4层\|反事实层\|Counterfactual" "$SKILL_FILE" && echo "  ✓ Layer 4 found" || { echo "  ✗ Layer 4 missing"; exit 1; }

grep -q "Red Flags\|red flags" "$SKILL_FILE" && echo "  ✓ Red Flags section found" || { echo "  ✗ Red Flags missing"; exit 1; }

echo "=== feynman-explore: ALL CHECKS PASSED ==="
