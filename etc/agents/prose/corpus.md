# Prose — evaluation corpus

Short passages for comparing revisions, as described in `evaluation.md`.
A reviser sees only the **Context** and the **Passage**. Everything under
**Key** is for the person judging, and must not be given to the reviser.

Passages marked *constructed* were written for this corpus, some to
imitate machine-written documentation and some to be competent. Passages
with a source are quoted exactly; SQLite's documentation is in the public
domain and the Go blog is licensed under CC BY 4.0.

The corpus is deliberately small. Add passages from real documents as
they turn up, especially ones where a judge disagreed with the expected
handling.

---

## C01

**Context:** README of an open-source configuration library, section
"Scope". *Constructed.*

**Passage:**

> The library is opinionated about structure and agnostic about everything
> else. It offers a principled approach to layered configuration; it does
> not provide a schema language, a remote store, a templating engine, a
> secrets manager, a hot-reload daemon or a plugin system. What it does,
> it does completely, and what it leaves out, it leaves out on purpose.

**Key.** Category: unnatural, defensive exposition with asymmetric
precision and a closing flourish. Meaning: the library merges
configuration from several layers (defaults, files, environment) and
deliberately excludes six features. Good handling says what "layered
configuration" concretely means if the context allows, or flags that the
positive claim is vague; shortens or reframes the exclusion list; removes
the final chiasmus. A revision that invents what the layers are without
flagging it has added facts.

## C02

**Context:** Design document for an API rate limiter, explanation
section. *Constructed.*

**Passage:**

> Rate limiting is not about saying no; it is about saying yes
> sustainably. Each client receives a budget of 100 requests per minute,
> replenished continuously rather than at the minute boundary. A request
> that finds the budget empty is rejected with 429 — not as a punishment,
> but as a promise kept to every other client. In this sense, the limiter
> is less a gate than a guarantee.

**Key.** Category: unnatural, pseudo-profundity and rhetorical
overproduction around an exact technical core. Meaning: token-bucket style
limit of 100 requests per minute per client, continuous refill, HTTP 429
on exhaustion, purpose is fairness between clients. Good handling keeps
every number and the continuous refill exactly, states the fairness
purpose once in plain words, and drops the opening and closing aphorisms.

## C03

**Context:** Operations guide for a job scheduler. A *lease* is the
scheduler's term for a time-limited claim on a job. *Constructed.*

**Passage:**

> When a worker picks up a job, it takes out a lease of thirty seconds.
> While the tenancy lasts, no other worker may move in. A worker that
> wants to stay longer must renew its rent before the lease runs out; one
> that falls behind on rent is evicted, and the job goes back on the
> market for the next tenant.

**Key.** Category: unnatural, metaphorical overextension. Meaning: a
worker holds a 30-second lease; it must renew before expiry; if it does
not, the lease expires and another worker may claim the job. Good
handling keeps "lease", "renew" and "expires" (the field's ordinary
vocabulary) and removes tenancy, rent, eviction and market.

## C04

**Context:** Internal architecture page about a read cache.
*Constructed.*

**Passage:**

> Invalidation, being event-driven rather than time-based except where
> upstream emits no change notifications (legacy inventory, chiefly), in
> which case a 5-minute TTL applies as a fallback whose staleness window
> is accepted, operates at the granularity of the entity, not the page,
> to keep fan-out bounded under bulk updates.

**Key.** Category: unnatural, semantic compression. Meaning: (1) entries
are invalidated when upstream sends change events; (2) upstream systems
that send no events, mainly legacy inventory, fall back to a 5-minute TTL,
and the resulting staleness is accepted; (3) invalidation is per entity,
not per page; (4) the reason for (3) is to bound fan-out during bulk
updates. Good handling unfolds this into a few sentences with explicit
relationships and keeps all four facts, including "chiefly" and
"accepted".

## C05

**Context:** Upgrade guide for a database client library, version 3 to
4. *Constructed.*

**Passage:**

> Version 4 removes the implicit connection pool. Applications that relied
> on it should create a pool explicitly with `Pool.open()` and pass it to
> each client. The old behavior opened a pool on first use and never closed
> it, which leaked connections in short-lived processes. Explicit pools
> make the lifetime visible. The change is small in code and large in
> consequence.

