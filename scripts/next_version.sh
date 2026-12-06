#!/bin/bash
# Prints the next version and the commit range to describe.
set -u

bump="${1:-auto}"
last=$(git tag --list 'v*' --sort=-v:refname | head -n 1)

if [ -z "$last" ]; then
  last=v0.0.0
  range=HEAD
else
  range="$last..HEAD"
fi

if [ "$bump" = "auto" ]; then
  if git log "$range" --pretty=format:'%s' | grep -q '^ feat'; then
   bump=minor
  else
   bump=patch
  fi
fi

IFS=. read -r major minor patch <<< "${last#v}"
if [ "$bump" = "minor" ]; then
  minor=$((minor + 1))
  patch=0
else
  patch=$((patch + 1))
fi

echo "v$major.$minor.$patch $range"
