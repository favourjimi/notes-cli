#!/bin/bash
# Usage: make_notes.sh VERSION RANGE (prints the changelog)
version="$1"
range="$2"

echo "## $version"
echo ""
git log "$range" --pretty=format:'- %s (%h)'
echo ""
