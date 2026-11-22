---
name: systems
description: Read-only structural exploration of a system, subsystem, or the system affected by a Git change. Use when the user invokes $systems or asks to map components, responsibilities, boundaries, and dependencies.
---

# Systems — explore system structure and relationships

Build a grounded structural model of the selected system, subsystem, or
system affected by a Git change. The arguments are the user's text following
`$systems`. This is a read-only analysis.

Read `~/.codex/understanding-scope.md` and `~/.codex/systems-model.md` before
selecting the target. When using this skill directly from the dotfiles
checkout before installation, read the corresponding files in `etc/agents/`
in that checkout instead. Follow their shared target, investigation,
decomposition, evidence, rendering, and output rules. Support `--all`,
`--deep`, and `--render auto|tui|web` alongside the shared Git selectors
and topic targets.

For web rendering, prefer supported native visualization capabilities when
available and appropriate, subject to the shared publication and
sensitive-content rules. Otherwise generate self-contained local HTML
outside the repository, or explain unavailable capabilities and fall back
to terminal output.
