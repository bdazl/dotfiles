# Epistemic planning — worked examples

Three inquiries, each contrasted with what conventional planning would
produce. They show how understanding develops, so intermediate states
matter more than the final plan. Repository details are illustrative.
The identifiers follow `inquiry.md`; a real inquiry would show the user
less notation and more prose.

## 1. An underspecified request

> **I0** Build a periodic job in waveformd that collects data from an
> external provider, analyses it, and performs relevant updates.

### The conventional plan

1. Add a scheduled task.
2. Write a provider client.
3. Parse responses into domain types.
4. Analyse the data.
5. Upsert the results into the database.
6. Add tests.

Each step is sensible, yet step 5 has silently decided what "relevant
updates" means: local rows are overwritten with provider state. That
decides who owns the data, without anyone having been asked.

### First turn: observe and expand

Inspection establishes a few facts:

```
E1  waveformd schedules work through internal/sched (runner.go:40)
E2  stations.calibration is edited by users in the admin UI (admin/stations.go:112)
E3  there is no existing provider client
```

The least determined phrase in `I0` is *relevant updates*. Together with
`E2` it raises a consequential question: when the provider and waveformd
disagree, who is right? Two coherent answers exist.

```
W1  A1: the provider is authoritative; local state converges to it
W2  A2: provider data are observations; waveformd derives its own interpretation
```

Their consequences differ at the domain level, before any table is chosen:

| | W1 · provider authoritative | W2 · external observations |
|---|---|---|
| Data ownership | provider | waveformd |
| Persistence | current state suffices | observations kept; interpretations derived |
| Sync semantics | converge, overwrite | append, re-derive |
| Failure handling | retry until converged | a missed fetch is a gap in evidence |
| Reproducibility | not needed | analyses can be replayed |
| User modifications | overwritten (✗ with `E2`) | preserved |
| Long-term autonomy | coupled to the provider | independent |

Two structural observations matter more than the table:

- **Shared foundation.** Both worlds schedule through `internal/sched`, and
  both tolerate retaining raw responses with their fetch time: `W2` needs
  them, `W1` merely does not use them. That part can proceed now.
- **Conflict.** `✗ {A1, A3}` where `A3` is *user calibrations survive a
  sync*. `E2` makes `A3` likely but does not establish it.

The question that separates the worlds is a domain judgment only the user
can make, so the agent asks it, with its reason:

> When the provider and a user disagree about a station, who is right? This
> decides whether the job overwrites local data or derives from it, and
> with that the schema, failure handling, and whether analyses can be
> replayed. The admin UI lets users edit calibrations, which suggests local
> ownership of at least those.

Smaller questions are settled as disclosed, reversible defaults:
`D1 (agent, reversible)`: run hourly, configurable.

### Second turn: the answer composes the worlds

> The provider is right about readings. Our users are right about
> calibration.

This is neither `W1` nor `W2`. Authority is partitioned by data, so the
alternatives compose:

```
D2 (user)  readings: provider-authoritative; calibration: locally owned
R1         W1, W2 → W3 = {A1 for readings, A3, raw retention}
C4         derived values are computed from provider readings and local calibration  ⇐ D2
```

### Derived plan

1. Fetch and store immutable raw snapshots through `internal/sched`.
   Rests on the shared foundation.
2. Parse snapshots into readings. Rests on `E3`.
3. Upsert readings keyed by provider reading ID. Rests on `D2` and on
   `A4`: *provider reading IDs are stable* (not yet verified).
4. Derive calibrated values from readings and local calibration. Rests on
   `C4`.

Invariants: raw snapshots are never modified; the job never writes
calibration. Risk: `A4` is unverified; step 1 produces the evidence to
check it. Verification: replaying stored snapshots reproduces derived
values exactly.

The plan is longer than the conventional one by a few lines, and every
line can be traced to a reason. Example 3 shows that this pays off.

## 2. A consequential architectural decision

> **I0** Let field technicians use the inspection app without
> connectivity.

