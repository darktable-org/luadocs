#!/usr/bin/env bash

base_url="$1"

#go to project root
PROJECT_ROOT="$(cd `dirname $0`/..; pwd)"
cd "$PROJECT_ROOT"

#Difference to dtdocs: dtdocs also generates the translated files and builds
#EPUB and PDF. The Lua documentation is English only and has no EPUB or PDF,
#so only the HTML is built here.

echo "=== Build HTML"
./tools/build-html.sh "$base_url"
