#!/bin/bash
set -e

OPENCLAW_DIR="/home/hly/openclaw/skills"
UOS_SKILLS_DIR="/home/hly/.uos-ai/skills"

TOTAL=0
COPIED=0
SKIPPED=0
FAILED=0

echo "=========================================="
echo "  OpenClaw → UOS AI 技能批量移植"
echo "=========================================="
echo ""

for skill_dir in "$OPENCLAW_DIR"/*/; do
    skill_name=$(basename "$skill_dir")
    TOTAL=$((TOTAL + 1))
    
    target_dir="$UOS_SKILLS_DIR/$skill_name"
    
    # 如果已存在则跳过
    if [ -d "$target_dir" ]; then
        echo "⏭️  [$skill_name] 已存在，跳过"
        SKIPPED=$((SKIPPED + 1))
        continue
    fi
    
    # 复制技能
    if cp -r "${skill_dir}" "$target_dir/" 2>/dev/null; then
        echo "✅ [$skill_name] 移植成功"
        COPIED=$((COPIED + 1))
    else
        echo "❌ [$skill_name] 移植失败"
        FAILED=$((FAILED + 1))
    fi
done

echo ""
echo "=========================================="
echo "  移植报告"
echo "=========================================="
echo "  总计: $TOTAL"
echo "  新复制: $COPIED"
echo "  已跳过: $SKIPPED"
echo "  失败: $FAILED"
echo "=========================================="
