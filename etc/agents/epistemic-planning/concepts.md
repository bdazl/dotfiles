# Epistemic planning — concepts

This document explains the ideas behind `inquiry.md`. The operational rules
live there; this text explains why they take the form they do. Nothing here
is required at runtime, and none of the ideas is an implementation
technology: each is borrowed only as far as it improves how an agent
reasons with a person about an unclear problem.

## 1. The failure being addressed

Consider the request:

> Add caching to the report endpoint.

A conventional planner decomposes it at once: choose a cache, key on the
request parameters, set a time-to-live, invalidate on writes. Every step is
reasonable, and the plan may still be wrong. Perhaps the endpoint is slow
because of a single unindexed query, and caching would hide the cause.
Perhaps reports must reflect writes immediately, and any time-to-live
violates an unstated requirement. The plan silently committed to the
assumptions *slowness is inherent* and *staleness is acceptable*.

The problem is not a lack of intelligence in the steps. It is the shape of
the process:

```
Intent → Plan → Implementation
```

The plan is created before the assumptions it depends on are visible, so
nobody can examine them. Epistemic planning inserts an explicit model of
what is known between intent and action, and lets action feed back into it:

```
Intent → Evolving problem model → Justified action
                  ↑                     │
                  └──── Feedback ───────┘
```

## 2. Knowledge has status

The first idea is modest: different claims have different standing, and
the model should never lose track of which is which.

```
"Reports feel slow"                      expressed by the user
p95 latency is 4.2 s (metrics dashboard) observed
The ORDER BY query dominates (profile)   inferred from observation
Reports may be up to a minute stale      assumed
Do auditors read reports live?           uncertain
Keep reports strictly fresh              decided, by the user
```

Most planning errors are promotions without warrant: an assumption treated
as a requirement, an inference treated as an observation, an agent's
interpretation treated as the user's words. Giving each status its own
kind of object makes promotion an explicit act. An assumption becomes
established only when evidence arrives or someone decides.

The user's original words have a special role. They are the root of the
inquiry and never change. Everything else is a refinement that must remain
traceable to them, so that the user can recognise their own intention in
the developed model.

## 3. Conclusions remember their reasons

An assumption-based truth maintenance system (ATMS) records, for every
derived belief, the sets of assumptions under which it holds. The useful
lesson for an agent is not the algorithm but the bookkeeping:

```
A1  staleness up to a minute is acceptable
A2  reports are read far more often than written
C1  a TTL cache is sufficient          ⇐ A1, A2
C2  no invalidation hook is needed     ⇐ A1
```

If the user later says that auditors need fresh reports, `A1` falls, and
the record shows precisely what falls with it: `C1` and `C2`, but not
anything resting on `A2` alone. Without these links an agent must either
re-plan from scratch or, worse, keep conclusions whose reasons are gone.

## 4. Two structures: time and compatibility

It helps to separate two questions that are easy to conflate:

1. **How did our knowledge develop?** This is a matter of time.
2. **Which assumptions can hold together, given what we know now?** This
   is a matter of structure at a single moment.

### Compatibility at a moment

Let `B` be the background knowledge accepted at the moment, and `A` the
assumptions identified so far. Call a set of assumptions *compatible* when
it is consistent with `B`. The compatible sets form

```
K(B) = { S ⊆ A | B ∪ S is consistent }
```

If a set is compatible, so is every subset of it: removing assumptions
cannot create a contradiction. A family of sets closed under taking subsets
is an *abstract simplicial complex*, and the vocabulary fits the
situation well:

- Each assumption consistent with `B` on its own is a **vertex**.
  An assumption refuted by the background alone is not even a vertex.
- Each compatible set is a **simplex**. Two simplices that share a
  **face** share a common foundation.
- The **maximal** simplices are the candidate worlds: compatible sets that
  cannot be extended by any further known assumption.
- The **minimal non-simplices** are the smallest incompatible sets. In ATMS
  terms they are *nogoods*.

A small example. A job synchronises records from an external provider, and
the background includes one observation: users already edit these records
locally. Three assumptions are on the table:

```
A1  the provider is authoritative
A2  local edits must survive the next sync
A3  raw provider responses are retained
```

The only conflict is `{A1, A2}`: if the provider is authoritative, the sync
brings local state back to the provider's, and local edits are lost. The
complex has two maximal simplices:

```
W1 = {A1, A3}    mirror the provider; local edits are scratch only
W2 = {A2, A3}    provider data are observations; local state is ours

     A1 ───── A3 ───── A2
         W1        W2
```

