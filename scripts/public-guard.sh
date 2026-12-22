#!/bin/sh
# Blocks content that must not go into this public repo.
#
#   scripts/public-guard.sh staged            what is about to be committed
#   scripts/public-guard.sh tree              every tracked file at HEAD
#   scripts/public-guard.sh range <rev-list>  commits (messages and diffs), e.g. origin/main..HEAD
#
# Two layers of patterns:
#   1. Generic ones, below (e-mail addresses, Netlify / Posit Connect addresses),
#      with one allowed address: the app's own demo (ADDR_ALLOW).
#   2. Private ones, one extended regex per line, in a file that is NEVER
#      versioned (a list in the repo would leak what it forbids):
#        $PUBLIC_GUARD_PATTERNS, or else .git/info/private-patterns
#      Put there the course, institution, teacher and student names, the
#      assignment address, and so on. Case-insensitive. '#' starts a comment.
#
# Exit status: 0 clean, 1 found something, 2 usage error.

set -u
mode=${1:-}
[ -n "$mode" ] && shift

GENERIC_EMAIL='[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+'
GENERIC_ADDR='[A-Za-z0-9-]+\.netlify\.app|[A-Za-z0-9-]+\.share\.connect\.posit\.cloud|connect\.posit\.cloud/[A-Za-z0-9_-]+/'
# Files where e-mail addresses are expected (package maintainers) or that are data
EMAIL_EXCLUDE=':(exclude)manifest.json'
# Allowed addresses: GitHub's no-reply and the tool's own
EMAIL_ALLOW='noreply'
# The one deployment address that may appear: this app's public demo. Exact host
# only; the generic pattern still blocks every other Posit Connect address.
ADDR_ALLOW='(^|[^A-Za-z0-9.-])ikitay-macroscopio\.share\.connect\.posit\.cloud([^A-Za-z0-9.-]|$)'

# Removes the allowed address from each line, so the generic check sees the rest
drop_allowed() {
  sed -E "s/$ADDR_ALLOW/\1\2/g"
}

priv=${PUBLIC_GUARD_PATTERNS:-$(git rev-parse --git-path info/private-patterns 2>/dev/null)}
# temp file inside .git: /tmp is not always writable (e.g. the sh that ships with Rtools)
tmp="$(git rev-parse --git-dir)/public-guard.$$"
: > "$tmp" || exit 2
trap 'rm -f "$tmp"' EXIT
if [ -n "$priv" ] && [ -f "$priv" ]; then
  grep -vE '^[[:space:]]*(#|$)' "$priv" > "$tmp"
else
  echo "public-guard: no private pattern list ($priv); only the generic checks run." >&2
fi

EMPTY_TREE=$(git hash-object -t tree /dev/null)

# Added lines of a diff, each with the file it belongs to
added() {
  awk '/^\+\+\+ /{f=substr($0,7);next} /^\+/{print f": "substr($0,2)}'
}

# $1 = diff arguments (a command), prints offending lines
scan() {
  found=0
  out=$("$@" 2>/dev/null | added)
  if [ -s "$tmp" ]; then
    hits=$(printf '%s\n' "$out" | grep -aiE -f "$tmp") && { printf '%s\n' "$hits" | sed 's/^/  [private] /'; found=1; }
  fi
  hits=$(printf '%s\n' "$out" | drop_allowed | grep -aiE "$GENERIC_ADDR") && { printf '%s\n' "$hits" | sed 's/^/  [address] /'; found=1; }
  return $found
}

scan_email() {
  out=$("$@" -- . "$EMAIL_EXCLUDE" 2>/dev/null | added)
  hits=$(printf '%s\n' "$out" | grep -aiE "$GENERIC_EMAIL" | grep -aviE "$EMAIL_ALLOW") && { printf '%s\n' "$hits" | sed 's/^/  [e-mail]  /'; return 1; }
  return 0
}

# Commit messages and author lines of a range (diffs are checked separately)
scan_messages() {
  out=$(git log --format='%an <%ae>%n%cn <%ce>%n%B' "$@" 2>/dev/null)
  bad=0
  if [ -s "$tmp" ]; then
    hits=$(printf '%s\n' "$out" | grep -aiE -f "$tmp") && { printf '%s\n' "$hits" | sed 's/^/  [private, commit message] /'; bad=1; }
  fi
  hits=$(printf '%s\n' "$out" | drop_allowed | grep -aiE "$GENERIC_EMAIL|$GENERIC_ADDR" | grep -aviE "$EMAIL_ALLOW") && { printf '%s\n' "$hits" | sed 's/^/  [commit message] /'; bad=1; }
  return $bad
}

rc=0
case $mode in
  staged)
    scan git diff --cached -U0 --no-color || rc=1
    scan_email git diff --cached -U0 --no-color || rc=1
    ;;
  tree)
    scan git diff -U0 --no-color "$EMPTY_TREE" HEAD || rc=1
    scan_email git diff -U0 --no-color "$EMPTY_TREE" HEAD || rc=1
    ;;
  range)
    [ $# -gt 0 ] || { echo "usage: $0 range <rev-list args>" >&2; exit 2; }
    scan git log -p -U0 --no-color --format= "$@" || rc=1
    scan_email git log -p -U0 --no-color --format= "$@" || rc=1
    scan_messages "$@" || rc=1
    ;;
  *) echo "usage: $0 staged | tree | range <rev-list args>" >&2; exit 2 ;;
esac

if [ $rc -ne 0 ]; then
  echo "public-guard: BLOCKED. The lines above must not go into a public repo." >&2
  echo "  Fix them (a commit that was already made needs 'git commit --amend' or a rebase;" >&2
  echo "  once it is in history it is still in history). Do not bypass with --no-verify." >&2
fi
exit $rc
