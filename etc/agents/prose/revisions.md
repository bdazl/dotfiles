# Prose — annotated revisions

Worked cases: a passage, what goes wrong in it or why it works, a
revision, and what the revision had to keep. The revisions are
provisional, and several could be done differently. What matters is the
reasoning.

Most originals are reconstructions of passages from a private design
document about an event system, written with model assistance. Their
structure and their problems are kept and their content is changed, so
the examples use a neutral order-processing system. Read them for the
shape of the problem, not for the domain.

## R1 · The vague claim and the long refusal

> This page describes the model. It sets out the distinctions and the
> properties that all implementations retain; it fixes no table layout, no
> message format, no class hierarchy, no encoding, no sort key and no
> network protocol.

The first half is vague: "sets out the distinctions and the
properties" could describe almost any document. The second half is exact, six specific
exclusions joined to the first by a semicolon as if the two halves
balanced. The reader learns what the page will not do before learning what
it does, and has no idea why the list stops at six. This is defensive
exposition and asymmetric precision at once.

> This page defines what an order event is and which properties every
> implementation must preserve. How events are stored, encoded and
> transmitted is left to the implementation.

The revision makes the positive claim as concrete as the original's
exclusions, then compresses the exclusions into the one category they
share. If a particular exclusion matters, for instance because readers
keep asking about message formats, it deserves its own sentence with its
reason.

Kept: that the page is normative about properties and silent about
representation.

## R2 · Three things in one balanced sentence

> None of these records is the event itself. The audit entry omits what
> its audience has no need to see, the email is there only for whoever it
> reaches, and a task is a directive about work that remains. Each one
> takes the form its reader needs.

The middle sentence presents three observations as a balanced triplet.
They are not parallel: one is about selection, one about audience, one
about what kind of message a task is. "Is there only for whoever it
reaches" is close to empty. The paragraph's actual claim comes after it.

> None of these records is the event itself. Each takes the form its
> reader needs: the audit entry leaves out details its readers have no
> use for, an email is written for the one customer who receives it, and a task tells
> a worker what to do next rather than recording what happened.

The claim now comes first, and the list illustrates it. The three items
are still grammatically parallel, and now they are parallel in meaning,
because each answers the same question. Artificial parallelism is often
repaired not by removing the parallel form but by giving it content that
fits.

Kept: the three records and what distinguishes each.

## R3 · A concept turned into a metaphor

> Two consumers read order events: the billing service and the search
> indexer. Each owes the order once and must handle it as though the
> other were absent.

The design defines a *delivery obligation*: one per consumer per event.
That concept is sound. "Owes the order" extends it into a debt, and the
same document used the verb throughout, including in its section
headings. "As though the other were absent" is dramatic for
"independently".

A tempting revision is "Both consumers must process the order event
independently." It loses "once". The word matters, and not in the obvious
way: the system processes events at least once, so "once" cannot mean
"exactly once". It means that each consumer has exactly one obligation per
event.

> Each consumer has its own obligation to process the order, independent
> of the other's.

Kept: one obligation per consumer, independence. The revision uses the
defined noun and an ordinary verb, and does not claim exactly-once
processing. Checking what "once" meant required reading the next
paragraph of the source.

## R4 · A phrase nobody uses

> Not every event is stored this firmly.

"Stored firmly" is not a phrase anyone uses about durability, so the reader
pauses to ask whether it means something special, then looks back to find
what "this firmly" refers to. The preceding paragraph described events
committed in the same transaction as the change that caused them.

> Not every event type has this guarantee.

The field's word, "guarantee", replaces the improvised one. "Type" is
added because the next sentence says the guarantee belongs to the type,
not to individual events.

Kept: the reference back to the previous paragraph.

## R5 · Correct and hazardous

> The event stays as long as its stalled obligation does. That is
> correct, since a consumer still owes the event, and hazardous, since a single
> broken consumer could retain every event indefinitely.

Two separate points, a justification and a risk, are forced into a
symmetrical frame ("correct, since … and hazardous, since …"). The symmetry
suggests a paradox the content does not have, and the reader has to
unpack it.

> Keeping the event is correct, because a consumer has not yet processed
> it. It is also a risk: one broken consumer could stop events from ever
> being pruned.

Verifying the revision turned up a factual question, reported separately:
"every event" overstates. A broken consumer holds back only the events it
has obligations for. A stylistic edit should not settle that silently,
so the revision says "events" and the question goes to the author.

