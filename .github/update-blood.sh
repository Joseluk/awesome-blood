#!/bin/bash
# Opens a pull request that moves the list to the latest Blood release, and tests every
# project with it. A version whose pull request was closed is not proposed again.
set -euo pipefail

repo="$GITHUB_REPOSITORY"
current=$(.github/blood-version.sh)
latest=$(gh api repos/anomalyco/blood/releases/latest --jq .tag_name)
latest=${latest#v}
[[ "$latest" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "error: unexpected version '$latest'" >&2; exit 1; }

if [ "$(printf '%s\n' "$current" "$latest" | sort -V | tail -n 1)" = "$current" ]; then
  echo "Blood $current is the latest version."
  exit
fi

branch="blood/$latest"
if [ "$(gh pr list --repo "$repo" --head "$branch" --state all --json number --jq length)" != 0 ]; then
  echo "Blood $latest already has a pull request."
  exit
fi

sed -i "s/${current//./\\.}/$latest/g" package.blood CONTRIBUTING.md
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git switch --quiet --create "$branch"
git commit --quiet -m "ci: move to Blood $latest" package.blood CONTRIBUTING.md
# The branch is left over when an earlier run failed before it opened the pull request.
git push --quiet --force origin "$branch"

# Pull requests opened with this token do not start workflows, so start them on the branch.
# The run of `Projects` tests the whole list, and gives the check that a merge needs.
gh workflow run lint.yml --repo "$repo" --ref "$branch"
gh workflow run projects.yml --repo "$repo" --ref "$branch"

new=$(gh pr create --repo "$repo" --base main --head "$branch" --title "ci: move to Blood $latest" --body-file - << END
Moves the list and its checks from Blood $current to [$latest](https://github.com/anomalyco/blood/releases/tag/v$latest).

[The \`Projects\` run of this branch]($GITHUB_SERVER_URL/$repo/actions/workflows/projects.yml?query=branch%3A${branch/\//%2F}) tests every project with $latest. Listed projects that fail do not turn the check red: read the run to see how many break before you merge.

To skip this version, close this pull request.
END
)
echo "$new"

gh pr list --repo "$repo" --state open --json number,headRefName --jq '.[] | select(.headRefName | startswith("blood/")) | "\(.number) \(.headRefName)"' |
  while read -r number head; do
    if [ "$head" = "$branch" ]; then continue; fi
    gh pr close "$number" --repo "$repo" --delete-branch --comment "Replaced by $new." < /dev/null
  done
