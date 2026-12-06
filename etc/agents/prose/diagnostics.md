# Prose — diagnostics

These are names for problems that recur in machine-written technical
prose, and in plenty of human prose too. They describe effects on a reader
and are not rules. Each of the devices involved is sometimes exactly
right, so each entry ends with the conditions under which it works. A
finding needs an explanation of why the construction fails in its context.
The name is optional.

The examples are constructed for this file unless a source is given.

## Unnatural collocation

Words that are each correct but that fluent writers rarely put together.
The reader understands the sentence and still notices it, much as one
notices an accent. In technical prose the effect is worse, because an
unusual phrase suggests an unusual meaning: the reader wonders whether a
"firmly kept" record differs from a durable one.

> Not every job is retained this firmly.

"Durably", "with this guarantee" or simply "Not every job type has this
guarantee" says what the writer meant. The repair is usually to find the
word the field already uses for the idea.

A fresh combination is right when the idea is genuinely new and no
established phrase covers it. Then it should be introduced once,
deliberately, and not appear as if it were ordinary usage.

## Idiom slips and double readings

Small errors of idiom that a fluent reader notices at once and a review
looking for rhetorical patterns tends to miss. They are often more
frequent than the rhetorical problems, and each one costs the reader a
moment.

- **Calques** carry a construction over from another language, often the
  language of the conversation in which the text was written. "Every node
  must accept the write, also during a failover" renders a word that
  means both "also" and "even"; English needs "even".
- **Count and mass errors**: "The service sends a mail for each failed
  payment." In American English *mail* is a mass noun, and the countable
  word is *email*.
- **Verbs that do not take their object**: one tells a story but explains
  or describes a protocol, so "The next three sections tell the protocol"
  stops the reader.
- **Double readings**: "The job may not read the archive" can deny
  permission or express doubt, and in a text about access control the
  difference is the whole point. "The importer once wrote two rows per
  record" can mean "used to" or "a single time". Choose the word that has
  only the intended reading: *must not*, *is not allowed to*, *used to*.

A double reading belongs among the ambiguities when the context does not
settle which reading is meant. Regional variants are not errors; follow
the variant the repository prescribes.

## Artificial parallelism

A symmetrical construction imposed on thoughts that are not symmetrical.
Parallel grammar tells the reader that the parts are parallel in meaning:
the same kind of claim, at the same level, about comparable things. When
they are not, the reader looks for a relationship that is not there.

> The audit entry omits what its audience has no need to see, the alert
> is there only for whoever it reaches, and a task is a directive about
> work that remains.

Three observations of different kinds, about three different records, are
cast as a balanced triplet. Each would read naturally as its own sentence,
or the paragraph could say plainly what the three have in common, which is
presumably the point.

Parallelism is right when the content has the same shape as the grammar:
two guarantees that differ in one respect, the cases of a definition, a
true either/or. Pike's "Values can be programmed, and since errors are
values, errors can be programmed" (see `exemplars.md`) is parallel because
the argument is.

## Defensive exposition

Defining something mainly by what it is not, typically in a long list of
exclusions. The reader learns what the writer was guarding against rather
than what the thing is, and a list of exclusions has no natural end:
why these six and not a seventh?

> This document describes concepts. It defines no schema, no wire format,
> no class hierarchy, no encoding, no sort key and no network protocol.

One sentence saying what the document does, followed by one saying where
the excluded decisions are made, usually serves better.

A negative statement is right when the reader would otherwise assume the
opposite. "Goroutines are not garbage collected; they must exit on their
own", from Ajmani's pipelines article, corrects a natural assumption and then says what follows from it.

## Asymmetric precision

A vague central claim surrounded by very specific detail. The specifics
signal rigor, while the claim that matters stays loose. The earlier
example shows it: "describes concepts" is vague, and the six exclusions
are exact.

> The service handles state appropriately; it never holds more than 64
> pending writes per tenant, never retries a write older than 30 seconds,
> and never logs payloads.

What "appropriately" means is the real content, and the reader does not
get it. The repair is to make the main claim as precise as the details,
or to make the details serve it.

Precision is never the problem in itself. The problem is its distribution:
the sentence spends its exactness where the reader needs it least.

## Pseudo-profundity

Aphoristic or emphatic phrasing that suggests more insight than the
statement contains. The reader slows down to find the depth and finds an
ordinary point.

> A cache does not remember the past; it anticipates the future.

If the meaning is that the cache holds entries chosen by a prediction of
future reads, say that. A short, quotable sentence is right when the idea
really is compact and important, and when the surrounding text has earned
it, as with the Go memory model's "Don't be clever."

