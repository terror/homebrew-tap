## homebrew-tap

[![build](https://img.shields.io/github/actions/workflow/status/terror/homebrew-tap/ci.yaml?branch=master&style=flat&labelColor=1d1d1d&color=424242&logo=GitHub%20Actions&logoColor=white&label=build)](https://github.com/terror/homebrew-tap/actions/workflows/ci.yaml)

**homebrew-tap** is my personal collection of formulae for
[homebrew](https://brew.sh/).

## Installation

You can install packages from this tap by running:

```bash
brew install terror/tap/<name>
```

You can also only add the tap which makes formulae within it available in search
results (e.g. brew search output):

```bash
brew tap terror/tap
```

**n.b.** to clone the tap via SSH you will need to use:

```bash
brew tap terror/tap git@github.com:terror/homebrew-tap.git
```

While you may search across taps, it is necessary to always use fully qualified
name (incl. the `terror/tap/` prefix) when referring to formulae in external
taps such as this one outside of search.

## Formulae

Below lists the formulae and casks installable via this tap:

| name                                                   | version | description                                             |
| ------------------------------------------------------ | ------- | ------------------------------------------------------- |
| [axil](https://github.com/terror/axil)                 | 0.2.2   | TUI for tree-sitter                                     |
| [edmv](https://github.com/terror/edmv)                 | 1.0.1   | Bulk rename files using your favorite editor            |
| [fy](https://github.com/terror/fy)                     | 0.1.0   | Embeddable lisp for Rust                                |
| [honu](https://github.com/terror/honu)                 | 0.1.2   | Back up and search your shell history with SQLite       |
| [ichor](https://github.com/terror/ichor)               | 0.1.0   | JavaScript engine written in Blood                      |
| [just-lsp](https://github.com/terror/just-lsp)         | 0.13.1  | Language server for just                                |
| [kotomori](https://github.com/terror/kotomori)         | 0.4.2   | Coding agent focused on performance and simplicity      |
| [lab](https://github.com/terror/lab)                   | 0.4.3   | Durable agent orchestrator                              |
| [mikage](https://github.com/terror/mikage)             | 0.7.0   | Native control plane for coding agents                  |
| [nagi](https://github.com/terror/nagi)                 | 0.4.1   | Native note taking application                          |
| [ocs](https://github.com/terror/ocs)                   | 0.2.0   | Session picker for opencode                             |
| [present](https://github.com/terror/present)           | 0.2.3   | Interpolate shell command output directly into markdown |
| [pulse](https://github.com/terror/pulse)               | 0.1.0   | Terminal audio spectrum visualizer                      |
| [pyproject](https://github.com/terror/pyproject)       | 0.2.1   | Linter and language server for pyproject.toml files     |
| [skeleton](https://github.com/terror/skeleton)         | 0.2.4   | Project scaffolding utility                             |
| [spymux](https://github.com/terror/spymux)             | 0.1.3   | Centralized view for all of your tmux panes             |
| [strew](https://github.com/terror/strew)               | 0.1.1   | Tool to manage your dotfiles                            |
| [swab](https://github.com/terror/swab)                 | 0.1.5   | Configurable project cleaning tool                      |
| [unclutter](https://github.com/terror/unclutter)       | 0.2.0   | Extract readable content from HTML files                |
| [val](https://github.com/terror/val)                   | 0.8.0   | Arbitrary precision calculator language                 |
| [vim-profiler](https://github.com/terror/vim-profiler) | 0.1.0   | Profile plugin startup times for Vim and Neovim         |
| [wt](https://github.com/terror/wt)                     | 0.2.0   | Simple git worktree manager                             |

## Prior Art

I was inspired to build this after trying to find an easy way to install various
projects I have via [homebrew](https://brew.sh/). I found out you could sidestep
`homebrew-core` easily via a custom 'tap' (i.e. this repository) after looking
at the tap [HashiCorp](https://github.com/hashicorp/homebrew-tap) maintains.
