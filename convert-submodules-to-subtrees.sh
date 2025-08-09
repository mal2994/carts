#!/bin/bash
set -e  # exit if any command fails

# Make sure we're at the root of the monorepo
if [ ! -f .gitmodules ]; then
    echo "No .gitmodules found. Run this script from the root of your monorepo."
    exit 1
fi

# Backup .gitmodules just in case
cp .gitmodules .gitmodules.bak

# Read submodule paths from .gitmodules
submodules=$(git config --file .gitmodules --get-regexp path | awk '{print $2}')

for submodule_path in $submodules; do
    echo "=== Processing submodule: $submodule_path ==="

    # Get the submodule's URL (local path in your case)
    submodule_url=$(git config --file .gitmodules --get "submodule.${submodule_path}.url")
    echo "    Local repo path: $submodule_url"

    # Deinit and remove submodule
    git submodule deinit -f "$submodule_path" || true
    rm -rf ".git/modules/$submodule_path" || true
    git rm -f "$submodule_path" || true

    # Commit removal so working tree is clean
    git add -A
    git commit -m "Remove submodule $submodule_path" || true

    # Add it back as a subtree
    echo "    Adding as subtree..."
    git subtree add --prefix="$submodule_path" "$submodule_url" main

    # Commit addition
    git add -A
    git commit -m "Add $submodule_path as subtree from $submodule_url" || true
done

echo "=== All submodules converted to subtrees ==="
echo "Backup of .gitmodules is at .gitmodules.bak"

