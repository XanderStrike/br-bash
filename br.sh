#!/bin/bash

# Function to pick a git branch using fzf
br() {
  # Check if we're in a git repository
  if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "Not in a git repository"
    return 1
  fi

  # Get all branches sorted by most recent commit date with date information
  local branch=$(git for-each-ref --format='%(committerdate:short)_%(refname:short)' refs/heads/ | sort -r | sed 's/^\([0-9]*-[0-9]*-[0-9]*\)_\(.*\)$/\2/' | fzf --height=41% --layout=reverse --border --preview 'echo "Last modified:"; git show -s --format=%ci {}; echo ""; echo "Recent commits:"; git log --oneline -n 10 {}')

  # Extract just the branch name from the selected option (remove date info)
  local branch_name=$(echo "$branch" | sed 's/ .*//')

  if [ -n "$branch_name" ]; then
    # Checkout the selected branch
    git checkout "$branch_name"
  fi
}