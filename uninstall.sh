#!/bin/bash
echo "🕷️  XANINHA — removendo skills..."
for skill_dir in $HOME/.agents/skills/*/; do
    skill=$(basename "$skill_dir")
    if [ -f "$skill_dir/SKILL.md" ]; then
        rm -rf "$skill_dir"
        echo "  ✅ $skill"
    fi
done
echo "✅ limpo."
