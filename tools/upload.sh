#!/usr/bin/env bash
# Puts a built version onto an upload branch; the Release workflow does the rest.
#   tools/upload.sh <tag> <notes.md> <file> [<file> ...]
#   e.g. tools/upload.sh simple-v1.3.0 notes.md ProxerExportSimple.exe
# Run it in a clone of this repository (on main). Each file gets its .sha256.
set -euo pipefail
tag="$1"; notes="$2"; shift 2
git checkout -q main
git checkout -q -B "upload/$tag"
mkdir -p upload
cp "$notes" upload/notes.md
for f in "$@"; do
  name=$(basename "$f")
  cp "$f" "upload/$name"
  (cd upload && sha256sum "$name" > "$name.sha256")
done
git add upload
git commit -q -m "Upload $tag"
git push -q origin "upload/$tag"
git checkout -q main
git branch -q -D "upload/$tag"
echo "pushed upload/$tag - the Release workflow makes the release"
