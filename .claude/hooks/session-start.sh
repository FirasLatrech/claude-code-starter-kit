#!/bin/bash
# SessionStart hook — stdout is injected into Claude's context
# Gives Claude immediate awareness of project state + lessons learned

cd "$CLAUDE_PROJECT_DIR" 2>/dev/null || cd "$(pwd)"

echo "=== Session Context ==="

# Git status
if git rev-parse --is-inside-work-tree &>/dev/null; then
  BRANCH=$(git branch --show-current 2>/dev/null)
  CHANGES=$(git status --short 2>/dev/null | head -10)
  echo "Branch: $BRANCH"
  if [[ -n "$CHANGES" ]]; then
    echo "Uncommitted changes:"
    echo "$CHANGES"
  else
    echo "Working tree: clean"
  fi
  echo ""
  echo "Recent commits:"
  git log --oneline -3 2>/dev/null || echo "(no git history)"
fi

# Show current task if exists
if [[ -f "tasks/todo.md" ]]; then
  CONTENT=$(grep -v '^<!--' tasks/todo.md | grep -v '^$' | head -15)
  if [[ -n "$CONTENT" && "$CONTENT" != "# Current Task" ]]; then
    echo ""
    echo "=== Current Task ==="
    echo "$CONTENT"
  fi
fi

# Show lessons count
if [[ -f "tasks/lessons.md" ]]; then
  LESSON_COUNT=$(grep -c '^## ' tasks/lessons.md 2>/dev/null || echo 0)
  if [[ "$LESSON_COUNT" -gt 0 ]]; then
    echo ""
    echo "=== Lessons: $LESSON_COUNT recorded (review tasks/lessons.md) ==="
  fi
fi
