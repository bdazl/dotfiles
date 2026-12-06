# AGENTS.md

Guidance for automation agents working in this repository.

## Language
- Conversation: Swedish preferred
- Code, comments, commit messages, documentation: Formal English

## Repository Overview
- Personal dotfiles repo using Dotbot for cross‑platform config management (Linux, macOS, Windows/WSL).
- Configs are mostly declarative under `etc/` and wired together via `etc/install.yml`.

## Commands
- `./install` - Main install: init submodules, run bootstrap, symlink configs to `$HOME`
- `./bootstrap` - Create `local/gitconfig` from template if missing
- `./update` - Update submodules and fetch latest FZF shell bindings

## Architecture
- `etc/` - Static configs by app (vim, zsh, hypr, etc.)
- `local/` - Machine-local overrides (not tracked): `zsh.zsh` and `install.yml`
- `ext/` - Git submodules (Dotbot, plugins)
- `bin/` - Scripts and helpers; platform installers live in `bin/install/`
- `sys/` - System files intended for `/etc`
- `cfg/` - Supporting configuration assets referenced by scripts/configs
- `lib/` - Helper libraries used by scripts
- `win/` - Windows/WSL specific assets and config

## Symlink Configuration
- `etc/install.yml` defines symlink mappings.
- Static files from `etc/`; generated files from `gen/out/`.

## Platform Handling
- Linux: `install.yml`
- macOS: `install.mac.extra.yml` (auto‑loaded on Darwin)
- Windows: `install.win.yml`
- Synology DSM: `install.synology.extra.yml` (auto‑loaded when `/etc.defaults/VERSION` exists); run `bin/install/synology` first

## Package Management
- Arch Linux: use `yay` (AUR helper), not `pacman` directly.

## Git Identity
- The shared Git configuration includes `local/gitconfig`.
- `./bootstrap` creates it from `etc/git/gitconfig.local.template` when missing.

## Git Conventions
- Default branch: `main`
- Commit style: lowercase, no trailing period
- Format: `component: brief description`
- Use scoped prefixes that mirror existing log style (e.g., `docs:`, `cheat:`); keep messages concise and action‑oriented
- Atomic commits (one logical change per commit)
- Never amend unless explicitly requested

## Shell Style (zsh/bash)
- Aliases grouped by tool/purpose in `etc/zsh/conf.d/alias.zsh`
- Prefer shell aliases over git config aliases
- Use functions when parameters are needed

## Agent Configuration
- Keep Codex and Claude instructions, workflows, and keybindings in sync; when changing one, check whether its counterpart needs the same update.
- Shared agent workflows live under `etc/claude/commands/` and `etc/codex/skills/`.
- Agent-neutral content shared by both lives in `etc/agents/` and is linked into `~/.claude/` and `~/.codex/`.
  This includes the global commit policy (`commit-policy.md`); keep agent-specific wording out of them.
  A workflow with several shared files keeps them in its own subdirectory, linked as a whole (e.g. `etc/agents/epistemic-planning/`).
- `etc/agents/review-scope.md` (review workflows) and `etc/agents/understanding-scope.md` (`explain`, `quiz`, `systems`) define the same Git target selectors; keep them in sync. The understanding-only `systems --all` target is separate from those selectors. `prose` also uses the selectors from `review-scope.md`, without its read-only and depth rules.
