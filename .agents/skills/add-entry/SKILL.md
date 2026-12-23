---
name: add-entry
description: Add a library, tool, application or learning resource to the awesome-blood list and prepare its pull request. Use when asked to add, list or submit something.
---

# Add an entry

1. **Check it is not listed:** search `README.md` for the URL and the name, and search open pull requests with `gh pr list --search "<name>"`.
2. **Verify it:** open the link, read the README and the latest commits. Apply "What belongs here" in `CONTRIBUTING.md`. If it does not qualify, stop and say why.
3. **Write the entry** in the matching section, in alphabetical order:
   `- [Name](https://url) - What it does, in one sentence.`
   Base the sentence on what you read, without marketing words.
   Third-party projects go under "Community projects" instead, as a table row in the topic that fits. Follow "Community projects" in `CONTRIBUTING.md` for the row, the type and new topics. If you add a topic, tell the user why no existing one fits.
4. If the section was empty, remove its "listed yet" sentence.
5. **Validate:** `python3 scripts/check_list.py`, then check the new link loads.
6. **Prepare the pull request:** branch `add/<name>`, commit `feat: add <name>`, and fill in `.github/pull_request_template.md`. State the Blood version only if you know it was tried.
7. **Ask the user** before pushing and opening it.