### The conventional plan

Choose an offline-first library, store inspections locally, and sync with
last-writer-wins on reconnect. The plan commits to silent data loss under
concurrent edits without stating it.

### Assumptions and their conflicts

```
E1  the server uses optimistic locking on inspections (api/inspections.go:58)
A1  an inspection is edited only by its assigned technician
A2  supervisors may amend an inspection while its technician is offline
A3  no edit is silently lost
A4  technicians never resolve merge conflicts
A5  the server remains the authority for inspection state

✗ {A1, A2}      contradictory by definition
✗ {A2, A3, A4}  concurrent edits to one field must be resolved by someone
```

Recording the two conflicts determines the worlds; there is no need to
enumerate combinations:

```
W1 = {A1, A3, A4, A5}   single writer: a local outbox replayed on reconnect
W2 = {A2, A3, A5}       concurrent edits; technicians resolve conflicts
W3 = {A2, A4, A5}       concurrent edits; last writer wins, edits may be lost
```

`A5` holds in every world. A local store with an outbox, reconciled through
the existing optimistic locking, is the shared foundation and can be
designed at once.

### Challenging a conflict

Why is `{A2, A3, A4}` incompatible? Because a conflict has to be resolved
by someone, and the argument tacitly assumed

```
A6  a conflict is resolved by whoever syncs second
```

Nothing in `I0` requires `A6`. Without it, conflicts could be queued for
the supervisor in the web console. The record changes, and a new world
appears:

```
R1  ✗ {A2, A3, A4} → ✗ {A2, A3, A4, A6}
W4 = {A2, A3, A4, A5}   concurrent edits; supervisors resolve conflicts
```

`W4` keeps every edit and spares technicians, at the cost of a supervisor
conflict queue. It was invisible until the conflict was questioned.

### The valuable question

The worlds now diverge chiefly on `A1` versus `A2`, a fact about the domain
that the code cannot reveal. It has the highest value of any open question:
under `A1` no merge machinery is needed at all.

> Do supervisors ever amend an inspection while it is still in progress?
> If never, offline support reduces to a replayable outbox. If sometimes,
> conflicts must be resolved somewhere; the supervisor console would avoid
> both data loss and burdening technicians.

> Rarely, but it happens, usually to correct a meter reading.

```
D1 (user)  adopt W4
```

Convergence is partial. The offline store, outbox, and conflict detection
are settled and can be planned. What the supervisor sees in the conflict
queue remains an open question that does not block that work.

## 3. Evidence invalidates an assumption

This continues example 1 after the user authorised implementation.

### The observation

While implementing step 1, the agent compares two stored snapshots:

```
E7  the same reading appears under different provider IDs in consecutive
    snapshots; the provider regenerates IDs on each export
```

### Local revision

`E7` contradicts `A4`. The support links say exactly what is affected:

```
R2  A4 retracted
    step 3 (upsert by provider ID)  ⇐ A4    withdrawn
    unique index on provider_id     ⇐ A4    withdrawn
```

Everything else stands: the ownership decision `D2`, the scheduler, the
calibration invariant. The retained raw snapshots, adopted only because
both worlds tolerated them, now make it possible to reprocess the data
under a corrected identity.

A new question replaces the retracted assumption, and it is one the agent
can answer itself:

```
Q6  what identifies a reading?            answerable by experiment
E8  (station, channel, timestamp) is unique across all 30 stored snapshots
A7  readings are identified by (station, channel, timestamp)   ⇐ E8
```

`A7` is still an assumption: thirty snapshots are evidence, not proof. The
revised plan therefore guards it:

```
3'  Upsert readings keyed by (station, channel, timestamp).        ⇐ A7
    New invariant: a batch containing a key collision is rejected and
    reported, so that a failure of A7 is observed instead of corrupting data.
```

Only one step and one invariant changed. A conventional plan, which
records no reason for keying on provider IDs, would leave the agent either
to patch the step without checking what else depended on the old key, or
to re-plan from the beginning.
