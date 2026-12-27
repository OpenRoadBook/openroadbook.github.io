#!/bin/sh
# Adds the specification to the pages in site/. Usage: ./build.sh <folder of the specification repository>
# Needs asciidoctor.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$here/site/spec/1.0"
asciidoctor --safe-mode unsafe --failure-level WARN \
  -a webfonts! -a docinfo=shared -a docinfodir="$here/spec" -a nofooter -a sectanchors \
  -o "$here/site/spec/1.0/index.html" "$1/openroadbook-1.0.adoc"
