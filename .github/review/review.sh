#!/bin/bash
# Reviews one community project, inside the container of the Projects workflow.
# Only `fetch` has network access: it downloads, and runs nothing from the project.
#
# KIND, URL and DIR (the folder of the package) come from projects.blood.
set -euo pipefail

root="$HOME/project"
project="$root/${DIR:-.}"
app="$HOME/app"

fail() {
  echo "error: $*" >&2
  exit 1
}

fetch() {
  git clone --quiet --depth 1 -- "$URL" "$root"
  [ -n "$(find "$root" -maxdepth 1 -iname 'readme*')" ] || fail "the repository has no README"
  cd "$project"
  [ -f package.blood ] || [ -f workspace.blood ] ||
    fail "no package.blood or workspace.blood in '${DIR:-/}': set 'path' in projects.blood"
  # Projects without dependencies often have no lock file.
  blood pkg fetch || blood pkg lock
  if [ "$KIND" = package ]; then new_app; fi
}

# Makes an empty app that depends on the package, with every permission it asks for.
new_app() {
  [ -f package.blood ] || fail "no package.blood in '${DIR:-/}': set 'path' in projects.blood"
  local name rev source dep reply status=0
  name=$(sed -nE 's/^.*\bname: *"([^"]+)".*$/\1/p' package.blood | head -n 1)
  rev=$(git rev-parse HEAD)
  source="github:${URL#https://github.com/}"
  blood new "$app" > /dev/null
  cd "$app"
  reply=$(blood pkg add "${source%/}@$rev" --name="$name" ${DIR:+--path="$DIR"} --json) || status=$?
  if [ "$status" = 3 ]; then
    # The reply has the lines to add, but not the package itself if only its dependencies need permissions.
    dep="Dep { name: \"$name\", source: .Git { url: \"${URL%/}\", rev: \"$rev\"${DIR:+, path: \"$DIR\"} } }"
    jq -r --arg dep "$dep" '
      ([.required[] | select(.direct) | .snippet] | if . == [] then [$dep] else . end) as $deps
      | [.required[] | select(.direct | not) | .snippet] as $grants
      | "Package {\n    name: \"app\"\n    entry: \"app.main\"\n    deps: [", $deps[], "    ]\n    grants: [", $grants[], "    ]\n}"
    ' <<< "$reply" > package.blood
    cat package.blood
    blood pkg lock
  elif [ "$status" != 0 ]; then
    fail "blood pkg add: $reply"
  fi
}

# `blood test` fails when there are no tests.
run_tests() {
  cd "$project"
  blood check
  blood test
}

# `blood check` also checks all the code of the package.
use() {
  cd "$app"
  blood check
}

# Runs each examples/NAME that is a package. One that is still running after a minute is fine.
examples() {
  local failed=0 found=0 manifest dir status
  for manifest in "$root"/examples/*/package.blood; do
    [ -f "$manifest" ] || continue
    found=1
    dir=$(dirname "$manifest")
    echo "== ${dir#"$root"/}"
    cd "$dir"
    status=0
    timeout --kill-after=5 60 blood run < /dev/null || status=$?
    if [ "$status" != 0 ] && [ "$status" != 124 ]; then
      echo "error: exit code $status"
      failed=1
    fi
  done
  if [ "$found" = 0 ]; then echo "No examples."; fi
  return "$failed"
}

case "${1:-}" in
  fetch | use | examples) "$1" ;;
  test) run_tests ;;
  *) fail "usage: review fetch|test|use|examples" ;;
esac
