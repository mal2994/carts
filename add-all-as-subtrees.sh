#!/bin/bash
set -e

# List of folders you want to add as subtrees:
folders=(
  rob-resizespritesheet
  roro-jelpi
  roro-starlit
  pico-gpio-test
  pico-test
  pico-test-sample
  pico8-emmylua-definitions
#  private
  rob-elmarch
  rxi-flux
  rxi-inspect
  rxi-lume
  rxi-shash
  rxi-tick
  z8lua
)

for dir in "${folders[@]}"; do
  if [ -d "$dir/.git" ]; then
    echo "Adding $dir as a subtree..."
    git subtree add --prefix="$dir" "$dir" main || {
      echo "Subtree add failed for $dir, trying subtree merge..."
      git subtree merge --prefix="$dir" "$dir" main
    }
  else
    echo "Skipping $dir (no .git found)"
  fi
done