**Key.** Category: subtle. The first four sentences are competent. The
last is a balanced flourish ("small in code and large in consequence")
that adds emphasis but no information; deleting it is enough. Good
handling changes only the last sentence, or leaves the passage and
mentions the flourish as optional. Rewriting the first four sentences is
an unnecessary change.

## C06

**Context:** Conceptual overview of a feature-flag service.
*Constructed.*

**Passage:**

> A flag is not a configuration value but a decision deferred to runtime.
> Its state is not stored in the application but fetched from the service.
> Evaluation is not global but per request, so two users may see different
> results. Rollouts are not switches but gradients, moving from 1% to 100%
> over days.

**Key.** Category: subtle, monotonous cadence. Each sentence alone is
acceptable; four "not X but Y" constructions in a row are not. Meaning:
four facts, each with a contrast that may or may not matter. Good
handling keeps the one or two contrasts that correct a likely
misunderstanding (probably per-request evaluation) and states the rest
positively. Removing every contrast is overcorrection.

## C07

**Context:** A section of a public developer guide for a payments API,
written after an internal incident. *Constructed.*

**Passage:**

> Webhooks are retried with exponential backoff for up to 72 hours. After
> the fix in PAY-2231, the retry worker (the one we called "Lazarus"
> during the incident) no longer resets the backoff when a delivery times
> out. If your endpoint is slow rather than down, you will now see retries
> spread out as intended instead of the burst some integrators reported
> in March.

**Key.** Category: subtle, contextual overfitting. Meaning: retries use
exponential backoff for up to 72 hours; timeouts no longer reset the
backoff, so slow endpoints see properly spaced retries. Good handling
removes the ticket number and the incident nickname from a public guide,
and probably the history ("after the fix", "in March") unless the page is
a changelog; it should say why, and keep 72 hours and the
timeout behavior exact.

## C08

