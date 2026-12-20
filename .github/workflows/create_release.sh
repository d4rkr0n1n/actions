#!/bin/bash
if gh release view "$VERSION" > /dev/null 2>&1; then
  echo "Release $VERSION already exists"
  exit 0
fi
gh release create "$VERSION" --verify-tag --title "Release $VERSION" --generate-notes --latest
