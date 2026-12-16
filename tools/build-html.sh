#!/usr/bin/env bash

base_url="$1"

#go to project root
PROJECT_ROOT="$(cd `dirname $0`/..; pwd)"
cd "$PROJECT_ROOT"

OUTPUT=html
HUGO_DIR="$PROJECT_ROOT/public"
HUGO_CONFIG="$PROJECT_ROOT/config.yaml"

rm -r "$HUGO_DIR"
mkdir -p "$HUGO_DIR"

#Difference to dtdocs: dtdocs reads the file disable-languages and passes it
#to Hugo as HUGO_DISABLELANGUAGES. The Lua documentation has only English,
#so there is nothing to disable.
if [ -z "$base_url" ]
then
   hugo --config "$HUGO_CONFIG" -d "$HUGO_DIR"
else
   hugo --config "$HUGO_CONFIG" -d "$HUGO_DIR" -b "$base_url"
fi
