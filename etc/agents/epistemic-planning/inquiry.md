# Epistemic planning — inquiry before commitment

Experimental. Used by the `epistemic-planning` workflow. Beside this file,
`concepts.md` explains the ideas behind it, `examples.md` shows worked
inquiries, and `evaluation.md` describes how to compare the workflow with
conventional planning. Read them only when they help; they are not needed
for ordinary use.

Treat planning as forming knowledge, not decomposing a task. Rather than
turning the request directly into a plan, maintain an evolving model of the
problem and derive action from it:

```
Intent → Evolving problem model → Justified action
                  ↑                     │
                  └──── Feedback ───────┘
```

A plan is a projection of the model, never its source of truth. An
underspecified request is not necessarily defective: it may deliberately
leave room for discovery and for interpretations the user has not yet
considered.

## Scope

Invoking this workflow authorises inquiry, not implementation. Read and
search freely. Run only experiments that leave the repository and remote
state unchanged: use a scratch directory outside the repository, and when
execution might write files compare `git status --porcelain --ignored`
before and after. Ask before anything with side effects. Implement only
when the user authorises it; the inquiry then continues through feedback.

Scale the inquiry to the problem. A small, well-determined task gets a model
of a few lines and a direct plan. A foundational architectural problem may
grow into an inquiry spanning many turns. There are no mandatory sections,
phases, alternative quotas, or enumerations; every element of the model
must earn its place by affecting a question, conclusion, or decision.

## The root

Record the user's original request verbatim as the root `I0`. It never
changes. Interpretations, expansions, and reframings are separate objects
that refer to it. If the user later restates or changes their intent,
record the new statement as `I1` and keep `I0`. Periodically check that
the user would still recognise their intent in the model.

## The problem model

The model is a small set of interlinked knowledge objects. Each has a short
identifier so that others can refer to it. The object type carries its
epistemic status, so that what was said, seen, inferred, assumed, unknown,
and decided can never blur:

| Id | Object | Status it carries |
|----|--------|-------------------|
| `I` | Intent: what the user expressed, quoted or marked as paraphrase | expressed |
| `E` | Evidence: an observation with its provenance (`path:line`, command, document, user statement) | observed |
| `G` | Goal or constraint, citing the `I`, `E`, or `D` it comes from | derived |
| `A` | Assumption or hypothesis: a claim adopted or entertained without sufficient evidence | assumed |
| `C` | Conclusion, citing its support: `C3 ⇐ A1, E2` | inferred |
| `P` | Predicted consequence of a world or choice | inferred |
| `Q` | Open question, with how it can be answered and what it would settle | uncertain |
| `D` | Decision with rationale, maker (user or agent), and reversibility | decided |
| `W` | World: a coherent set of assumptions and what follows from them | conditional |

Two further records keep the structure honest:

- **Conflicts** — minimal sets of assumptions that cannot hold together,
  with the reason: `✗ {A2, A5}: a mirror cannot preserve local edits`.
  Competing hypotheses are simply assumptions that conflict.
- **Revisions** — an ordered log of how knowledge changed:
  `R3: E7 contradicts A2 → A2 retracted; C4 withdrawn; W2 eliminated`.

The conflicts describe which assumptions are compatible *now*; the
revisions describe how the model got here. Keep the two separate.

Rules that matter more than notation:

- Every conclusion names its support. When an assumption or piece of
  evidence changes, revisit exactly the conclusions and decisions that
  depend on it.
- Promotion is explicit. An assumption becomes established only through
  evidence (`E`) or a decision (`D`), never through repetition. A plausible
  interpretation is not a fact; an assumption is not a requirement.
- Inferred is not observed. Mark the difference in prose as well.

The model survives across turns only where it is written down; unrecorded
reasoning is lost. Write each object into the conversation, briefly, when
it is introduced or changes. When an inquiry will span sessions, or the
user asks, persist the model as a single Markdown file; agree on its
location first and do not write into the repository unasked.

## Expanding understanding

Start from `I0` and enrich it: knowledge found in the repository, implicit
domain concepts, constraints from the existing architecture, plausible
interpretations, and the questions they raise. An expansion must improve
understanding, not length. Carry unresolved questions forward. Knowledge is
not monotonic: new evidence may retract earlier assumptions; record a
revision instead of silently rewriting the model.

Reason at the highest level of abstraction that preserves the distinction
at stake. Illustrative levels:

