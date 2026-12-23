# Contributing

Thanks for helping to make this list better.

## What belongs here

- It is about Blood: written in it, or useful to people writing it.
- It is public, and it has a README that says what it does and how to use it.
- It works with a recent Blood release. Blood breaks compatibility often, so say which version you tried.
- You have read or used it. Your own projects are welcome: say that they are yours.

Placeholders, abandoned projects and advertising are not accepted.

## Coding agents

Agents are welcome to help. They follow [AGENTS.md](AGENTS.md), and you stay responsible for what you submit: read it before opening the pull request.

## Format

One entry per line, in the matching section, in alphabetical order:

```markdown
- [Name](https://example.com) - What it does, in one sentence.
```

- Start the description with a capital letter and end it with a period.
- Describe what it does, without marketing words.
- Do not add a link that is already listed.
- When you add the first entry to an empty section, remove its "listed yet" sentence.
- New sections need at least one entry and a line in the table of contents.

### Community projects

Third-party projects go under "Community projects", never in the official sections. They are grouped by topic, with one table row per project, in alphabetical order:

```markdown
| **[name](https://github.com/owner/name)** | [@owner](https://github.com/owner) | 📦 What it does, in one sentence. |
```

- The author is the user or organization that owns the repository, with a link to their profile.
- Start the description with the type: 📦 for a package that people add to their project, or 💻 for a program that they install and run.
- Pick the topic by what the project is for, not by its type. Use an existing topic if one fits.
- If none fits, add a topic with a short, general name that other projects could share. Keep topics in alphabetical order and add the new one to the "Browse" line.

## Pull requests

1. Fork the repository and create a branch.
2. Add one resource per pull request.
3. Run `blood run checker/main.blood` from the root of the repository. The checker is written in Blood too: [install Blood](https://github.com/anomalyco/blood#readme) 0.0.19 first. If you cannot, say so in the pull request: the `Lint` workflow runs it as well.
4. Open the pull request with a title such as `Add bfoo`, and say why it belongs here.

To report a dead or outdated link, open an issue.

By contributing, you agree to release your contribution under [CC0 1.0](LICENSE).
