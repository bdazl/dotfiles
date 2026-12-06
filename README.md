# Jacob's dotfiles
This is a collection of my personal dotfiles. I have machines running various flavors of Linux, MacOS and Win/WSL
and I try to make all settings agnostic to the underlying OS. Configuration files live under [etc/](etc).

Automation agent guidance lives in [AGENTS.md](AGENTS.md). Claude Code instructions are in [CLAUDE.md](CLAUDE.md).

## Prerequisites

> [!NOTE]
> The self-contained tool [Dotbot](https://github.com/anishathalye/dotbot) is used, linked as a submodule to this repo.

### Linux and in general:
* Shell of choice
* [Python](https://www.python.org/)

### Windows
* [PowerShell](https://learn.microsoft.com/en-us/powershell/)

### Mac
* [Homebrew](https://brew.sh/)

## Installation
> [!WARNING]
> Do not install a strangers dotfiles onto your computer.

Main installation:
* `[./install](install)` to symlink all the static and generated content into your home folder

## Scripts
* [install](install): ensure git submodules are initialized and link all configuration files to `$HOME`
* [bootstrap](bootstrap): creates `local/gitconfig` from template if missing
* [update](update): update git submodules to latest commits

## Symlinks
Dotbot uses `etc/install.yml` to define which files are symlinked into `$HOME`.
All symlinked files come from `etc/`. Platform-specific manifests are applied via `etc/install.mac.extra.yml` (Darwin) and `etc/install.win.yml` (Windows/WSL). Machine-local overrides live in `local/` (not tracked).

## Understanding workflows

Claude Code commands and Codex skills provide equivalent read-only workflows:

| Claude Code | Codex | Purpose |
|-------------|-------|---------|
| `/explain` | `$explain` | Explain how and why code or a change works |
| `/quiz` | `$quiz` | Check understanding interactively |
| `/systems` | `$systems` | Map parts, responsibilities, boundaries, and dependencies |

`./install` links Claude commands individually and Codex skill directories,
plus their shared instructions, into the respective home directories. Restart
or reload the host session after installation if needed for discovery.

Systems examples (replace `/systems` with `$systems` in Codex):

- `/systems`: explore the system affected by the current branch relative to
  its detected base's merge base, including staged, unstaged, and relevant
  untracked changes. An empty selected change is reported and stops analysis.
- `/systems authentication`: explore that subsystem in the current implementation.
- `/systems --all`: explore the entire current system independently of the diff.
- `/systems --deep --render tui`: investigate further layers with terminal output.
- `/systems --working authentication --render web`: focus on authentication in
  uncommitted changes and their architectural context, with web presentation.

All shared Git selectors (`--working`, `--staged`, `--commit <rev>`,
`--range <a>..<b>`, `--base <ref>`) are supported. `--all` conflicts with a
change selector or topic. Rendering defaults to `auto`; `tui` needs no browser,
and `web` prefers native visualization with self-contained temporary local
HTML as fallback. Remote publication requires separate approval. Analysis
preserves repository and remote state; temporary presentations stay outside
the repository.

Target and evidence rules live in [understanding-scope.md](etc/agents/understanding-scope.md);
structural modeling and rendering rules live in [systems-model.md](etc/agents/systems-model.md).

## Planning workflows

| Claude Code | Codex | Purpose |
|-------------|-------|---------|
| `/work` | `$work` | Explore, ask the load-bearing questions, then plan |
| `/epistemic-planning` | `$epistemic-planning` | Experimental: develop a traceable problem model before committing to a plan |

`/epistemic-planning` treats planning as forming knowledge. It keeps the
original request as an immutable root, separates what was expressed,
observed, inferred, assumed, and decided, explores alternative assumption
worlds only where the uncertainty is consequential, and derives a plan
once the problem is understood well enough. It authorises inquiry, not
implementation. For example:

- `/epistemic-planning Build a periodic job that collects provider data and performs relevant updates`
- Mid-inquiry, in plain language: "challenge that assumption", "keep both
  open", "show what we understand", "derive an implementation plan".

The operational rules live in
[inquiry.md](etc/agents/epistemic-planning/inquiry.md). The ideas behind
them, worked examples, and a method for evaluating the workflow against
conventional planning are in [concepts.md](etc/agents/epistemic-planning/concepts.md),
[examples.md](etc/agents/epistemic-planning/examples.md), and
[evaluation.md](etc/agents/epistemic-planning/evaluation.md).

## Writing workflows

| Claude Code | Codex | Purpose |
|-------------|-------|---------|
| `/prose` | `$prose` | Diagnose and revise unnatural prose, and leave good prose alone |

`/prose` is an editor for language rather than content. It explains why a
passage distracts the reader, rebuilds the thought in natural prose, and
checks that the revision keeps every claim, condition and guarantee of the
original. It does not verify facts or restructure documents. For example:

- `/prose docs/architecture.md` — diagnose and revise in place.
- `/prose --review docs/` — diagnose and propose revisions only.
- `/prose --working` — review the prose in uncommitted changes, with the
  same Git selectors as the review workflows.
- `/prose --compare "first wording" "second wording"`
- `/prose --calibrate` — work through examples together and, with
  approval, extend the reference material.

The workflow lives in [editing.md](etc/agents/prose/editing.md). Its
diagnostic vocabulary, analyzed exemplars, annotated revisions and
evaluation corpus are beside it in [etc/agents/prose](etc/agents/prose).

## Machine-local overrides
The `local/` directory (not tracked) holds machine-specific config that is never checked in:

| File | Purpose |
|------|---------|
| `local/gitconfig` | Git identity (name, email); created by `bootstrap` from template |
| `local/zsh.zsh` | Extra zsh config, aliases, etc.; sourced at end of `.zshrc` |
| `local/install.yml` | Extra dotbot symlinks; applied at end of `./install` |

## Filesystem
* [bin](bin): scripts and binaries used in repo (or commonly by me)
* [cfg](cfg): supporting configuration assets referenced by scripts/configs
* [etc](etc): configuration files
* [ext](ext): external files and folders (submodules like `Dotbot`, for instance)
* [lib](lib): helper libraries used by scripts
* [local](local): machine-local overrides (not tracked, see above)
* [llm](llm): prompt templates and shared string mappings for LLM tooling
* [sys](sys): files to be installed on the system (not home folder)
* [win](win): Windows/WSL specific assets and config

## License
[ICU License](LICENSE)
