---
name: prose
description: Editorial review and revision of prose for idiom, rhythm, emphasis and proportion, with explained diagnoses and a calibration mode, leaving good prose alone. Use when the user invokes $prose or asks to improve the language of documentation or other text without changing its content or structure.
---

# Prose — editing with judgment

Review and revise prose so that it reads as natural, precise writing by
someone who understands the subject, and leave good prose alone. The
arguments are the user's text following `$prose`.

Read `~/.codex/prose/editing.md` before starting and follow it. When using
this skill directly from the dotfiles checkout before installation, read
`etc/agents/prose/editing.md` in that checkout instead. Its reference
files live beside it, and Git selectors have the meaning given in
`~/.codex/review-scope.md` § Selecting the target.

If no target, selector or mode was given and the branch has no prose
changes against its merge base, ask in one short line what to read, and
wait.

During `--calibrate`, or when a choice between readings or revisions is
the user's to make, use the current Codex surface's interactive question
control when available, with the recommendation first and each option's
consequence; otherwise ask in concise prose. Each question quotes the
passage it concerns.
