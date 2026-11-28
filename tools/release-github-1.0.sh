#!/bin/sh
# Create the public 1.0 history: one commit with the current tree, no earlier history.
# The full local history stays on archive/pre-1.0 and is never pushed.
# Usage: tools/release-github-1.0.sh "neideltern@icloud.com"
set -eu

EMAIL="${1:?Pass the commit author email}"
NAME="${GIT_RELEASE_NAME:-Oda}"

cd "$(git rev-parse --show-toplevel)"
if [ -n "$(git status --porcelain)" ]; then
  echo "Commit or stash your changes first." >&2
  exit 1
fi

git branch -f archive/pre-1.0 HEAD
git checkout --orphan release-1.0
git add -A
git -c user.name="$NAME" -c user.email="$EMAIL" commit -q -m "Priority Audio Switch 1.0"
# The new commit becomes main; the old main lives on as archive/pre-1.0.
git branch -M main
git config user.email "$EMAIL"
git config user.name "$NAME"

echo "main is now a single commit:"
git log --format='%h %an <%ae> | %cn <%ce> %s' -1
if git log -1 --format=%B | grep -qi "co-authored-by"; then
  echo "The commit message has a Co-Authored-By line." >&2
  exit 1
fi
echo
echo "Checking the commit for things that must not be public…"
if git grep -I -n -i -E "sf[ -]?symbol|sf-style|a6f6461|Oda-MAC|/Users/|Oda-PODS|Oda-MINI" HEAD -- . ':!tools/release-github-1.0.sh'; then
  echo "Found the matches above: fix them before pushing." >&2
  exit 1
fi
echo "Clean. Next: create the GitHub repository, then"
echo "  git remote add origin <url> && git push -u origin main"
echo "  (or VS Code: Source Control → Publish Branch)"
