---
name: add-entry
description: Add a library, tool, application or learning resource to the awesome-blood list and prepare its pull request. Use when asked to add, list or submit something.
---

# Add an entry

1. **Check it is not listed:** search `README.md`, `official.blood`, `learning.blood` and `projects.blood` for the URL and the name, and search open pull requests with `gh pr list --search "<name>"`.
2. **Verify it:** open the link, read the README and the latest commits. Apply "What belongs here" in `CONTRIBUTING.md`. If it does not qualify, stop and say why.
3. **Write the entry** in the matching section, in alphabetical order:
   `- [Name](https://url) - What it does, in one sentence.`
   Base the sentence on what you read, without marketing words.
   Libraries and applications by Anomaly go in `official.blood` instead, and third-party projects in the topic of `projects.blood` that fits. Videos, articles and tutorials go in `learning.blood`: never add a video file, and give a video a thumbnail that shows what it is about. Follow "Official projects", "Learning resources" and "Community projects" in `CONTRIBUTING.md`, then run `blood run -- write` and never edit the generated parts by hand. If you add a topic, tell the user why no existing one fits. Set `path` if the package is in a subfolder. Packages of the same repository are separate projects, each with its own `path`. Set `skip` only if CI cannot test the project, never to hide a failure, and tell the user the reason.
4. If the section was empty, remove its "listed yet" sentence.
5. **Validate:** `blood run`, then check the new link loads.
6. **Ask the user** which Blood version they tried it with and whether it is their own project, unless they already said. Do not guess, and do not take the version from the project's README. Without both answers, do not open the pull request.
7. **Prepare the pull request:** branch `add/<name>` from the latest `main`, commit `feat: add <name>`, and fill in every field of `.github/pull_request_template.md`, including the coding agent line.
8. **Get the user's approval** before pushing and opening it. If `main` changed in the meantime, rebase, keep the existing entries and validate again.
