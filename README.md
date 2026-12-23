<div align="center">

<img src="assets/banner.svg" alt="Awesome Blood" width="880">

[![Awesome](https://awesome.re/badge.svg)](https://awesome.re)
[![PRs welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![License: CC0-1.0](https://img.shields.io/badge/license-CC0--1.0-blue.svg)](LICENSE)
[![Lint](https://github.com/rbobillot/awesome-blood/actions/workflows/lint.yml/badge.svg)](https://github.com/rbobillot/awesome-blood/actions/workflows/lint.yml)

A curated list of awesome libraries, tools and resources for [Blood](https://github.com/anomalyco/blood), a systems programming language that compiles to native code and WebAssembly.

</div>

> [!NOTE]
> This is a community list. It is not affiliated with or endorsed by the authors of Blood.

> [!WARNING]
> Blood is early pre-alpha, with no backward compatibility before 1.0. Its cryptography and TLS are unaudited: do not use them in production.

## Contents

- [Official](#official)
- [Getting started](#getting-started)
- [Editor support](#editor-support)
- [Libraries](#libraries)
- [Applications](#applications)
- [Learning](#learning)
- [Community projects](#community-projects)
- [Contributing](#contributing)

## Official

- [Blood](https://github.com/anomalyco/blood) - Compiler, standard library and first-party packages.
- [Releases](https://github.com/anomalyco/blood/releases) - Prebuilt toolchains.
- [Website](https://blood-lang.org) - Home page of the language.

## Getting started

- [Examples](https://github.com/anomalyco/blood/blob/HEAD/examples/README.md) - Starter programs, smallest first.
- [Guide](https://github.com/anomalyco/blood/blob/HEAD/docs/guide/README.md) - Language, effects, ownership, testing and more.
- [Skill for coding agents](https://github.com/anomalyco/blood/blob/HEAD/skills/blood/SKILL.md) - Condensed instructions on writing Blood.

## Editor support

- [Neovim](https://github.com/anomalyco/blood/tree/HEAD/editors/nvim) - Filetype detection and Tree-sitter setup.
- [TextMate grammar](https://github.com/anomalyco/blood/tree/HEAD/editors/textmate) - Extension for VS Code and editors built on it.
- [tree-sitter-blood](https://github.com/anomalyco/tree-sitter-blood) - Tree-sitter grammar.
- [Zed](https://github.com/anomalyco/blood/tree/HEAD/editors/zed) - Syntax highlighting extension.

## Libraries

First-party packages, added with `blood pkg add NAME`. The [full index](https://github.com/anomalyco/blood/blob/HEAD/pkg/README.md) lists more.

### Databases

- [bsqlite](https://github.com/anomalyco/blood/tree/HEAD/pkg/bsqlite) - Reads and writes SQLite 3 files.
- [kv](https://github.com/anomalyco/blood/tree/HEAD/pkg/kv) - Embedded key-value store.
- [pg](https://github.com/anomalyco/blood/tree/HEAD/pkg/pg) - PostgreSQL client.
- [redis](https://github.com/anomalyco/blood/tree/HEAD/pkg/redis) - Redis client.
- [sql](https://github.com/anomalyco/blood/tree/HEAD/pkg/sql) - One interface for SQL databases.

### Networking

- [grpc](https://github.com/anomalyco/blood/tree/HEAD/pkg/grpc) - Clients and servers for gRPC.
- [http](https://github.com/anomalyco/blood/tree/HEAD/pkg/http) - HTTP clients and servers, routing and WebSockets.
- [jsonrpc](https://github.com/anomalyco/blood/tree/HEAD/pkg/jsonrpc) - JSON-RPC 2.0 messages, clients and servers.

### Data formats

- [csv](https://github.com/anomalyco/blood/tree/HEAD/pkg/csv) - CSV and TSV reading and writing.
- [toml](https://github.com/anomalyco/blood/tree/HEAD/pkg/toml) - Parses, edits and formats TOML, keeping comments.
- [yaml](https://github.com/anomalyco/blood/tree/HEAD/pkg/yaml) - Parses and writes YAML.

### Text and search

- [diff](https://github.com/anomalyco/blood/tree/HEAD/pkg/diff) - Diffs, patches and three-way merges.
- [fuzzy](https://github.com/anomalyco/blood/tree/HEAD/pkg/fuzzy) - Scored fuzzy matching for pickers.
- [regex](https://github.com/anomalyco/blood/tree/HEAD/pkg/regex) - Regular expressions.

### User interfaces

- [tui](https://github.com/anomalyco/blood/tree/HEAD/pkg/tui) - Terminal user interfaces.
- [ui](https://github.com/anomalyco/blood/tree/HEAD/pkg/ui) - Native windows drawn on the GPU.

## Applications

Programs written in Blood, from the official repository.

- [bfd](https://github.com/anomalyco/blood/tree/HEAD/apps/bfd) - File finder compatible with `fd`.
- [bgrep](https://github.com/anomalyco/blood/tree/HEAD/apps/bgrep) - Line search across directories.
- [bjq](https://github.com/anomalyco/blood/tree/HEAD/apps/bjq) - Runs jq filters over JSON.
- [bmd](https://github.com/anomalyco/blood/tree/HEAD/apps/bmd) - Markdown renderer for the terminal.

## Learning

No articles, talks or tutorials listed yet. [Add the first one](CONTRIBUTING.md).

## Community projects

Made by the community, not by the Blood team. Built something in Blood? [Add it](CONTRIBUTING.md#community-projects).

<!-- Generated from projects.blood by `blood run -- write`: do not edit by hand. -->

**Browse:** [AI and search](#ai-and-search) · [Command line](#command-line) · [Databases](#databases-1) · [Utilities](#utilities)

📦 **Package:** add it to your project, with the command in its README.<br>
💻 **Program:** install it and run it.

### AI and search

| Project | Author | What it does |
|---|---|---|
| **[bpe](https://github.com/superintelligenceco/bpe)** | [@superintelligenceco](https://github.com/superintelligenceco) | 📦 Pure-Blood tiktoken-compatible BPE tokenizer supporting cl100k_base, o200k_base, and r50k_base. |
| **[hnsw](https://github.com/superintelligenceco/hnsw)** | [@superintelligenceco](https://github.com/superintelligenceco) | 📦 Pure-Blood SIMD-accelerated HNSW approximate nearest-neighbor vector index with SQ8 quantization. |

### Command line

| Project | Author | What it does |
|---|---|---|
| **[blood-repl](https://github.com/MoviaQ/blood-repl)** | [@MoviaQ](https://github.com/MoviaQ) | 💻 Interactive REPL for Blood that evaluates expressions, lets and top-level items through `blood run`. |
| **[btree](https://github.com/ishaan-jindal/btree)** | [@ishaan-jindal](https://github.com/ishaan-jindal) | 💻 Prints directory trees, a rewrite of GNU tree in pure Blood. |

### Databases

| Project | Author | What it does |
|---|---|---|
| **[bson](https://github.com/infinitytmbots/bson.blood)** | [@infinitytmbots](https://github.com/infinitytmbots) | 📦 BSON and MongoDB Extended JSON. |
| **[mongo](https://github.com/infinitytmbots/mongo.blood)** | [@infinitytmbots](https://github.com/infinitytmbots) | 📦 A MongoDB client for Blood Lang. |

### Utilities

| Project | Author | What it does |
|---|---|---|
| **[humanize](https://github.com/infinitytmbots/humanize.blood)** | [@infinitytmbots](https://github.com/infinitytmbots) | 📦 Formats and parses human-readable numbers, sizes and durations, and displays relative times. |
| **[uuid](https://github.com/superintelligenceco/uuid)** | [@superintelligenceco](https://github.com/superintelligenceco) | 📦 Zero-allocation RFC 9562 UUID (v4/v5/v7), ULID, and NanoID library for Blood. |

<!-- End of the generated part. -->

## Contributing

Contributions are welcome. Read the [contribution guidelines](CONTRIBUTING.md) and the [code of conduct](CODE_OF_CONDUCT.md) first.

## License

[![CC0](https://licensebuttons.net/p/zero/1.0/88x31.png)](LICENSE)

The list is released under [CC0 1.0](LICENSE). Linked projects keep their own licenses.
