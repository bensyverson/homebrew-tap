# bensyverson/tap

Homebrew formulae for Ben Syverson's tools.

```bash
brew install bensyverson/tap/woodcase
brew install bensyverson/tap/contextfill
brew install bensyverson/tap/job
brew install bensyverson/tap/agents
brew install bensyverson/tap/sleepy
brew install bensyverson/tap/peep
brew install bensyverson/tap/bootstrap
brew install bensyverson/tap/gbcli
brew install bensyverson/tap/timetattle
brew install bensyverson/tap/ldh
brew install bensyverson/tap/wb
```

| Formula | What it is |
|---|---|
| `woodcase` | Reads, edits, renders and generates SwiftUI and React code from [Pen](https://docs.pencil.dev/for-developers/the-pen-format) `.pen` design files. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Xcode 26 or later. [Source](https://github.com/bensyverson/woodcase) |
| `contextfill` | Tells a Claude Code or OpenCode session how full its context window is. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Go. Also installs the OpenCode plugin. [Source](https://github.com/bensyverson/contextfill) |
| `job` | Plans and tracks work from the command line, built for coding agents. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Go. [Source](https://github.com/bensyverson/jobs) |
| `agents` | Keeps the instructions you give coding agents the same across all your repos. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Go. [Source](https://github.com/bensyverson/agents) |
| `sleepy` | A headless WebKit browser for agents. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Xcode 26.4 or later. [Source](https://github.com/bensyverson/sleepyhollow) |
| `peep` | Compares images and samples their pixels. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Xcode 26.4 or later. [Source](https://github.com/bensyverson/PixelPeeper) |
| `bootstrap` | Sets up a Mac and a project for working with Claude Code or OpenCode; the setup installs it here itself once Homebrew is in. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Go. [Source](https://github.com/bensyverson/bootstrap) |
| `gbcli` | A headless Game Boy emulator and build loop for agents making Game Boy games; installs RGBDS too. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere, Linux included, builds from source with Rust. [Source](https://github.com/bensyverson/gbcli) |
| `timetattle` | Reconstructs when work happened, and for whom, from the traces it leaves. macOS only. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere builds from source with Go. [Source](https://github.com/bensyverson/timetattle) |
| `ldh` | The LoadHigh toolchain: a high-level language for making Game Boy games; installs gbcli and RGBDS too. Pours a prebuilt bottle on Apple silicon (macOS 15+); elsewhere, Linux included, builds from source with Rust. [Source](https://github.com/bensyverson/loadhigh) |
| `wb` | Builds a workbench, a small language plus its editor and live views in one web page. Prebuilt binaries for macOS and Linux, arm64 and x86-64. [Source](https://github.com/bensyverson/workbench) |

## Releasing a new version

Each tool releases itself. From its checkout beside this one:

```bash
scripts/release 0.2.0        # bump, test, tag, push, update this formula, check it
scripts/release              # publish whatever the source already says
scripts/release --dry-run    # print the plan, change nothing
```

A tool whose `scripts/release.conf` says `bottle=yes` also gets a prebuilt bottle, uploaded to its GitHub release, optionally signed (`sign=`) and notarized (`notary_profile=`). One with `assets=<command>` also gets the files that command writes into `$RELEASE_ASSETS`, built from the tag and attached to the same GitHub release, with or without a bottle.

Each step is skipped when already done, so a release that stopped halfway resumes by running it again. See `scripts/release --help` for the details.

## License

MIT