Two independent reviews without this guidance defended the original
sentence as an earned balance between a property and its risk. A human
editor judged it artificial. The content is a real trade-off, but a
trade-off reads more naturally as a claim followed by its risk than as a
pair of verdicts.

## R6 · "At the time of telling"

> Permission is resolved from present authoritative state and the
> established access rules, at the time of telling.

"At the time of telling" is an abstract stand-in for a concrete moment,
and it hides which moment. A natural revision, "Before sending a message,
the server checks …", picks one. The design's own decisions say that a
message authorized when it was checked can be buffered and delivered after
access is revoked, so the check can come well before delivery.

> The server authorizes each message when it prepares it for a recipient,
> using current state and the existing access rules, not the permissions
> in force when the connection was established.

Kept: current state, existing rules, the contrast with connection time
(which the design states elsewhere). The lesson is general: abstract
indirection often hides an ambiguity, and the repair requires the
sources, not a better phrase.

## R7 · The same ending, again

Three paragraphs from one page each ended like this:

> Neither alters what occurred.
>
> Neither alters the past, only what the system retains of it.
>
> A transaction is the database's way of making a change atomic, not a
> claim about meaning.

Each ending is defensible on its own. Read in sequence, they form a
pattern: every paragraph closes by restating itself as a maxim, often
with "not". The reader starts to hear the pattern instead of the point.
This is monotonous cadence, and it can only be seen at the level of the
page.

The repair is selective. Keep the ending where the paragraph's argument
really culminates, and let the others end on their last fact. Removing all
of them would be overcorrection.

## R8 · An inconsistency behind a style question

> An email goes to a single recipient, so no audience rule is needed for
> it. Most other events need one.

The sentence reads naturally. The problem is that the same design defines
an email as a consequence of an event, not as an event, so "most other
events" contradicts the model. A style pass should notice this and report
it, not fix it by rewording. The author may have meant "Events, by contrast,
usually need one."

## R9 · A contrast that serves the explanation

> A worker could store the ID of the last job it processed and fetch
> everything after it. That fails, because jobs become visible in commit
> order, not in the order their IDs were assigned.

Kept unchanged. The first sentence states the natural approach in plain
words. "That fails, because" gives the verdict and the reason with no
ceremony. The final contrast names exactly the assumption that breaks, so
the "not" carries information. The source follows it with a concrete
example of two IDs committing out of order.

## R10 · Parallel because the content is

> A ping shows that the connection is alive. It does not show that the
> client has received every update.

Kept unchanged. The two sentences share a subject and a verb because they
contrast two conclusions the same evidence might support. The contrast
must survive revision, since it is the distinction the passage exists to
make. Whether it stays two sentences or becomes one ("… shows that the
connection is alive, not that the client has received every update") is
a matter of rhythm, and a revision of the surrounding paragraph may
choose either.

## R11 · Overcorrection

A revision of R5 that a mechanical approach might produce:

> The event is kept. A consumer has not processed it. This is correct. A
> broken consumer is a risk. Events might never be pruned.

Every sentence is short and clear, and the paragraph is worse than the
original. The relationships, which sentence justifies which and what the
risk is a risk to, have been removed, and the reader must rebuild them.
The revision in R5 keeps two sentences joined by "because" and a colon,
which is what the thought needs.

## R12 · A short sentence that earns its place

> An event happens whether or not anything records it. A second refused
> payment that day leaves no trace at all: no email, no log entry, no
> counter. It still happened.

Kept unchanged. The list after the colon is short and concrete. "It still
happened" is three words because it is the point the section rests on,
and it follows the example that makes it true. Compare R7, where similar
closing sentences repeat a point the paragraph has already made.

## R13 · A closing antithesis

> A historical reference stays as it was. The refund concerns the order
> as it was then, even if the order is later merged into another account
> or the customer reopens it. The system's current relations change, and
> the relations an event records do not.

The last sentence restates the first as a balanced maxim. It is true and
well formed, which is why an unguided review kept it, saying that the
antithesis carried the claim. But the paragraph has already made the
claim and shown it with an example, so the antithesis only adds weight.

> A historical reference stays as it was. The refund concerns the order
> as it was then, even if the order is later merged into another account
> or the customer reopens it.

Kept: the claim and the example. Ending on the example lets the reader
apply the rule rather than hear it twice.

## Adding a revision

A new case is worth adding when it teaches something the existing ones do
not: a new problem, a new kind of passage that should be kept, or a case
where the obvious revision is wrong. Reconstruct private material rather
than quoting it. Record what the revision had to preserve and anything
that was reported instead of revised.
