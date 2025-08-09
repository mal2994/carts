find . -mindepth 2 -type d -name ".git" -exec rm -rf {} +
rm -f .gitmodules
git config -f .git/config --remove-section submodule || true
git rm --cached -r path/to/submodules || true
#git add -A
#git commit -m "Remove all nested git metadata and submodules to start fresh"

