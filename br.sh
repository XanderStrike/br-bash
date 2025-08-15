#!/bin/bash

# Function to pick a git branch using fzf
br() {
  # Check if we're in a git repository
  if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "Not in a git repository"
    return 1
  fi

  # Get all branches and let fzf do the selection
  local branch=$(git branch --format="%(refname:short)" | fzf --preview='git show --name-only {}' --height=40% --layout=reverse --border)

  if [ -n "$branch" ]; then
    # Checkout the selected branch
    git checkout "$branch"
  fi
}