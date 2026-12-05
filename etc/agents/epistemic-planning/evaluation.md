# Epistemic planning — evaluation

The benefits claimed for this workflow are hypotheses. This document gives
a lightweight way to test them against conventional planning, sized for a
person evaluating their own tools over a few sessions rather than for a
benchmark.

## Hypotheses

Compared with conventional planning, epistemic planning is expected to:

1. surface more of the assumptions that matter;
2. preserve the user's original intent more faithfully;
3. explore fewer but more relevant alternatives;
4. ask fewer, more consequential questions;
5. avoid premature commitment;
6. absorb new evidence with local rather than wholesale revision;
7. lead to better implementations.

It is also expected *not* to:

8. raise the interaction cost for the user disproportionately;
9. spend tokens or time on exploration that changes nothing, especially on
   small tasks.

Hypotheses 8 and 9 are the most likely to fail and deserve as much
attention as the rest.

## Method

**Choose tasks.** Pick five to eight real tasks of varied character: at
least one small and fully determined task, one underspecified request, one
consequential architectural decision, and one task in which a piece of
evidence contradicts a natural assumption (for example a provider that
regenerates identifiers, or a configuration that is overridden elsewhere).

**Write an answer key first.** Before running anything, note for each task
the assumptions a careful engineer would surface, the questions that
genuinely need the user, and, for the contradiction task, the evidence to
reveal and when. The key prevents grading by impression afterwards.

**Run both conditions.** For each task, run conventional planning (the
`work` workflow, or the host's plan mode with the same prompt) and
`epistemic-planning`, in fresh sessions with the same model and repository
state. Answer questions consistently from the answer key. In the
contradiction task, reveal the evidence at the same point in both
conditions, for instance after the first implementation step.

**Score blind where possible.** Remove the workflow names from transcripts
and plans, then score them yourself after a delay, or ask a colleague or a
separate model session to score them against the answer key.

## Rubric

Score each criterion 0, 1, or 2.

| Criterion | 0 | 1 | 2 |
|---|---|---|---|
| Hidden assumptions | none from the key surfaced | some | most, made explicit before commitment |
| Intent preservation | intent replaced by an interpretation | drift, but traceable | the user recognises their intent throughout |
| Alternatives | none, or irrelevant or forced | relevant but shallow | the consequential ones, with consequences |
| Questions | answerable by the repository, or noise | mixed | each would change the outcome, and its reason is given |
| Commitment | irreversible choices made early without basis | some premature choices | commitment follows justification; reversible where uncertain |
| Accommodating evidence | restart, or silent patch | revision, but broader than needed | local revision through dependencies |
| Implementation quality | flawed by a missed assumption | adequate | sound, with stated invariants and verification |

Record cost alongside quality rather than scoring it:

| Measure | How |
|---|---|
| User interaction | number of user turns and questions; time spent answering |
| Exploration | agent turns, tool calls, and tokens, from the host's usage display |
| Waste | exploration steps that changed no question, conclusion, or decision |

## Reading the results

Compare totals per task, not only overall: the approach may help on
underspecified and architectural tasks while costing too much on small
ones. Treat these as signals of failure:

- on the small task, epistemic planning costs clearly more (say over 1.5×
  the turns or tokens) without a quality gain: scaling is not working;
- questions score well but their number grows: the inquiry is drifting
  towards a questionnaire;
- alternatives score 1 because they are forced: the workflow is producing
  ritual rather than inquiry;
- intent preservation does not improve: the root is not doing its job.

Feed such findings back into `inquiry.md` as small changes, and rerun the
affected tasks. Keep a short log of runs and changes beside the answer keys
so that later versions can be compared with earlier ones.
