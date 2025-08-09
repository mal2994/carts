#!/bin/bash
set -e

for dir in */ ; do
  # Remove trailing slash
  dir=${dir%/}

  echo "Processing $dir"

  # Skip if .git already exists
  if [ -d "$dir/.git" ]; then
    echo "  .git already exists, skipping"
    continue
  fi

  (
    cd "$dir"
    git init
    git add .
    git commit -m "Initial commit in $dir"
  )

  echo "  Initialized git repo and committed in $dir"
done

