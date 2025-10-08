#!/bin/bash
# Usage: ./push_to_github.sh YOUR_GITHUB_USERNAME YOUR_REPO_NAME
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 GITHUB_USERNAME REPO_NAME"
  exit 1
fi
USER=$1
REPO=$2
git init
git add .
git commit -m "Initial commit - Unified Team System"
gh repo create $USER/$REPO --public --source=. --remote=origin --push
echo "Pushed to https://github.com/$USER/$REPO"
