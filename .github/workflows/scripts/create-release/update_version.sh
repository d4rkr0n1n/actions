#!/bin/bash
git fetch --tags
git tag --sort=committerdate
git tag $(python .github/workflows/scripts/create-release/get_next_version.py $(git tag --sort=committerdate | tail -n 1))
git config user.name "github-actions[bot]"
git config user.email "github-actions[bot]@users.noreply.github.com"
git push origin --tags
echo "version=$(git tag --sort=committerdate | tail -n 1)" >> $GITHUB_OUTPUT