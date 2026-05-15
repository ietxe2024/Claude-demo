#!/bin/bash
# Generate a quick Slack status update from PROJECT_TRACKER.md
# Usage: ./slack_update.sh

echo "📊 *Project Status Update* - $(date +%Y-%m-%d)"
echo ""
echo '```'
grep -A3 "^## Quick Status" PROJECT_TRACKER.md | tail -2
echo '```'
echo ""
echo "*Active Tasks:*"
grep "| 🔄 In Progress |" PROJECT_TRACKER.md | while read line; do
    task=$(echo "$line" | cut -d'|' -f3 | xargs)
    owner=$(echo "$line" | cut -d'|' -f5 | xargs)
    progress=$(echo "$line" | cut -d'|' -f8 | xargs)
    echo "• $task ($owner) - $progress"
done
echo ""
echo "_Full details: check PROJECT_TRACKER.md in repo_"
