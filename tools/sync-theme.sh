#!/usr/bin/env bash

#Replace the theme with the one of dtdocs (darktable-org/dtdocs), where it is
#maintained. Copies the files as they are checked out there.
#
#usage: ./tools/sync-theme.sh <path to a clone of dtdocs>

set -e

THEME=themes/hugo-darktable-docs-theme

if [ ! -f "$1/$THEME/hugo.toml" ]
then
   echo "usage: $0 <path to a clone of dtdocs>" >&2
   exit 1
fi
SOURCE="$(cd "$1/$THEME"; pwd)"

#go to project root
PROJECT_ROOT="$(cd "$(dirname "$0")/.."; pwd)"
cd "$PROJECT_ROOT"

if [ "$SOURCE" = "$PROJECT_ROOT/$THEME" ]
then
   echo "$1 is this repository, not a clone of dtdocs" >&2
   exit 1
fi

rm -rf "$THEME"
cp -r "$SOURCE" "$THEME"

git status --short -- "$THEME"
