---
name: epistemic-planning
description: Experimental inquiry before planning that keeps the original intent, assumptions, competing interpretations, and decisions traceable while the problem model evolves. Use when the user invokes $epistemic-planning or explicitly asks to explore an underspecified or consequential problem before committing to a plan.
---

# Epistemic planning — inquiry before commitment (experimental)

Develop an evolving, traceable model of the problem before committing to a
plan, and derive justified action from it. The intent is the user's text
following `$epistemic-planning`. Invoking this skill authorises inquiry,
not implementation.

Read `~/.codex/epistemic-planning/inquiry.md` before starting and follow
its rules. When using this skill directly from the dotfiles checkout before
installation, read `etc/agents/epistemic-planning/inquiry.md` in that
checkout instead. Supporting material lives beside it: read `concepts.md`
when the reasoning behind a rule matters, `examples.md` when the shape of
an inquiry is unclear, and `evaluation.md` only when asked to evaluate the
workflow. The commit policy it refers to is `~/.codex/commit-policy.md`.

If no intent was given, use the one the user stated earlier in this
conversation if it is unambiguous, quoting it as the root. Otherwise ask in
one short line what to explore, and wait.

When a consequential question has concrete alternatives, use the current
Codex surface's interactive question control when available, with the
recommendation first and each option's consequence; otherwise ask in
concise prose. Each question states why it matters.

When the user asks for an implementation plan for non-trivial work, use
Plan mode if available; otherwise present the plan and pause for the
user's direction before implementing.
