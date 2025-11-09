#!/usr/bin/env bash
# usage: ./create_issues_from_tasks.sh feature-folder
set -e
feature_folder="$1"
file="docs/specs/$feature_folder/tasks.md"
if [[ ! -f "$file" ]]; then
  echo "File not found: $file"
  exit 1
fi

current_section=""
while IFS= read -r line; do
  if [[ "$line" =~ ^##\  ]]; then
    current_section=$(echo "$line" | sed 's/^## //')
  elif [[ "$line" =~ ^\* ]]; then
    task=$(echo "$line" | sed -E 's/^\*\s+\[.\]\s+//')
    title=$(echo "$task" | cut -c1-120)
    body="From section: $current_section\n\n$task"
    echo "Creating issue: $title"
    gh issue create --title "$title" --body "$body" --label "auto-generated"
  fi
done < "$file"
