# Prose — exemplars

Short passages of human-written technical prose, chosen because they are
ordinary and competent rather than memorable, with notes on how their
language works. They are here to calibrate judgment, not to supply a
voice: the authors differ in register, and each writes in a way that fits
the kind of text it is.

Each quotation was checked against its source on 2026-12-06. Quotations
are kept short and attributed. SQLite's documentation is in the public
domain, the Go site's text is licensed under CC BY 4.0, and the other
sources are quoted briefly for commentary. Follow the links for the full
context, which matters: several of these sentences work because of what
comes before them.

## Go: Pipelines and cancellation

Sameer Ajmani, [Go Concurrency Patterns: Pipelines and
cancellation](https://go.dev/blog/pipelines), 2014.

> While this fixes the blocked goroutine in this program, this is bad
> code. The choice of buffer size of 1 here depends on knowing the number
> of values merge will receive and the number of values downstream stages
> will consume. This is fragile: if we pass an additional value to gen, or
> if the downstream stage reads any fewer values, we will again have
> blocked goroutines.

The first sentence concedes and judges, and the next two explain and
demonstrate. The judgment, "this is bad code", is blunt and comes before the
reason, which is the order a colleague would use. The colon in the third
sentence does real work: it introduces two concrete ways the code breaks,
and the "or" joins two alternatives of the same kind, so the parallelism
matches the content. The vocabulary is plain throughout: "fixes",
"depends on knowing", "fragile". Nothing is named that the reader has not
just seen in the code.

> Goroutines are not garbage collected; they must exit on their own.

A negative statement that earns its place, because a Go programmer could
reasonably assume the opposite. The semicolon joins a fact and its
consequence, which is what a semicolon is for.

## Go: Errors are values

Rob Pike, [Errors are values](https://go.dev/blog/errors-are-values), 2015.

> Values can be programmed, and since errors are values, errors can be
> programmed.

The article's central argument, and it is parallel because the argument
is a syllogism: the grammar repeats because the logic does. Compare it with
balanced sentences whose halves have nothing in common.

> There is one significant drawback to this approach, at least for some
> applications: there is no way to know how much of the processing
> completed before the error occurred.

After several paragraphs in favor of a technique, Pike states its cost
without hedging it away. "At least for some applications" limits the
claim precisely, and the colon delivers the drawback itself in ordinary
words. The paragraph then says when it matters and when it does not.

## Go: The memory model

[The Go Memory Model](https://go.dev/ref/mem), version of June 6, 2022.

> If you must read the rest of this document to understand the behavior
> of your program, you are being too clever.
>
> Don't be clever.

A specification permitting itself an aphorism. It works because it is
advice placed at the top of a dense document, because the claim really is
compact and important, and because it is followed by pages of exact
definitions. The same sentence in the middle of a design document would
be pseudo-profundity.

> In the absence of data races, Go programs behave as if all the
> goroutines were multiplexed onto a single processor.

A guarantee stated with its condition first and its content in a familiar
image. The condition is short enough that leading with it costs nothing.

## SQLite: Atomic commit

[Atomic Commit In SQLite](https://sqlite.org/atomiccommit.html).

> Atomic commit means that either all database changes within a single
> transaction occur or none of them occur.

A definition in the plainest available form: the term, "means that", and
the property. "Either all … or none" is the natural English shape for the
idea.

> Deleting a file is not really an atomic operation, but it appears to be
> from the point of view of a user process. A process is always able to
> ask the operating system "does this file exist?" and the process will
> get back a yes or no answer.

The first sentence corrects a simplification the page itself relied on a
paragraph earlier, and then says at what level the simplification holds.
The second sentence explains why, by describing what a process can
actually do. Both are built from ordinary verbs, "ask", "get back", and
the quoted question makes an abstract property concrete without any
technical vocabulary at all.

> The next step is to delete the super-journal file. This is the point
> where the multi-file transaction commits.

Two short sentences, the second naming what the first means. Short
sentences work here because each carries a complete step, not because
shortness is a virtue.

## SQLite: How SQLite works

[How SQLite Works](https://sqlite.org/howitworks.html).

> SQLite is often faster than direct low-level I/O. This is
> counterintuitive. One would expect that a high-level interface such as
> SQLite would impose a run-time penalty. And, theoretically, that is
> correct.

The writer anticipates the reader's objection, states it in the reader's
terms and grants it before answering. The rhythm is unusual, a three-word
sentence followed by a longer one, and it follows the thought: surprise,
then the expectation that produced the surprise. The next sentence of the
page answers it with "But in practice".

## PostgreSQL: Transaction isolation

[Transaction Isolation](https://www.postgresql.org/docs/current/transaction-iso.html)
and [Introduction to MVCC](https://www.postgresql.org/docs/current/mvcc-intro.html),
PostgreSQL documentation.

> The Repeatable Read mode provides a rigorous guarantee that each
> transaction sees a completely stable view of the database. However, this
> view will not necessarily always be consistent with some serial (one at
> a time) execution of concurrent transactions of the same level.

Reference prose that states a guarantee and its limit with equal care.
The qualification is exact rather than defensive: it names the one
property the guarantee does not include. The parenthetical gloss is a
small kindness to a reader who might not know what "serial" means here.

> The main advantage of using the MVCC model of concurrency control rather
> than locking is that in MVCC locks acquired for querying (reading) data
> do not conflict with locks acquired for writing data, and so reading
> never blocks writing and writing never blocks reading.

A long sentence that stays easy to read because each clause depends on the
one before. It ends in a chiasmus, "reading never blocks writing and
writing never blocks reading", which would be ornament if the two halves
were not two separate guarantees. They are, so the symmetry tells the
reader something true.

## Pro Git: Git objects

Scott Chacon and Ben Straub, [Pro Git, Git Internals: Git
Objects](https://git-scm.com/book/en/v2/Git-Internals-Git-Objects),
CC BY-NC-SA.

> It means that at the core of Git is a simple key-value data store.

Established vocabulary used plainly. The chapter could have invented a
phrase for what Git is; it uses the one its readers already know.

> You also don't have any information about who saved the snapshots, when
> they were saved, or why they were saved. This is the basic information
> that the commit object stores for you.

A negative statement used to motivate the next concept rather than to
fence off the current one. The three "who, when, why" clauses are
parallel because they are three questions of the same kind, and the
second sentence answers all of them at once.

## Linux kernel: What is RCU?

[What is RCU?](https://docs.kernel.org/RCU/whatisRCU.html), Linux kernel
documentation.

> The basic idea behind RCU is to split updates into "removal" and
> "reclamation" phases.

The central idea introduced in one sentence, with the two new terms in
quotation marks because they are being defined. The following paragraphs
explain each phase and why the split makes concurrent reading safe.

> Because reclaiming data items can disrupt any readers concurrently
> referencing those data items, the reclamation phase must not start until
> readers no longer hold references to those data items.

Here the reason comes first because the rule only makes sense after it.
The sentence repeats "those data items" rather than reaching for a
pronoun or a synonym, which keeps the reference unambiguous at the cost of
some elegance. In technical prose that trade is usually right.

## epoll(7)

[epoll(7)](https://man7.org/linux/man-pages/man7/epoll.7.html), Linux
man-pages project, as published by Michael Kerrisk at man7.org.

> So, in step 5 the caller might end up waiting for some data that is
> already present inside the input buffer.

This sentence follows a numbered five-step scenario and states its
consequence in everyday language. "Might end up waiting" describes the
failure as the programmer experiences it, which is more useful than a
formal description of edge-triggered delivery would be at this point.

> Yes, and events would be reported to both. However, careful programming
> may be needed to do this correctly.

From the manual's questions and answers: a direct answer, then the
caveat. Reference prose does not need to be elaborate to be precise.

## Regular expression matching

Russ Cox, [Regular Expression Matching Can Be Simple And
Fast](https://swtch.com/~rsc/regexp/regexp1.html), 2007.

> Regular expressions are a notation for describing sets of character
> strings.

A definition that a newcomer can follow and an expert would accept. It
gives the genus ("a notation") and the purpose, and stops.

> This multi-state approach tries both paths at the same time, reading
> the input only once.

The subject is the approach, the verb is something it does, and the
trailing participle adds the benefit. Compare "the time of reading is
reduced to a single pass", which says the same with no agent and no
action.

## What the passages share

The sentences choose concrete subjects that do things: a process asks,
a goroutine exits, the caller ends up waiting. Where the subject is
abstract, the verb is still ordinary. Technical terms appear in their
usual roles, and when a sentence needs a new term it defines it once.

Devices appear when the content has their shape. Parallel constructions
join parallel things, negative statements correct likely assumptions,
contrasts concede something real before answering it, and an aphorism
appears once, at the top of a document that then supplies the precision.

Sentence length follows the thought. Short sentences mark steps and
surprises, long sentences carry chains of dependent reasoning, and the
connectives (because, so, however, but in practice) say how one idea
leads to the next.

## Adding an exemplar

Choose a passage that is typical of competent writing in its genre, check
the quotation against its source, record the date, and keep it short.
Explain what the language does, not merely that it is good: which choice
of subject or verb, which clause order, which device and why it fits.
