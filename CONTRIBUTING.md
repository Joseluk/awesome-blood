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

Projects and learning resources are listed in Blood files, as described below. The other sections of `README.md`, such as "Editor support", are written by hand, with one entry per line in alphabetical order:

```markdown
- [Name](https://example.com) - What it does, in one sentence.
```

- Start the description with a capital letter and end it with a period.
- Describe what it does, without marketing words.
- Do not add a link that is already listed.
- When you add the first entry to an empty section, remove its "listed yet" sentence.
- New sections need at least one entry and a line in the table of contents.

### Official projects

Libraries and applications made by Anomaly are listed in [official.blood](official.blood), and their sections in `README.md` are generated from it. Add an `Official` entry to `applications`, or to the group of `libraries` that fits, then run `blood run -- write` and commit both files.

### Learning resources

Videos, articles and tutorials are listed in [learning.blood](learning.blood):

```blood
Resource {
    title: "Title"
    url: "https://example.com/video"
    kind: .Video
    about: "What it covers, in one sentence."
    thumbnail: .Some("title.jpg")
},
```

- The kind is `.Video`, `.Article` or `.Tutorial`. The README shows its emoji.
- Link to videos: video files are not accepted in this repository, GIFs included.
- A video needs a thumbnail, and other kinds can have one. Add the image to `assets/thumbnails`, as a `.jpg`, `.png` or `.webp` file of up to 200 KB, about 640 pixels wide. Use a frame of the video or its official cover, and only if you may share it.

Then run `blood run -- write`, and commit the files.

### Community projects

Third-party projects never go in the official sections. They are listed in [projects.blood](projects.blood), grouped by topic, and the tables in `README.md` are generated from it. Add yours to the topic that fits:

```blood
Project {
    name: "name"
    url: "https://github.com/owner/name"
    kind: .Package
    about: "What it does, in one sentence."
},
```

Then run `blood run -- write` to update `README.md`, and commit both files.

- The kind is `.Package` for code that people add to their project, or `.Program` for something they install and run.
- The name must be unique in the community projects. If it is taken, use `owner/name`.
- The author comes from the GitHub address. For a project hosted elsewhere, add `author: .Some("[Name](https://their.page)")`.
- Pick the topic by what the project is for, not by its kind. Use an existing topic if one fits. If none does, add one with a short, general name that other projects could share, and an `emoji` that no other topic uses.
- The order does not matter: the README is sorted for you.
- If the package is not at the root of its repository, add its folder: `path: .Some("pkg/name")`. Packages of the same repository are separate projects, each with its own `path`, and the README links to their folders.

#### Automated review

People come to this list to play with Blood projects, so what they find must work. That is why these checks are quite opinionated. They are not a security audit.

The `Projects` workflow reviews every community project that a pull request adds or changes, and all of them each Monday. In a Linux container:

- The repository has a README and a `package.blood` or `workspace.blood`.
- `blood check` passes. `blood test` finds at least one test, and all of them pass without network access.
- A package also compiles as a dependency of a new, empty app.
- Each package in `examples/` runs without an error. This one is only a warning, as many examples need a server, a GPU or arguments.

Until Blood is stable, each new version can break existing code. So the Blood version depends on the kind of project:

- **A package** must work with the latest version that this list uses, now 0.0.23, because people add it to new projects.
- **A program** is tested with its own version: the `toolchain` of its `package.blood` or `workspace.blood`, or else the version in its `package.lock`. Without either, it is tested like a package.

A new project must pass before it is merged. Its status appears a few minutes after the merge, once the workflow has tested it again on `main`. Then the weekly run updates the "Status" column:

| Status | Meaning | What happens |
|---|---|---|
| ✅ | It passes. | |
| ⚠️ | It fails. | An issue mentions the author, and its title counts the failures in a row. After five failures in a row, a maintainer removes the project. |
| 🗄️ | Its repository is archived. | A maintainer removes the project. |
| ➖ | It is not tested: its `skip` says why. Or its first results are not recorded yet. | |

A success resets the count and closes the issue. A new Blood version in this list also resets the counts. A failed download is not counted. A removed project can come back with a new pull request.

Maintainers: twice a day, the `Blood` workflow looks for a new Blood version, and opens a pull request that tests the whole list with it. Merge it to move the list to that version, or close it to skip the version.

Maintainers: the weekly run merges the new statuses itself. To remove a project, it posts a link in the issue of the project, which opens the pull request. A run started by a merge or by hand updates the statuses, but does not add to the count.

If your project cannot be tested this way, say why with `skip: .Some("Needs macOS.")`. A maintainer then tries it by hand. Do not use it to hide a failure.

Blood has no coverage tool yet, so test coverage is not measured.

## Pull requests

1. Fork the repository and create a branch.
2. Add one resource per pull request.
3. Run `blood run` from the root of the repository to check the list. It needs [Blood](https://github.com/anomalyco/blood#readme) 0.0.23. If you cannot install it, say so in the pull request: a maintainer will update `README.md` for you.
4. Open the pull request with a title such as `Add bfoo`, and say why it belongs here.

To report a dead or outdated link, open an issue.

By contributing, you agree to release your contribution under [CC0 1.0](LICENSE).
