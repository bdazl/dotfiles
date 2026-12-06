# Prose — editing with judgment

Review and revise prose so that it reads as natural, precise writing by
someone who understands the subject, and leave good prose alone.

Arguments: $ARGUMENTS

@~/.claude/prose/editing.md

Follow the workflow above. Its reference files live beside it in
`~/.claude/prose/`, and Git selectors have the meaning given in
`~/.claude/review-scope.md` § Selecting the target.

If no target, selector or mode was given and the branch has no prose
changes against its merge base, ask in one short line what to read, and
wait.

During `--calibrate`, or when a choice between readings or revisions is
the user's to make, ask with `AskUserQuestion` when the alternatives are
concrete: recommendation first, each option's description naming its
consequence. The dialog may hide earlier text, so each question quotes
the passage it concerns.
