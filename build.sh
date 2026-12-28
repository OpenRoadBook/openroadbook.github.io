#!/bin/sh
# Builds both working drafts and copies their schemas and examples into site/.
# Run ./build.sh <specification-checkout> with Asciidoctor installed.
set -eu
if [ "$#" -ne 1 ]; then
  printf '%s\n' 'Usage ./build.sh <specification-checkout>' >&2
  exit 2
fi
here=$(cd "$(dirname "$0")" && pwd)
source=$(cd "$1" && pwd)
# Git Bash must pass this site URL unchanged to native Asciidoctor runtimes.
export MSYS2_ARG_CONV_EXCL="schema-dir=;${MSYS2_ARG_CONV_EXCL:-}"
mkdir -p "$here/site/spec/1.0" "$here/site/itinerary/1.0" "$here/site/schemas" "$here/site/examples"
asciidoctor --safe-mode unsafe --failure-level WARN \
  -a schema-dir=/schemas -a webfonts! -a docinfo=shared -a docinfodir="$here/spec" -a nofooter -a sectanchors \
  -o "$here/site/spec/1.0/index.html" "$source/openroadbook-1.0.adoc"
asciidoctor --safe-mode unsafe --failure-level WARN \
  -a schema-dir=/schemas -a webfonts! -a docinfo=shared -a docinfodir="$here/spec" -a nofooter -a sectanchors \
  -o "$here/site/itinerary/1.0/index.html" "$source/itinerary-1.0.adoc"
# Keep the guide and the drafts in sync with their downloadable examples.
cp -R "$source/schemas/." "$here/site/schemas/"
cp -R "$source/examples/." "$here/site/examples/"
python3 "$here/render.py"
