#!/bin/bash
# Reviews one community project, inside the container of the Projects workflow.
# Only `download` and `fetch` have network access: they run nothing from the project.
#
# A package is tested with BLOOD_VERSION, because people add it to new projects. A program
# is tested with its own version, which `fetch` installs.
#
# KIND, URL and DIR (the folder of the package) come from projects.blood.
set -euo pipefail

root="$HOME/project"
project="$root/${DIR:-.}"
app="$HOME/reviewapp"
version=$(cat "$HOME/version" 2> /dev/null || echo "$BLOOD_VERSION")
PATH="$HOME/.blood/toolchains/v$version:$PATH"

fail() {
  echo "error: $*" >&2
  exit 1
}

download() {
  git clone --quiet --depth 1 --recurse-submodules --shallow-submodules -- "$URL" "$root"
}

# Prints the Blood version of a program: its `toolchain`, or else the one in its lock file.
# There, the packages that come with Blood have its version.
own_version() {
  local number='[0-9]+\.[0-9]+\.[0-9]+' found
  found=$(cat "$project/package.blood" "$project/workspace.blood" "$root/workspace.blood" "$root/package.blood" 2> /dev/null |
    sed -nE "s/^([^\/]*[ {,])?toolchain: *\"($number)\".*$/\2/p" | head -n 1) || true
  if [ -z "$found" ]; then
    found=$(cat "$project/package.lock" "$root/package.lock" 2> /dev/null |
      awk '/LockedDep/ { blood = 0 } /url: "https:\/\/github.com\/anomalyco\/blood(\.git)?"/ { blood = 1 } blood && /ref:/' |
      sed -nE "s/^.*refs\/tags\/v($number)\".*$/\1/p" | sort -V | tail -n 1) || true
  fi
  echo "${found:-$BLOOD_VERSION}"
}

use_own_version() {
  version=$(own_version)
  if [ "$version" != "$BLOOD_VERSION" ]; then
    blood toolchain install "$version" || { sleep 10 && blood toolchain install "$version"; } ||
      fail "Blood $version, which the project asks for, cannot be installed"
    PATH="$HOME/.blood/toolchains/v$version:$PATH"
  fi
  echo "$version" > "$HOME/version"
}

fetch() {
  [ -n "$(find "$root" -maxdepth 1 -iname 'readme*')" ] || fail "the repository has no README"
  cd "$project"
  [ -f package.blood ] || [ -f workspace.blood ] ||
    fail "no package.blood or workspace.blood in '${DIR:-/}': set 'path' in projects.blood"
  if [ "$KIND" = program ]; then use_own_version; fi
  echo "Testing with $(blood --version)"
  # Projects without dependencies often have no lock file.
  blood pkg fetch || blood pkg lock || { sleep 10 && blood pkg lock; }
  if [ "$KIND" = package ]; then new_app; fi
}

# Prints the name in the package.blood of a folder.
package_name() {
  sed -nE 's/^(.*[ {])?name: *"([^"]+)".*$/\2/p' "$1/package.blood" | head -n 1
}

# Makes an empty app that depends on the package. The app allows everything, so
# that the review is about the package and not about its permissions.
new_app() {
  [ -f package.blood ] || fail "no package.blood in '${DIR:-/}': set 'path' in projects.blood"
  local name rev source reply dep grants status=0
  local caps=Clock,Db,Env,Fs,Net,Process,Random,Scheduler,Stdio,Tty
  name=$(package_name .)
  rev=$(git rev-parse HEAD)
  source="${URL#https://github.com/}"
  blood new "$app" > /dev/null
  cd "$app"
  reply=$(blood pkg add "github:${source%/}@$rev" --name="$name" ${DIR:+--path="$DIR"} --caps="$caps" --allow-ffi --json) || status=$?
  if [ "$status" = 3 ]; then
    # The reply has the lines to add, but not the package itself if only its dependencies need permissions.
    dep="Dep { name: \"$name\", source: .Git { url: \"${URL%/}\", rev: \"$rev\"${DIR:+, path: \"$DIR\"} }, caps: [.${caps//,/, .}], allow_ffi: true }"
    dep=$(jq -r --arg dep "$dep" '[.required[] | select(.direct) | .snippet][0] // $dep' <<< "$reply")
    grants=$(jq -r '.required[] | select(.direct | not) | .snippet' <<< "$reply")
    printf 'Package {\n    name: "reviewapp"\n    deps: [%s]\n    grants: [\n%s\n    ]\n}\n' "$dep" "$grants" > package.blood
    blood pkg lock
  elif [ "$status" != 0 ]; then
    fail "blood pkg add: $(jq -r .error <<< "$reply")"
  fi
}

# `blood test` fails when there are no tests.
run_tests() {
  if [ -n "$DIR" ] && [ -f "$root/workspace.blood" ]; then
    cd "$root"
    blood check "$DIR"
    blood test "$DIR"
  else
    cd "$project"
    blood check
    blood test
  fi
}

# `blood check` also checks all the code of the package.
use() {
  cd "$app"
  blood check
}

# Runs each examples/NAME that is a package. One that is still running after a minute is fine.
examples() {
  local failed=0 found=0 manifest dir status entry
  for manifest in "$root"/examples/*/package.blood; do
    [ -f "$manifest" ] || continue
    found=1
    dir=$(dirname "$manifest")
    echo "== ${dir#"$root"/}"
    cd "$dir"
    entry=
    grep -q 'entry:' package.blood || entry="$(package_name .).main"
    status=0
    timeout --kill-after=5 60 blood run ${entry:+"$entry"} < /dev/null || status=$?
    if [ "$status" != 0 ] && [ "$status" != 124 ]; then
      echo "error: exit code $status"
      failed=1
    fi
  done
  if [ "$found" = 0 ]; then echo "No examples."; fi
  return "$failed"
}

case "${1:-}" in
  download | fetch | use | examples) "$1" ;;
  test) run_tests ;;
  *) fail "usage: review download|fetch|test|use|examples" ;;
esac
