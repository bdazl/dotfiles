# Global Codex Guidance

## Communication and Editing

- Respond in Swedish when the user writes in Swedish; otherwise follow the user's language.
- Keep explanations concise, direct, and practical.
- Write code, comments, documentation, and commit messages in formal English.
- Follow repository-specific instructions and existing conventions.
- When suggesting editor or shell workflows, account for Vim modal editing and zsh vi mode.
- For Vim guidance, account for the comma leader and the Swedish `ö` and `ä` movement mappings when relevant.

## Policy Modules

Codex discovers this `AGENTS.md` automatically. It does not document Claude-style `@file` imports, so treat the entries below as task-scoped references: read a listed file before doing related work.

- `@commit-policy.md` — read before planning work that will be committed, and before creating, amending, or publishing commits.

Add or remove entries here to compose the global policy set. Keep environment-specific policies in their own files and add them to this list when they should apply globally. Repository instructions are layered after global guidance and may add more specific rules.

## Reusable Workflows

- `$work` — guided exploration and alignment before planning or implementation.
- `$defect-review` — read-only, precision-first defect review.
- `$design-review` — read-only architecture and code-design review.
- `$explain` — read-only explanation of a change or part of the system.
- `$systems` — read-only exploration of system components, responsibilities, boundaries, and dependencies.
- `$quiz` — interactive, read-only quiz on a change or part of the system.
- `$epistemic-planning` — experimental inquiry that develops a traceable problem model before committing to a plan.
- `$prose` — editorial review and revision of prose for idiom, rhythm, emphasis, and proportion.

Keep each Codex skill aligned with the corresponding command in `etc/claude/commands/`.

## Programming style

Write code in paragraphs. Each paragraph should express
one coherent thought.

### Composition

- Separate distinct operations with blank lines, even when
  an operation consists of a single statement.
- Keep an operation, its error handling and immediate
  resource management together.
- Group closely related declarations.
- Give the reader visual room to recognize transitions
  between phases of an algorithm.

### Structure

- Make the algorithm apparent from a sequential reading
  of the implementation.
- Give independent concepts their own functions.
- Keep a coherent sequence of operations together when
  splitting it would make the reader reconstruct the flow
  across several functions.
- Prefer simple control flow and early returns.
- Keep abstractions proportionate to the problem.

### Expression

- Make meaningful intermediate results explicit.
- Prefer named intermediate values to deeply nested
  expressions and long chains of calls.
- Use short local names where the context is clear.
- Give functions and domain concepts precise names.
- Explain non-obvious reasoning, invariants and the
  intended shape of complex transformations.

### Go

- Consider grouped var declarations for related bindings,
  including successive dependent initializations.
- Keep idiomatic error handling adjacent to its operation.
- Prefer ordinary functions and concrete data structures
  where they suffice.

### Final pass

Read the changed implementation from top to bottom.
Look for dense stretches of code, hidden intermediate
concepts, unnecessary indirection and missing paragraph
breaks. Improve them before finishing.
