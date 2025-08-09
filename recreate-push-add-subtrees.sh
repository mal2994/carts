#!/bin/bash
set -e

# GitHub username or org to create repos under
GH_OWNER="mal2994"

# Branch to use for all projects (change if needed)
BRANCH="main"

# List your project folders here
folders=(
  rob-resizespritesheet
  roro-jelpi
  roro-starlit
  pico-gpio-test
  pico-test
  pico-test-sample
  pico8-emmylua-definitions
  #private
  rob-elmarch
  rxi-flux
  rxi-inspect
  rxi-lume
  rxi-shash
  rxi-tick
  z8lua
)

# Loop through each folder
for folder in "${folders[@]}"; do
  if [ ! -d "$folder" ]; then
    echo "Skipping $folder (folder not found)"
    continue
  fi

  echo "== Processing $folder =="

  # Step 1: Initialize local git repo if missing
  if [ ! -d "$folder/.git" ]; then
    echo "Initializing git repo in $folder"
    (
      cd "$folder"
      git init
      git checkout -b $BRANCH
      git add .
      git commit -m "Initial commit for $folder"
    )
  else
    echo "$folder already has a git repo"
  fi

  # Step 2: Create GitHub repo via CLI (skip if exists)
  if ! gh repo view "$GH_OWNER/$folder" > /dev/null 2>&1; then
    echo "Creating GitHub repo $GH_OWNER/$folder"
    gh repo create "$GH_OWNER/$folder" --public --confirm
  else
    echo "GitHub repo $GH_OWNER/$folder already exists"
  fi

  # Step 3: Push local repo to GitHub
  (
    cd "$folder"
    git remote remove origin 2>/dev/null || true
    git remote add origin git@github.com:$GH_OWNER/$folder.git
    git push -u origin $BRANCH --force
  )

  # Step 4: Add as subtree to main monorepo (this repo)
  if git rev-parse --show-toplevel > /dev/null; then
    if [ ! -d "$folder" ]; then
      echo "Subtree prefix $folder does not exist locally, creating empty dir"
      mkdir -p "$folder"
    fi

    # Check if subtree prefix already has content
    if [ "$(ls -A $folder)" ]; then
      echo "Warning: folder $folder already has content in monorepo, skipping subtree add"
    else
      echo "Adding $folder as subtree from GitHub"
      git subtree add --prefix="$folder" "git@github.com:$GH_OWNER/$folder.git" $BRANCH
    fi
  else
    echo "Not in a git repo root, skipping subtree add"
  fi

  echo "=== Done $folder ==="
  echo
done

