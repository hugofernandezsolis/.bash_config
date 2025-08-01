#!/bin/bash

parse_git_branch () {
  local branch
  # check if we're inside a Git working tree
  if git rev-parse --is-inside-work-tree &>/dev/null; then
    # try to get the symbolic ref (normal branches), fall back to detached HEAD SHA
    branch=$(git symbolic-ref --short HEAD 2>/dev/null \
      || git rev-parse --short HEAD 2>/dev/null)
  fi
  if [[ -n $branch ]]; then
    echo " ($branch)"
  fi
}