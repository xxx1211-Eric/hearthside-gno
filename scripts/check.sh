#!/bin/sh
# Local QA: fmt + lint + test. Needs gno v1.8.1 on PATH and a gno repo
# checkout at $GNOROOT (for stdlibs + examples workspace so the
# gno.land/p/nt/testutils/v0 test dependency resolves locally).
set -eu
export GNOROOT="${GNOROOT:-/tmp/gno-src}"
cd "$(dirname "$0")/../realm"
gno fmt -w ./...
gno lint -root-dir "$GNOROOT" ./...
DEST="$GNOROOT/examples/gno.land/r/g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd/hearthside"
rm -rf "$DEST"; mkdir -p "$DEST"; cp *.gno gnomod.toml "$DEST/"
cd "$GNOROOT/examples"
gno test -v -root-dir "$GNOROOT" ./gno.land/r/g1hg5q4xfqpwvupz77mu9f3udx82wrkrmvqkurgd/hearthside