## Rhetorical overproduction

An ordinary observation dressed in elaborate contrast, punctuation or a
concluding flourish. Where artificial parallelism imposes a shape,
overproduction adds weight: colons that announce, dashes that dramatize,
a final sentence that restates the paragraph as a maxim.

> The retry is harmless — and that is precisely the point: nothing
> downstream ever needs to know.

"The retry is harmless, because nothing downstream depends on it" gives
the claim and its reason without asking the reader to admire them. The
test is proportion. A strong construction fits a strong or surprising
claim. When every paragraph ends with one, none of them stands out.

A second test is whether the paragraph has already made the point. A
closing antithesis that restates it is overproduction even when it is true
and well formed, and reviewers tend to defend such sentences for exactly
that reason: nothing in them is wrong. R5 and R13 in `revisions.md` are
examples that unguided reviews kept and a human editor removed.

## Metaphorical overextension

A technical concept with a metaphorical name, carried into ordinary
sentences as if the metaphor were literal. A "debt" model leads to
sentences in which components "owe" each other events; a "lease" leads to
objects that "rent" their locks. The concept is sound. The extended
language is not how anyone would describe the behavior, and the reader
must translate it back.

> Each subscriber owes the payment event once.

"Each subscriber must process the payment event exactly once" uses the
concept without making the event a debt. Keep the term itself where it is
defined and needed. Use plain verbs around it.

A metaphor is right when it is the field's ordinary language ("a thread
blocks", "a process forks") or when it carries reasoning the literal
description cannot.

## Abstract indirection

Replacing an established term or a concrete description with an unusual
abstraction or paraphrase. The reader must work out what familiar thing is
meant, and may wonder whether something unfamiliar is meant instead.

> Visibility is resolved against present state at the point of
> notifying.

"At the point of notifying" stands in for something concrete, such as "when
the message is sent" or "when the server writes it to the connection".
The two are not the same moment, so the paraphrase also hides a choice
the writer has to make. Indirection often conceals an ambiguity of this
kind, which is a further reason to resolve it rather than reword it.

An abstraction is right when it names the general case deliberately, after
the concrete cases have been shown.

## Semantic compression

Several independent thoughts packed into one sentence, with grammar that
hides how they relate. Reduced relative clauses, stacked prepositional
phrases, parentheses and semicolons each let the writer add a fact without
saying whether it is a cause, a condition, an exception or an aside.

> Retries, bounded per tenant (unlike imports), resume from the last
> checkpoint unless the schema changed, in which case the job restarts,
> which operators should monitor.

Unfolding it means deciding how the facts relate and choosing connectives
that say so: because, unless, so, but.

Compression is right in reference material whose reader wants the facts
and knows their relationships already, such as a table cell or a terse
specification line.

## Contextual overfitting

Terms, names and incidental details from the working context that slipped
into text meant for a broader reader. A ticket number, the name of a
temporary test consumer, a variable from a debugging session or a phrase
coined during a conversation all appear as if the reader already knew
them.

> The dry-run worker and the reconciler both see the payment.

If "dry-run worker" and "reconciler" are scaffolding from the current task,
the reader of the finished document learns nothing from them. The repair
is to describe the role ("two independent consumers") or to introduce the
names properly if they will matter later.

Specific names are right when the reader will meet them again, as in a
running example that the whole document uses.

## Monotonous cadence

The same construction repeated until the reader hears the pattern instead
of the content: every paragraph ends with a short pointed sentence, every
claim comes with "not X, but Y", every list has three items. Each instance
may be fine. The repetition is the problem, and it is only visible at
paragraph or page level, so read more than one paragraph before diagnosing
it.

The repair is variety that follows the thought: some paragraphs end on
their last fact, some contrasts become plain statements, a list has the
number of items it has.

## Overcorrection

Repairing the problems above by flattening the prose: short declarative
sentences in a row, every connective removed, every subordinate clause
promoted to a sentence. The result is technically clear and tiring to
read, because the reader must reconstruct the relationships the writer
removed.

> The cache stores entries. Entries expire. Expired entries are removed.
> Removal happens on read.

"Entries expire, and the cache removes an expired entry the next time it
is read" says the same with the relationship intact. A long sentence with
clear structure is easier to follow than four short ones that leave the
structure to the reader.

## Adding a diagnostic

A new name earns its place when it describes an effect on readers that the
existing names do not, and when it has appeared in more than one
independent text. Add it with a constructed example, an explanation of
why it distracts, and the conditions under which the same device works.
Prefer extending an existing entry to adding a near-duplicate.
