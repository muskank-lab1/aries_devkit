#!/bin/bash


REPO_PATH="${1:-.}"

if [ ! -d "$REPO_PATH/.git" ]; then
    echo "Error: Directory '$REPO_PATH' is not a valid Git repository (missing .git/ folder)." >&2
    exit 1
fi


cd "$REPO_PATH" || exit 1

echo "--- Git Repository Summary ---"

BRANCH_NAME=$(git branch --show-current)
echo "Current Branch: $BRANCH_NAME"

echo "Last 5 Commits:"
git log --oneline -5

# - number of uncommitted changes
UNCOMMITTED_COUNT=$(git status --short | wc -l)
echo "Number of Uncommitted Changes: $UNCOMMITTED_COUNT"

# 4. Print 'Done.'
echo "------------------------------"
echo "Done."
