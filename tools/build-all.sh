#!/usr/bin/env bash

base_url="$1"

#go to project root
PROJECT_ROOT="$(cd `dirname $0`/..; pwd)"
cd "$PROJECT_ROOT"

#Difference to dtdocs: dtdocs wraps each step in run_part (log groups for
#GitHub Actions), generates the translated files and builds EPUB and PDF.
#The Lua documentation is English only and has no EPUB or PDF, so only the
#theme assets and the HTML are built here.

#install theme assets (bootstrap, jquery, ...) exactly as pinned in package-lock.json
(cd themes/hugo-darktable-docs-theme/assets && npm ci --ignore-scripts --no-audit --no-fund)

#build html site
./tools/build-html.sh "$base_url"
