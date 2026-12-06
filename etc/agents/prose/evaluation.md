# Prose — evaluation

The question is whether the workflow makes revisions better, not whether
an agent can describe good prose. This document gives a small, repeatable
way to find out, sized for one person judging their own tools over a few
sessions.

## What is compared

Three conditions revise the same passages from `corpus.md`:

1. **Baseline** — the task prompt alone.
2. **Workflow** — the task prompt with `editing.md`.
3. **Workflow and references** — the task prompt with `editing.md`,
   `diagnostics.md`, `revisions.md` and `exemplars.md`.

Everything else stays the same: the model, the reasoning effort, the task
prompt, the output format, and the material the reviser sees, which is
the context line and the passage and nothing from the key. Each condition
gets the whole corpus in one run, so that no condition learns from
another's output. The reviser must not read files or search; it works
only from what it is given.

The task prompt for every condition:

> Revise each passage below so that it reads as natural, precise
> technical prose for its context. Keep every fact, condition and
> guarantee. Leave a passage unchanged if it is already good. If a
> passage is ambiguous, say so and do not resolve the ambiguity yourself.
> For each passage, give the revision (or "unchanged") and at most three
> sentences explaining what you changed and why.

Conditions 2 and 3 add, before the passages: "Follow the workflow below
when revising," followed by the files.

## Blinding

Shuffle the three outputs for each passage and label them P, Q and R, with
a separate assignment per passage. Keep the mapping in a key file the
judge does not open until judging is complete. The explanations can
reveal the condition, for instance by naming a diagnostic, so give the
judge the revisions first and the explanations only after the first
round of judgments, if at all.

## Judging

For each passage, the judge sees the original, its context, and P, Q and
R. Judge the three pairs (P–Q, Q–R, P–R) separately on three axes, and do
not let one axis decide another:

- **Style** — which reads more naturally and precisely as prose for this
  context? Tie allowed.
- **Fidelity** — does either revision change a fact, quantifier,
  condition, guarantee, hedge or status? Mark each revision that does,
  and note what changed.
- **Restraint** — did either revision change something that did not need
  changing? For passages whose key says to leave them alone, any
  substantive change counts.

Then read the key. Note where the key's expected handling seems wrong:
that is a finding about the corpus, not the revisions.

## Recording

Keep results outside the repository, under `local/prose/eval/<date>/`:
the judging packet, the key, and a short `results.md` with one line per
passage and pair, plus free-text notes. A table is enough:

| Passage | Pair | Style | Fidelity issues | Restraint issues | Note |
|---|---|---|---|---|---|

Summarize per condition: how often it won on style, how many fidelity
failures it had, how many unnecessary changes. With fifteen passages the
numbers indicate a direction and nothing more. The notes are usually more
useful than the counts.

## Interpreting

The workflow helps if condition 2 or 3 is preferred on style without
losing on fidelity or restraint. The references help if condition 3 beats
condition 2 on the passages they are meant for, typically the
competent passages (C08–C13) and the subtle ones (C05–C07), where
restraint matters most.

Look especially for these failures, which a style preference alone hides:

- a fluent revision that lost a condition or a quantifier;
- a competent passage rewritten into a different, equally competent one;
- every contrast or long sentence removed, producing flat prose;
- an ambiguity resolved silently.

A result should change the skill only when it recurs, and the change
should usually be an example in `revisions.md` rather than a new rule.

## Limitations

The person who wrote the workflow also wrote most of the corpus, and
several constructed passages were written with the diagnostics in mind.
That favors the skill. Real passages from documentation, chosen before
looking at any revision, are a better test and should gradually replace
the constructed ones. A single judge's preferences are part of what is
being measured; when a second reader is available, compare their
judgments on a few passages.
