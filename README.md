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

<!-- libraries: generated from official.blood by `blood run -- write`, do not edit by hand. -->

### Data formats

- [csv](https://github.com/anomalyco/blood/tree/HEAD/pkg/csv) - CSV and TSV reading and writing.
- [image](https://github.com/anomalyco/blood/tree/HEAD/pkg/image) - Decodes, resizes and encodes images.
- [md](https://github.com/anomalyco/blood/tree/HEAD/pkg/md) - Renders Markdown to HTML or terminal text.
- [toml](https://github.com/anomalyco/blood/tree/HEAD/pkg/toml) - Parses, edits and formats TOML, keeping comments.
- [xml](https://github.com/anomalyco/blood/tree/HEAD/pkg/xml) - Scans XML 1.0 a chunk at a time.
- [yaml](https://github.com/anomalyco/blood/tree/HEAD/pkg/yaml) - Parses and writes YAML.
- [zip](https://github.com/anomalyco/blood/tree/HEAD/pkg/zip) - Reads and writes ZIP archives.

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
- [tls](https://github.com/anomalyco/blood/tree/HEAD/pkg/tls) - TLS 1.3 and certificate checks, unaudited.

### Observability

- [log](https://github.com/anomalyco/blood/tree/HEAD/pkg/log) - Structured logs to stderr, files or memory.
- [metrics](https://github.com/anomalyco/blood/tree/HEAD/pkg/metrics) - Prometheus counters, gauges and histograms, at an early stage.
- [otel](https://github.com/anomalyco/blood/tree/HEAD/pkg/otel) - OpenTelemetry tracing, at an early stage.

### Text and search

- [diff](https://github.com/anomalyco/blood/tree/HEAD/pkg/diff) - Diffs, patches and three-way merges.
- [fuzzy](https://github.com/anomalyco/blood/tree/HEAD/pkg/fuzzy) - Scored fuzzy matching for pickers.
- [regex](https://github.com/anomalyco/blood/tree/HEAD/pkg/regex) - Regular expressions.

### User interfaces

- [tui](https://github.com/anomalyco/blood/tree/HEAD/pkg/tui) - Terminal user interfaces.
- [ui](https://github.com/anomalyco/blood/tree/HEAD/pkg/ui) - Native windows drawn on the GPU.

<!-- end of libraries -->

## Applications

Programs written in Blood by [Anomaly](https://anoma.ly), the makers of the language.

<!-- applications: generated from official.blood by `blood run -- write`, do not edit by hand. -->

- [bbat](https://github.com/anomalyco/blood/tree/HEAD/apps/bbat) - Prints files with syntax highlighting and Git change marks.
- [bdiff](https://github.com/anomalyco/blood/tree/HEAD/apps/bdiff) - Compares files and applies unified patches.
- [bdu](https://github.com/anomalyco/blood/tree/HEAD/apps/bdu) - Disk usage analyzer, interactive or scriptable.
- [bfd](https://github.com/anomalyco/blood/tree/HEAD/apps/bfd) - File finder compatible with `fd`.
- [bfzf](https://github.com/anomalyco/blood/tree/HEAD/apps/bfzf) - Fuzzy filter for lines from standard input.
- [bgrep](https://github.com/anomalyco/blood/tree/HEAD/apps/bgrep) - Line search across directories.
- [bjq](https://github.com/anomalyco/blood/tree/HEAD/apps/bjq) - Runs jq filters over JSON.
- [bmd](https://github.com/anomalyco/blood/tree/HEAD/apps/bmd) - Markdown renderer for the terminal.
- [bsed](https://github.com/anomalyco/blood/tree/HEAD/apps/bsed) - POSIX and GNU `sed`.
- [Casket](https://github.com/anomalyco/casket) - Runs a build in a fresh native workspace, without a daemon or container.
- [Crypt](https://github.com/anomalyco/crypt) - Local-first email client for the desktop and browser.
- [Thermite](https://github.com/anomalyco/thermite) - Infrastructure as code in JavaScript or TypeScript, with a preview of each change.
- [Thorn](https://github.com/anomalyco/thorn) - Package manager and build system for command-line tools, with JavaScript recipes.

<!-- end of applications -->

## Learning

<!-- learning: generated from learning.blood by `blood run -- write`, do not edit by hand. -->

🎬 **Video:** the preview opens it.<br>
📝 **Article:** something to read.<br>
🎓 **Tutorial:** something to follow step by step.

| Preview | Resource |
|---|---|
| <a href="https://github.com/user-attachments/assets/57507bdd-90f0-4909-9957-9301376fa681"><img src="assets/thumbnails/blood-presentation-video.jpg" width="240" alt="Blood presentation video"></a> | 🎬 **[Blood presentation video](https://github.com/user-attachments/assets/57507bdd-90f0-4909-9957-9301376fa681)**<br>Official four-minute video that presents the language, its speed and its safety. |

<!-- end of learning -->

## Community projects

Made by the community, not by the Blood team. Built something in Blood? [Add it](CONTRIBUTING.md#community-projects).

<!-- community projects: generated from projects.blood by `blood run -- write`, do not edit by hand. -->

**Browse:** [AI and search](#ai-and-search) · [APIs and networking](#apis-and-networking) · [Audio and video](#audio-and-video) · [Command line](#command-line) · [Databases](#databases-1) · [Demos and experiments](#demos-and-experiments) · [Desktop apps](#desktop-apps) · [Developer tools](#developer-tools) · [Games](#games) · [GPU](#gpu) · [Markdown](#markdown) · [Utilities](#utilities)

📦 **Package:** add it to your project, with the command in its README.<br>
💻 **Program:** install it and run it.

The status is [checked every week](CONTRIBUTING.md#automated-review):

✅ **Passing:** it builds, and its tests pass.<br>
⚠️ **Failing:** the number counts the failures in a row. It is removed after five.<br>
🗄️ **Archived:** its repository is read-only. It will be removed.<br>
➖ **Not tested:** the checks cannot run it, or have not yet.

### AI and search

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bpe](https://github.com/superintelligenceco/bpe)** | [@superintelligenceco](https://github.com/superintelligenceco) | 📦 Pure-Blood tiktoken-compatible BPE tokenizer supporting cl100k_base, o200k_base, and r50k_base. | ✅ |
| **[hnsw](https://github.com/superintelligenceco/hnsw)** | [@superintelligenceco](https://github.com/superintelligenceco) | 📦 Pure-Blood SIMD-accelerated HNSW approximate nearest-neighbor vector index with SQ8 quantization. | ✅ |

### APIs and networking

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bento-blood](https://github.com/bentonow/bento-blood)** | [@bentonow](https://github.com/bentonow) | 📦 Experimental SDK for the Bento email API, to send emails, manage subscribers and track events. | ✅ |
| **[bloodrdp](https://github.com/orkuhh/bloodrdp)** | [@orkuhh](https://github.com/orkuhh) | 📦 Early Remote Desktop Protocol client library, with unaudited cryptography. | [⚠️ 1/5](https://github.com/rbobillot/awesome-blood/issues/23) |
| **[postshiba-blood](https://github.com/postshiba/postshiba-blood)** | [@postshiba](https://github.com/postshiba) | 📦 Experimental client for the PostShiba email API, with stubs to test sends offline. | ➖ |
| **[temporal-blood](https://github.com/jmeyers35/temporal-blood)** | [@jmeyers35](https://github.com/jmeyers35) | 📦 Experimental Temporal SDK that runs workflows written in Blood over gRPC. | ✅ |

### Audio and video

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[blotion](https://github.com/OxFrancesco/blotion)** | [@OxFrancesco](https://github.com/OxFrancesco) | 💻 Makes videos with code, as an unofficial port of Remotion that needs no browser or graphics card. | [⚠️ 1/5](https://github.com/rbobillot/awesome-blood/issues/24) |
| **[rebound](https://github.com/kkondaurov/rebound)** | [@kkondaurov](https://github.com/kkondaurov) | 💻 Browser synthesizer where bouncing balls pluck strings, with matching Blood and Rust engines to compare. | ✅ |

### Command line

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bless](https://github.com/hyein-cbio/bless)** | [@hyein-cbio](https://github.com/hyein-cbio) | 💻 Terminal pager for plain text and BGZF-compressed files. | ✅ |
| **[bloodground](https://github.com/praveenperera/bloodground)** | [@praveenperera](https://github.com/praveenperera) | 💻 Five small programs, including a graph auditor, a speaker diff for RTTM files and a Markdown indexer. | ✅ |
| **[btree](https://github.com/ishaan-jindal/btree)** | [@ishaan-jindal](https://github.com/ishaan-jindal) | 💻 Prints directory trees, a rewrite of GNU tree in pure Blood. | ✅ |
| **[envbro](https://github.com/nicolasLuduena/envbro)** | [@nicolasLuduena](https://github.com/nicolasLuduena) | 💻 Encrypted local vault for development keys that can inject them into commands, with unaudited cryptography. | ✅ |
| **[sennctl](https://github.com/binoverfl0w/sennctl)** | [@binoverfl0w](https://github.com/binoverfl0w) | 💻 Unofficial Linux control of Sennheiser MOMENTUM 5 headphones, from noise control to equalizer. | ✅ |

### Databases

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bson](https://github.com/infinitytmbots/bson.blood)** | [@infinitytmbots](https://github.com/infinitytmbots) | 📦 BSON and MongoDB Extended JSON. | ✅ |
| **[mongo](https://github.com/infinitytmbots/mongo.blood)** | [@infinitytmbots](https://github.com/infinitytmbots) | 📦 A MongoDB client for Blood Lang. | ✅ |

### Demos and experiments

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[first-blood](https://github.com/southpolesteve/first-blood)** | [@southpolesteve](https://github.com/southpolesteve) | 💻 Example of Blood compiled to WebAssembly and running on Cloudflare Workers, with a live demo. | [⚠️ 1/5](https://github.com/rbobillot/awesome-blood/issues/25) |
| **[mandelblood](https://github.com/fbehrens/mandelblood)** | [@fbehrens](https://github.com/fbehrens) | 💻 Deep-zoom Mandelbrot explorer for the browser, with arbitrary-precision math in WebAssembly. | ✅ |
| **[php-blood](https://github.com/artisan-build/php-blood)** | [@artisan-build](https://github.com/artisan-build) | 💻 Experiment that reproduces the PHP 8.5 value model and runs a small subset of PHP. | ✅ |

### Desktop apps

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[napkin](https://github.com/inxilpro/napkin)** | [@inxilpro](https://github.com/inxilpro) | 💻 Notepad calculator for macOS that answers math typed in plain words. | ✅ |
| **[pipedown](https://github.com/saeedvaziry/pipedown)** | [@saeedvaziry](https://github.com/saeedvaziry) | 💻 Mutes every microphone of a Mac when you squeeze the stem of your AirPods. | ✅ |
| **[senn-waybar](https://github.com/binoverfl0w/senn-waybar)** | [@binoverfl0w](https://github.com/binoverfl0w) | 💻 Unofficial Waybar module for Sennheiser MOMENTUM 5 headphones, with battery level and a control popup. | ➖ |
| **[vixen](https://github.com/adonm/vixen)** | [@adonm](https://github.com/adonm) | 💻 Minimal web browser with its own HTML, CSS and JavaScript engines. | ✅ |

### Developer tools

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[blood-flake](https://github.com/itsethandev/blood-flake)** | [@itsethandev](https://github.com/itsethandev) | 💻 Nix flake that packages the Blood compiler and standard library for x86-64 Linux. | ➖ |
| **[blood-jmeter-poc](https://github.com/QAInsights/blood-jmeter-poc)** | [@QAInsights](https://github.com/QAInsights) | 💻 Proof of concept that runs Apache JMeter load-test plans and writes JTL results. | ✅ |
| **[blood-repl](https://github.com/MoviaQ/blood-repl)** | [@MoviaQ](https://github.com/MoviaQ) | 💻 Interactive REPL for Blood that evaluates expressions, lets and top-level items through `blood run`. | ➖ |
| **[violet-blood](https://github.com/third774/violet-blood)** | [@third774](https://github.com/third774) | 📦 Experimental SDK for writing small native VioletOS apps. | [⚠️ 1/5](https://github.com/rbobillot/awesome-blood/issues/26) |

### Games

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bloodsweeper](https://github.com/luiscleto/bloodsweeper)** | [@luiscleto](https://github.com/luiscleto) | 💻 Minesweeper with a no-guess assist, playable in the browser. | ✅ |
| **[gdblood](https://github.com/Den1zzDev/gdblood)** | [@Den1zzDev](https://github.com/Den1zzDev) | 📦 Proof-of-concept GDExtension bindings that connect Blood to Godot 4.8. | ✅ |
| **[marrow](https://github.com/MarrowMC/marrow)** | [@MarrowMC](https://github.com/MarrowMC) | 💻 Minecraft mod loader that attaches to the unmodified game and runs sandboxed mods. | ➖ |

### GPU

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bgpu](https://github.com/Joseluk/bgpu)** | [@Joseluk](https://github.com/Joseluk) | 📦 Early port of the wgpu graphics API, drawing on Windows with Vulkan and Direct3D 12. | [⚠️ 1/5](https://github.com/rbobillot/awesome-blood/issues/27) |
| **[blood-kernels](https://github.com/atbender/blood-kernels)** | [@atbender](https://github.com/atbender) | 📦 Writes NVIDIA GPU kernels in Blood, inspects their PTX and launches them with the CUDA driver API. | ✅ |
| **[blood-metal](https://github.com/0xZKnw/blood-metal)** | [@0xZKnw](https://github.com/0xZKnw) | 📦 Apple Metal compute bindings for Apple Silicon, with profiling. | ➖ |

### Markdown

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[bloody-mrkdwn](https://github.com/Mvrxel/bloody-mrkdwn)** | [@Mvrxel](https://github.com/Mvrxel) | 💻 CommonMark to HTML renderer that passes all the CommonMark 0.31.2 examples. | ✅ |
| **[muninn-vault-lint](https://github.com/raythurman2386/muninn-vault-lint)** | [@raythurman2386](https://github.com/raythurman2386) | 💻 Read-only linter that finds broken wikilinks, headings and block references in a Markdown vault. | ✅ |
| **[wikilink](https://github.com/raythurman2386/blood-wikilink)** | [@raythurman2386](https://github.com/raythurman2386) | 📦 Parses Obsidian-style wikilinks, headings and block references in Markdown. | ✅ |

### Utilities

| Project | Author | What it does | Status |
|---|---|---|:---:|
| **[humanize](https://github.com/infinitytmbots/humanize.blood)** | [@infinitytmbots](https://github.com/infinitytmbots) | 📦 Formats and parses human-readable numbers, sizes and durations, and displays relative times. | ✅ |
| **[uap-blood](https://github.com/Siemko/uap-blood)** | [@Siemko](https://github.com/Siemko) | 📦 Detects browsers, operating systems and devices from user agent strings, as a port of uap-go. | ✅ |
| **[uuid](https://github.com/superintelligenceco/uuid)** | [@superintelligenceco](https://github.com/superintelligenceco) | 📦 Zero-allocation RFC 9562 UUID (v4/v5/v7), ULID, and NanoID library for Blood. | [⚠️ 1/5](https://github.com/rbobillot/awesome-blood/issues/28) |

<!-- end of community projects -->

## Contributing

Contributions are welcome. Read the [contribution guidelines](CONTRIBUTING.md) and the [code of conduct](CODE_OF_CONDUCT.md) first.

## License

[![CC0](https://licensebuttons.net/p/zero/1.0/88x31.png)](LICENSE)

The list is released under [CC0 1.0](LICENSE). Linked projects keep their own licenses.