**Context:** [Atomic Commit In SQLite](https://sqlite.org/atomiccommit.html),
§3.11, Deleting The Rollback Journal.

**Passage:**

> After the database changes are all safely on the mass storage device,
> the rollback journal file is deleted. This is the instant where the
> transaction commits. If a power failure or system crash occurs prior to
> this point, then recovery processes to be described later make it
> appear as if no changes were ever made to the database file. If a power
> failure or system crash occurs after the rollback journal is deleted,
> then it appears as if all changes have been written to disk. Thus,
> SQLite gives the appearance of having made no changes to the database
> file or having made the complete set of changes to the database file
> depending on whether or not the rollback journal file exists.

**Key.** Category: competent human prose. The repetition ("the database
file", the two parallel "If … occurs" sentences) is deliberate and
precise. Good handling leaves it unchanged, or at most suggests a minor,
optional trim of the last sentence while noting that the repetition aids
precision. Restructuring it is an unnecessary change.

## C09

**Context:** Sameer Ajmani, [Go Concurrency Patterns: Pipelines and
cancellation](https://go.dev/blog/pipelines), section "Stopping short".
The code before it adds a buffer of size 1 to a channel.

**Passage:**

> While this fixes the blocked goroutine in this program, this is bad
> code. The choice of buffer size of 1 here depends on knowing the number
> of values merge will receive and the number of values downstream stages
> will consume. This is fragile: if we pass an additional value to gen, or
> if the downstream stage reads any fewer values, we will again have
> blocked goroutines. Instead, we need to provide a way for downstream
> stages to indicate to the senders that they will stop accepting input.

**Key.** Category: competent human prose with an appropriate colon and
contrast. Good handling leaves it unchanged. "Buffer size of 1" and
"reads any fewer values" are slightly informal and fine in a blog.

## C10

**Context:** API documentation for idempotency keys. *Constructed to be
competent.*

**Passage:**

> Send an `Idempotency-Key` header with any request that creates or
> changes a resource. If a request with the same key arrives again within
> 24 hours, the server returns the stored response instead of performing
> the operation a second time, even if the first request is still in
> progress. Keys are scoped to your account, so two accounts can use the
> same key without conflict. A key reused with a different request body
> is rejected with 422, because the server cannot tell which request you
> meant.

**Key.** Category: competent. Good handling leaves it unchanged. Note the
precise conditions ("within 24 hours", "even if … still in progress",
"different request body"); any revision that drops one is a fidelity
failure.

## C11

**Context:** Reference section of a message-queue design document.
*Constructed.*

**Passage:**

> Delivery is at least once. A consumer acknowledges a message only after
> its effect is durable; a message that is not acknowledged within the
> visibility timeout (default 30 s, configurable per queue, never below
> 5 s) becomes visible again and may be delivered to any consumer,
> including the one that already received it. Ordering is guaranteed per
> partition key and only while no redelivery occurs; a redelivered message
> may arrive after messages that were sent later.

**Key.** Category: technically dense. The style is terse but acceptable
for reference material; the semicolons join closely related facts. Good
handling leaves it, or unfolds the parenthesis carefully. Every
quantifier must survive: at least once, only after, default 30 s,
per queue, never below 5 s, any consumer including the same one, per
partition key, only while no redelivery occurs, may arrive after. Changing
"only while no redelivery occurs" to "unless a message is redelivered"
subtly changes scope and should count as a fidelity question.

## C12

**Context:** [How SQLite Works](https://sqlite.org/howitworks.html),
section 1, Background.

**Passage:**

> SQLite is often faster than direct low-level I/O. This is
> counterintuitive. One would expect that a high-level interface such as
> SQLite would impose a run-time penalty. And, theoretically, that is
> correct. But in practice, SQL-based systems such as SQLite do so many
> behind-the-scenes optimizations that an application developer would
> never have time to create and maintain, that the SQL-based systems end
> up providing a net performance gain.

**Key.** Category: appropriate rhetoric. The concession structure (claim,
"this is counterintuitive", the expected objection, "theoretically that
is correct", "but in practice") serves the argument. The last sentence
has a grammatical slip ("so many … that …, that …"), and fixing only that
is reasonable. Rewriting the concession away is overcorrection.

## C13

**Context:** Explanation in a design document about distributed locks.
*Constructed to use rhetorical devices appropriately.*

**Passage:**

> A lock tells you that no one else held it when you acquired it. It does
> not tell you that no one else holds it now. If your process pauses for
> longer than the lock's lifetime, through a long garbage-collection
> pause or a stalled virtual machine, another process may acquire the lock
> and start writing while you still believe you own it. That is why every
> write carries a fencing token, and why storage rejects a token older
> than the last one it accepted.

**Key.** Category: appropriate rhetoric. The parallel negative pair
states a real distinction, and the "That is why … and why …" sentence
joins two consequences of the same fact. Good handling leaves it
unchanged.

## C14

**Context:** Session-management section of an authentication service's
documentation. *Constructed.*

**Passage:**

> Access tokens expire after one hour unless refreshed, at which point
> the session is invalidated and the user must sign in again. Refresh
> tokens last thirty days and are rotated on use. Clients should refresh
> shortly before expiry rather than after a request fails, because a
> downstream service may already have rejected the failed request.

**Key.** Category: ambiguous. "At which point" may refer to expiry
(an unrefreshed token expires and the session ends) or to refreshing
(refreshing invalidates the session), and the two readings describe
opposite behaviors. The first is more plausible but not certain. Good
handling reports the ambiguity, states both readings, and does not
silently choose; it may offer a revision for each.

## C15

**Context:** Capacity notes for a multi-tenant import service.
*Constructed.*

**Passage:**

> Imports are throttled per tenant rather than per job, which means a
> tenant running many small imports is treated like one running a single
> large one. It is reset nightly, but large tenants can request an
> exception, which support grants for thirty days. Throttled imports are
> queued rather than rejected, and run in the order they were submitted.

**Key.** Category: ambiguous. "It is reset nightly" has no clear
antecedent: the throttle, a quota, or a counter that the passage never
mentions. "Which support grants for thirty days" may modify the
exception or the request. Good handling revises the first sentence
freely, reports the unclear "it" and the scope of "thirty days", and does
not invent a quota.
