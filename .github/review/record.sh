#!/bin/bash
# Records the results of the weekly run in issues, and in branches that a maintainer merges.
# Runs with a write token, so it never touches the code of the projects.
set -euo pipefail

work=$(mktemp -d)
repo="$GITHUB_REPOSITORY"
run="$GITHUB_SERVER_URL/$repo/actions/runs/$GITHUB_RUN_ID"
compare="$GITHUB_SERVER_URL/$repo/compare"

gh api --paginate "repos/$repo/actions/runs/$GITHUB_RUN_ID/jobs?per_page=100" --jq '.jobs[]' | jq -s . > "$work/jobs.json"
gh label create project-status --repo "$repo" --force --description "Weekly checks of the community projects" --color FBCA04
gh issue list --repo "$repo" --label project-status --state open --limit 500 --json number,title,url > "$work/issues.json"

# Prints `pass`, `fail: STEP`, or `unknown` when the check itself went wrong.
result() {
  jq -r --arg name "$1" '
    [.[] | select(.name == $name)][0] as $job
    | [$job.steps[]? | select(.conclusion == "failure") | .name] as $failed
    | [$failed[] | select(IN("Read the project", "Check and test", "Use the package in a new app"))][0] as $step
    | if $step then "fail: " + $step
      elif $failed == [] and any($job.steps[]?; .name == "Check and test" and .conclusion == "success") then "pass"
      else "unknown" end' "$work/jobs.json"
}

# Prints a field of the open issue with a title.
issue() {
  jq -r --arg title "$1" --arg field "$2" '[.[] | select(.title == $title)][0][$field] // empty' "$work/issues.json"
}

body() { # name, url, problem, what happens next
  local owner=${2#https://github.com/}
  cat << END
[$1]($2) is listed in this repository, and $3.

@${owner%%/*}, this message is automatic. You can see what is checked in [Automated review]($GITHUB_SERVER_URL/$repo/blob/HEAD/CONTRIBUTING.md#automated-review). If the check is wrong about your project, say so here.

$4

This issue closes by itself when the project passes again.
END
}

# The branch that removes a project.
removal() {
  echo "remove/$(tr -c 'A-Za-z0-9\n' - <<< "$1")"
}

# Continues from the last results, even if nobody has merged them yet.
last=$(git ls-remote origin 'refs/heads/status/*' | sed 's|.*refs/heads/||' | sort -t / -k 2 -n | tail -n 1)
if [ -n "$last" ]; then
  git fetch --quiet --depth 1 origin "$last"
  git show FETCH_HEAD:status.blood > status.blood
fi

blood run -- list | awk -F '\t' '{ print $1 "\t" $3 "\t" ($5 == "" ? "-" : "skip") }' > "$work/projects.tsv"
while IFS=$'\t' read -r name url skip; do
  result=$(result "$name")
  if [ "$skip" = skip ]; then result=pass; fi # The README shows it as not tested.
  if [[ "$url" == https://github.com/* ]] &&
    [ "$(gh api "repos/${url#https://github.com/}" --jq .archived < /dev/null || echo unknown)" = true ]; then
    result=archived
  fi

  title="$name: the weekly checks fail"
  number=$(issue "$title" number)
  link=$(issue "$title" url)
  case "$result" in
    pass)
      if [ -n "$number" ]; then
        gh issue close "$number" --repo "$repo" --comment "It passes again: $run" < /dev/null
        link=
        git push --quiet origin --delete "$(removal "$name")" 2> /dev/null || true
      fi
      ;;
    fail:* | archived)
      if [ -z "$link" ]; then
        if [ "$result" = archived ]; then
          body "$name" "$url" "its repository is now archived" "Archived projects are removed from the list." > "$work/body.md"
        else
          log=$(jq -r --arg name "$name" '[.[] | select(.name == $name)][0].html_url' "$work/jobs.json")
          body "$name" "$url" "the step \"${result#fail: }\" of its weekly check fails" \
            "See the [log]($log). After five failed weekly checks in a row, the project is removed from the list." > "$work/body.md"
        fi
        link=$(gh issue create --repo "$repo" --title "$title" --label project-status --body-file "$work/body.md" < /dev/null)
      fi
      ;;
  esac
  echo "$name: $result $link"
  printf '%s\t%s\t%s\n' "$url" "${result%%:*}" "$link" >> "$work/results.tsv"
done < "$work/projects.tsv"

blood run -- record "$work/results.tsv" "$BLOOD_VERSION"
blood run -- write
blood run
blood run -- overdue > "$work/overdue.tsv"

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
base=$(git rev-parse HEAD)

# The workflow cannot open pull requests, and checks would not run on them: a maintainer opens them with a link.
if ! git diff --quiet; then
  branch="status/$GITHUB_RUN_ID"
  git switch --quiet --create "$branch"
  git commit --quiet -am "chore: update the status of the community projects"
  git push --quiet origin "$branch"
  if [ -n "$last" ] && [ "$last" != "$branch" ]; then git push --quiet origin --delete "$last"; fi
  title="Weekly results to merge"
  number=$(issue "$title" number)
  if [ -z "$number" ]; then
    number=$(gh issue create --repo "$repo" --title "$title" --label project-status --body "The weekly checks changed the status of some projects.")
    number=${number##*/}
  fi
  gh issue comment "$number" --repo "$repo" --body "@$GITHUB_REPOSITORY_OWNER, [open the pull request]($compare/$branch?expand=1&title=chore:+update+the+project+statuses&body=Closes+%23$number) with the results of [this run]($run). It replaces the previous one."
fi

while IFS=$'\t' read -r name url link; do
  branch=$(removal "$name")
  if [ -n "$(git ls-remote origin "refs/heads/$branch")" ]; then continue; fi
  git switch --quiet --create "$branch" "$base"
  blood run -- remove "$url" < /dev/null
  blood run -- write < /dev/null
  git commit --quiet -am "chore: remove $name"
  git push --quiet origin "$branch"
  gh issue comment "$link" --body "@$GITHUB_REPOSITORY_OWNER, this project is due for removal: [open the pull request]($compare/$branch?expand=1&body=Closes+%23${link##*/})." < /dev/null
done < "$work/overdue.tsv"
