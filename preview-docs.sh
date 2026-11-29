#!/usr/bin/env bash
#
# Preview the Lorexicon docs site locally via Docker — no Ruby install needed.
# Serves docs/ with the same gem versions GitHub Pages runs (see docs/Gemfile).
#
# Usage:
#   ./preview-docs.sh             # serve at http://localhost:4000 with live reload
#   ./preview-docs.sh build       # one-off build into docs/_site, then exit
#   PORT=4001 ./preview-docs.sh    # serve on a different host port
#
# Notes:
#   - The first run compiles native gems into docs/.bundle (~1-2 min); later runs
#     reuse that cache and start quickly. Both docs/.bundle and docs/_site are
#     gitignored.
#   - The container runs as your host user, so generated files are owned by you
#     (not root) and are easy to delete.
#   - Default port 4000 may be taken by the VS Code dev container; if so, pass a
#     different PORT (e.g. PORT=4001 ./preview-docs.sh).
set -euo pipefail

REPO_NWO="Fergusware/lorexicon-support"   # tells jekyll-github-metadata which repo it is
RUBY_IMAGE="ruby:3.3"
PORT="${PORT:-4000}"

# Resolve the repo root from this script's own location, so it works from any CWD.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCS_DIR="$SCRIPT_DIR/docs"

if [ ! -f "$DOCS_DIR/Gemfile" ]; then
  echo "error: $DOCS_DIR/Gemfile not found — run this from the lorexicon-support repo." >&2
  exit 1
fi

MODE="${1:-serve}"
PORT_FLAGS=()
case "$MODE" in
  serve)
    JEKYLL_CMD="bundle exec jekyll serve --host 0.0.0.0 --livereload"
    PORT_FLAGS=(-p "${PORT}:4000" -p 35729:35729)   # site + livereload (serve only)
    echo "Serving docs at http://localhost:${PORT}  (Ctrl-C to stop)"
    ;;
  build)
    JEKYLL_CMD="bundle exec jekyll build"
    echo "Building docs into docs/_site ..."
    ;;
  *)
    echo "usage: $(basename "$0") [serve|build]" >&2
    exit 1
    ;;
esac

# Allocate an interactive TTY only when attached to a real terminal, so the
# script still works when stdin is redirected (CI, piped builds, etc.).
TTY_FLAGS=()
if [ -t 0 ] && [ -t 1 ]; then
  TTY_FLAGS=(-it)
fi

exec docker run --rm "${TTY_FLAGS[@]}" "${PORT_FLAGS[@]}" \
  --user "$(id -u):$(id -g)" \
  -e HOME=/tmp \
  -e PAGES_REPO_NWO="$REPO_NWO" \
  -e BUNDLE_PATH=/site/.bundle \
  -v "$DOCS_DIR:/site" -w /site \
  "$RUBY_IMAGE" \
  bash -c "bundle install && ${JEKYLL_CMD}"
