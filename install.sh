#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$HOME/.agents/skills"

echo "🕷️  XANINHA — instalando 48 skills..."
mkdir -p "$TARGET"

count=0
for skill_dir in "$SCRIPT_DIR"/skills/*/; do
    skill=$(basename "$skill_dir")
    [ -f "$skill_dir/SKILL.md" ] || continue
    cp -r "$skill_dir" "$TARGET/"
    count=$((count + 1))
done

echo ""
echo "✅ $count skills instaladas em $TARGET"
echo "   As skills carregam no próximo boot do agente."
