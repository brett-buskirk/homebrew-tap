# homebrew-tap

A [Homebrew](https://brew.sh) tap for Brett Buskirk's command-line tools.

## Install

```sh
brew install brett-buskirk/tap/vegtam
```

That taps this repo and installs the formula in one step. Or tap once, then install by short name:

```sh
brew tap brett-buskirk/tap
brew install vegtam
```

## Available formulae

| Formula | Description |
|---------|-------------|
| [`vegtam`](Formula/vegtam.rb) | The wanderer — a pocket CLI for whatever repo you're standing in. → [repo](https://github.com/brett-buskirk/vegtam) |

## How this tap works

Each tool lives in its **own** repository and cuts its own releases; the formulae here are just
recipes that point at those release tarballs (URL + `sha256`) and install the binary. Adding a tool
is a new `Formula/<tool>.rb`; nothing is vendored here.

Formula version bumps are automated: each tool's release workflow opens a pull request here updating
its formula's `url` and `sha256`.