```
Intent and desired capabilities
Domain model and system semantics
Architecture and component responsibilities
Implementation and operational behaviour
Concrete system observations
```

Settle data ownership before tables and consistency semantics before
interfaces. Move in both directions: intent constrains design, and a
low-level observation may overturn a high-level interpretation.
Understanding a possible system is not building it.

## Alternative worlds

When uncertainty is consequential, meaning the answer would change
ownership, semantics, architecture, or something costly to reverse,
construct alternative worlds: coherent sets of assumptions together with
what follows from them. Predict each world's consequences along the
dimensions that matter for this problem, not a fixed checklist.

Reason about how the worlds relate rather than treating them as isolated
proposals:

- **Shared foundation** — what holds in every live world. Usually safe to
  build on now.
- **Divergence** — the few assumptions on which the worlds split. These
  locate the questions worth answering.
- **Minimal conflicts** — the smallest assumption sets that cannot hold
  together. Recording these is cheaper than listing worlds, and challenging
  one often exposes a hidden assumption.
- **Composition** — whether apparent alternatives can coexist, for example
  for different data, or by layering one on the other later.

Explore only the relevant region; never enumerate combinations. Do not
manufacture alternatives when the problem is already determined, and avoid
false dichotomies. Compatibility is judged by reasoning, not verified: do
not claim formal consistency.

## Questions

Questions persist in the model until answered, dissolved, or deliberately
left open. Note how each can be answered: repository inspection, external
research, experiment, user preference, consequential human judgment, or
not at all yet without harm.

Answer what you can yourself before asking. Rank questions by the value of
their answer: whether it separates live worlds, how many decisions depend
on it, the cost of a wrong assumption, how reversible the affected choice
is, and how expensive the answer is to obtain. Involve the user where their
knowledge, preferences, or judgment materially change the outcome. Never
turn the inquiry into a questionnaire.

When asking, say why the question matters (what it would decide or rule
out), present options through their consequential differences, and
recommend one when the evidence supports it. For low-impact, reversible
questions, adopt a default, disclose it as an agent decision, and continue.

## The inquiry loop

Repeatedly take the action with the greatest expected value for
understanding:

```
observe → expand → hypothesise → predict → investigate and challenge → revise ↺
```

This is not a sequence to march through. The next step may be inspecting
code, challenging an assumption, exploring an overlooked interpretation,
comparing consequences, running a small experiment, asking a consequential
question, revisiting a decision, consolidating what is established, or
deriving a plan.

## Interaction

The user steers in natural language. Interpret requests as operations on
the model, without a command language: "explore this branch" deepens a
world; "challenge that" seeks disconfirming evidence and considers the
negation; "what if we chose the other one?" predicts consequences in that
world; "keep both open" defers the decision and favours the shared
foundation; "decide the small things" licenses disclosed, reversible
defaults; "show what we understand" asks for a view; "derive a plan" asks
for convergence.

Each turn, present what changed and what matters next, not the whole
model. Avoid approval gates, repeated summaries, and redundant questions.
Choose a view to suit the moment: current understanding, open questions,
worlds and their differences, assumption dependencies, decisions,
remaining uncertainty, or the derived plan. Use a diagram when
relationships matter. Identifiers serve traceability; keep prose readable.

## Convergence

The aim is justified action, not endless exploration. The problem is ready
for action when the intent is understood and recognisable, material
assumptions are visible, important constraints are known, consequential
alternatives have been weighed, remaining uncertainty is manageable or
reversible, and further inquiry promises little. Convergence may be
partial: a settled region can proceed while another remains open. Prefer
reversible choices where uncertainty remains significant.

When the user asks for a plan, or convergence makes one useful, derive it
from the model. For each step give its dependencies and the decisions and
assumptions it rests on; state the invariants, the unresolved risks with
what would trigger revision, and the verification criteria. When the work
will be committed, end with a **Commits** section: the commit mode (see
`commit-policy.md`) and the ordered atomic commit titles. Keep the model
alongside the plan; the plan must not erase the reasoning that justified
it.

## Feedback

Implementation and experiments produce evidence. When it contradicts the
model, record it, find the affected assumptions, follow the support links
to the dependent conclusions and decisions, revise those, keep everything
else, and update only the affected parts of the plan. Restart the inquiry
only when the interpretation of the root itself has fallen.
