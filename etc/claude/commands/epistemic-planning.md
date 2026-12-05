# Epistemic planning — inquiry before commitment (experimental)

Develop an evolving, traceable model of the problem before committing to a
plan, and derive justified action from it. Invoking this command authorises
inquiry, not implementation.

Intent: $ARGUMENTS

@~/.claude/epistemic-planning/inquiry.md

Follow the shared rules above. Supporting material lives beside them in
`~/.claude/epistemic-planning/`: read `concepts.md` when the reasoning
behind a rule matters, `examples.md` when the shape of an inquiry is
unclear, and `evaluation.md` only when asked to evaluate the workflow.

If no intent was given, use the one the user stated earlier in this
conversation if it is unambiguous, quoting it as the root. Otherwise ask in
one short line what to explore, and wait.

When a consequential question has concrete alternatives, ask it with
`AskUserQuestion`: recommendation first, each option's description naming
its consequence. The dialog may hide earlier text, so each question states
why it matters. Ask open questions about intent in prose.

When the user asks for an implementation plan for non-trivial work, present
it through plan mode (`EnterPlanMode`) when available, so implementation
waits for approval.
