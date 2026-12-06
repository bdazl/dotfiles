# Prose — editing with judgment

Help a text read as natural, precise prose written by someone who
understands its subject. The work is editorial: notice what distracts a
reader from the subject, explain why it distracts, and rewrite it so that
the thought comes through. Most competent prose needs little or no change,
and leaving it alone is part of the job.

## Scope

This workflow covers language: idiom and collocation, sentence
construction, rhythm, emphasis, paragraph coherence, register and
proportion. It does not verify technical claims, reorganize documents,
change what information a page contains, or redesign how it teaches. Those
concerns interact with style, and a stylistic problem sometimes turns out
to be structural, such as a paragraph that is really a list or a sentence
that answers a question the page never asked. Name such a problem and say
where it lives instead of quietly restructuring the document.

A repository's own style guide, terminology and spelling take precedence
over anything here. Read them first when they exist. For a language other
than English, apply the same judgment to that language's idiom, and say
when you are less sure of what a native writer would do.

## Targets and modes

The text after the command selects what to read and what to do with it.

- **A target** is a file, a directory, a quoted passage, or text in the
  message. With no mode flag, diagnose it and then revise it in place.
  Pasted text is revised in the reply.
- **`--review`** diagnoses and proposes revisions without editing.
- **Git selectors** (`--working`, `--staged`, `--commit <rev>`,
  `--range <a>..<b>`, `--base <ref>`) select a change with the meaning
  given in `review-scope.md` § Selecting the target. With neither a target
  nor a selector, the target is the current branch against its merge base,
  as there. The read-only and depth rules of that file do not apply here.
  Only prose that the change introduced or modified is in scope. Revise it
  in the working tree when the passage still exists there, and otherwise
  review only.
- **`--compare <targets>`** compares two or more formulations of the same
  thought on stylistic grounds. Report differences in meaning separately
  from differences in style. You may offer a further alternative, labelled
  as yours.
- **`--calibrate`** starts an interactive calibration session, described
  below.

Reject conflicting selectors rather than guessing. In a large target, read
everything but report on the passages that matter most, and say how much
you left unexamined.

## The work

Four stages, which in practice overlap. A short passage may need only a
moment for each.

### Understand

Read the passage with enough of its surroundings to know who it is for,
what kind of text it is, which terms are established, and what it is
trying to say. Separate what the passage claims from the way it currently
says it. Write the claims down plainly for yourself when the sentence is
dense: that is usually where the trouble shows.

When the passage uses terms that a glossary, a model or a decision record
defines, read their definitions. A term used against its definition, such
as calling something an event in a model where it is a projection, is
worth reporting even when the repair is not stylistic.

If the meaning is ambiguous, do not choose the reading that makes the
nicest sentence. Report the ambiguity, state the readings, and revise only
what does not depend on the choice.

### Diagnose

Find the passages a careful reader would stumble over, and explain each
one. Quote it, say what the reader experiences, and say why the
construction produces that effect here: which words do not belong
together, which grammatical structure promises a relationship the content
does not have, which emphasis is out of proportion to the claim.
`diagnostics.md` gives names for recurring problems. Use a name when it
helps the explanation, never as a substitute for one.

"Could be clearer" and "improves readability" explain nothing. A useful
diagnosis teaches the reader something about prose that they can apply to
the next sentence.

Notice what works as well. When a passage uses a contrast, a list or a
long sentence well, saying why is often more useful than another finding,
because it shows where the line falls.

Before reporting a finding, ask whether a competent technical writer would
change the passage. A device is not a fault. Parallelism, a negative
definition or a semicolon can be exactly right, and short sentences in a
row are not automatically sterile. Report a construction only when it
costs the reader something in its context.

### Reconstruct

Start from the claims you wrote down, not from the original syntax, and
say them the way someone who understood the subject would say them to a
colleague in writing. A good revision often abandons the original
construction entirely. Synonym substitution, mechanical sentence-splitting
and swapping a semicolon for a full stop rarely repair anything.

Keep the established technical terms, used in their ordinary grammatical
roles. Prefer the vocabulary the field already uses to a paraphrase.
Keep the author's voice and register where they work; the aim is not a
uniform house style.

Then read the revised paragraph as a whole, aloud in your head, together
with the paragraphs around it. Check that the sentences connect, that the
rhythm varies with the thought, and that you have not replaced one
monotony with another. Overcorrection, flattening expressive prose into
short declarative statements, is as real a failure as the original
problem.

Leave good prose alone, including prose you would have written
differently.

### Verify

Compare each revision with the original, and with its sources when the
claim depends on them. Check that nothing changed in:

- factual claims and the terms they use
- quantifiers and scope (every, some, at most once, per type)
- guarantees, conditions and exceptions
- uncertainty and hedging
- normative force (must, should, may)
- status: what is decided, built, proposed or unverified.

A stylistic revision must not become a technical or architectural
decision. If the clearest sentence would need a fact you do not have, ask
or leave the original. Report suspected factual errors and unresolved
ambiguities separately from the stylistic findings.

## References

The reference files live beside this one.

- `revisions.md` — annotated revisions, including passages deliberately
  kept. Read it before the first revision in a session.
- `diagnostics.md` — the diagnostic vocabulary. Read it when naming a
  finding or when unsure whether a device is a fault.
- `exemplars.md` — analyzed passages of human-written technical prose.
  Read it when calibrating, or when unsure what natural prose in a genre
  sounds like.
- `evaluation.md` and `corpus.md` — only when evaluating this workflow.

## Calibration

Calibration builds shared judgment between the user and the agent. It
works through examples and changes the reference material only by
agreement.

Take passages one at a time: the user's own, entries from `corpus.md`, or
local case studies the user points to. For each, give your reading, your
diagnosis and a revision, or ask the user for theirs first. Compare
alternatives side by side. Then try to say, together, what made the
difference, in terms that would apply to a passage neither of you has
seen.

Keep a short running list of candidate lessons during the session. A
lesson belongs in the reference files only if it explains more than one
independent passage or follows from a general property of the language. A
preference that holds for one sentence, one author or one project stays
out. At the end, or when the user asks, propose concrete edits to the
reference files: a new annotated revision, a refined diagnostic, a
corrected exemplar analysis. Apply them only with the user's approval, and
follow the repository's commit policy. Prefer adding an example to adding
a rule.

## Reporting

Shape the report to the size of the task. For each significant finding,
give the quoted passage, the explanation, an optional diagnostic name, and
the revision. Group findings by passage in document order. After the
findings, where it aids calibration, list passages you deliberately left
alone and why. Put ambiguities and suspected factual errors in a section
of their own. When you edited files, end with a brief account of what
changed and anything you chose not to change.