The worlds are two edges meeting at the vertex `A3`. That vertex is the
common foundation: whichever world prevails, raw responses are kept, so
retaining them is safe to build now.

Two practical consequences follow.

**Conflicts are the economical record.** A simplicial complex is fully
determined by its minimal non-simplices. Writing down the few minimal
conflicts therefore captures the whole compatibility structure implicitly,
while listing worlds grows combinatorially. This is why `inquiry.md` asks
for minimal conflicts and never for an enumeration.

**Conflicts are where hidden assumptions live.** Asking *why* `{A1, A2}` is
incompatible exposes a further premise: that a sync overwrites local state
rather than merging into it. Making that premise explicit as

```
A4  a sync overwrites local state
```

changes the conflict to `{A1, A2, A4}`, and the complex gains a world that
was invisible before: `{A1, A2, A3}`, in which the provider is
authoritative for the data it supplies while local edits persist as an
overlay. The old worlds survive as `{A1, A3, A4}` and `{A2, A3, A4}`.

All of this is a way of thinking, not a computation. Consistency here is
judged by reasoning about the domain; it is not formally verified, and the
agent should never claim otherwise.

### Development over time

Knowledge states follow one another as the inquiry proceeds, and the
complex changes with them. Adding background knowledge can only remove
simplices, since more facts allow fewer consistent combinations. Newly
identified assumptions add vertices. Retracting something once believed,
because an observation turns out to be mistaken, can restore simplices
that had been excluded. The history is therefore not a steady narrowing;
it may widen again.

That is why the model keeps a revision log separate from its conflicts.
The conflicts describe the present structure. The revisions explain how it
arose, which is what makes a later reversal intelligible to the user.

## 5. Competing explanations

Abductive reasoning infers the best available explanation from incomplete
evidence. Its discipline is to keep several explanations alive until
evidence separates them, and to seek the evidence that would. In the model,
competing hypotheses are assumptions that conflict with one another, and
the most valuable investigation is the one whose outcome they predict
differently.

## 6. Which question is worth asking

Decision theory measures the value of information by how much an answer
could improve the decision that follows. Exact calculation is rarely
possible, but its factors give a practical ranking:

- Does the answer separate live worlds, or would every world proceed alike?
- How many decisions depend on it?
- How costly is a wrong assumption, and how reversible is the choice?
- How expensive is the answer, and who can provide it?

A question that changes nothing is noise, however natural it sounds. A
question the repository can answer should not be put to the user. A
question about the user's values or domain may be the most valuable step
in the whole inquiry, and deserves enough context for an informed answer.

## 7. Levels of abstraction

Predictive world models such as JEPA learn to predict in an abstract
representation rather than at the level of raw detail, so that prediction
concerns what matters rather than every pixel. The analogy, and it is no
more than an analogy, is to reason about consequences at the highest level
that still preserves the relevant distinction:

```
Intent and desired capabilities
             ↕
Domain model and system semantics
             ↕
Architecture and component responsibilities
             ↕
Implementation and operational behaviour
             ↕
Concrete system observations
```

The difference between `W1` and `W2` above is a difference of data
ownership. It is visible at the domain level and costs a few sentences to
explore there. Explored at the level of tables and interfaces it would cost
far more and obscure the point. Movement also runs upward: an observation
at the bottom, such as an unexpected provider behaviour, can invalidate an
interpretation at the top.

## 8. Commitment as late as is useful

Partial-order planning taught a principle of least commitment: order and
bind steps only when something forces the choice. The inquiry applies the
same principle to interpretation. Decide what must be decided, build on the
shared foundation, prefer reversible choices where uncertainty remains,
and let convergence be partial. Progressive disclosure applies the same
idea to presentation: show the view the moment needs, not the whole model.

Delay is not a virtue in itself. When further inquiry has diminishing
value, the model should be turned into a conventional plan, carrying its
rationale with it.

## 9. Counterfactuals

"What would follow if we chose the other alternative?" is a request for
counterfactual reasoning: hold the shared foundation fixed, replace the
divergent assumptions, and predict the consequences. Because conclusions
record their support, this is a local operation on the model rather than a
fresh plan.

## 10. Status of the approach

The claims in this document are hypotheses about how agents and people
plan better together, not established results. `evaluation.md` describes a
lightweight way to test them against conventional planning, including the
ways the approach might fail: excess exploration, extra interaction cost,
and ceremony on problems that never needed it.
