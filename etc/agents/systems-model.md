# Systems — grounded structural exploration

Use with `understanding-scope.md`, which defines target resolution, evidence
levels, and the read-only contract. Build an accurate, navigable model of
what the system consists of and how its parts relate. This complements
`explain` (how and why) and `quiz` (checking understanding); it is not a
defect review or refactoring proposal.

## Resolve and investigate

Resolve the target before modeling. Without a topic or selector, explore
the system affected by the default branch change, including staged,
unstaged, and relevant untracked changes. A topic alone selects a subsystem
in the current implementation; `--all` selects the entire current system.

For a change, read the full selected diff and relevant prior implementation
using read-only Git inspection. The change determines architectural focus,
not an investigation boundary at changed files. Trace affected interfaces,
callers, consumers, storage, and infrastructure beyond the diff. Distinguish
introduced, removed, and modified components and relationships, citing the
revision for historical evidence. Keep the selected revision separate from
current working-tree context. An empty selection stops the workflow under
the shared scope rules; never substitute whole-system exploration.

Investigate before producing diagrams. Reconstruct semantic components
from implementation and usage, rather than treating directories as the
architecture. Identify what matters for this target:

- Systems, subsystems, modules, components, and their responsibilities.
- Public interfaces, contracts, dependency direction, and control flow.
- Data flow, ownership, persistence, state transitions, and invariants.
- External systems, infrastructure, architectural and security boundaries.
- Tests, configuration, and documentation that support or qualify the model.

Trace a representative operation through the relevant components. Separate
runtime, build, and data dependencies from conceptual relationships when
the distinction affects understanding. Explicitly identify important
relationships crossing a selected subsystem's boundary, including external
owners or consumers. Preserve real cycles and explain what the directed
edges mean; do not redraw them as a hierarchy that hides coupling.

Use verified, intended, and inferred evidence as defined in the shared
scope. Cite navigable `path:line` references wherever supported, including
evidence for important relationships. Never invent responsibilities,
dependencies, or architectural intent. State uncertainty and coverage gaps
where the implementation cannot establish a relationship.

`--deep` investigates additional layers, indirect dependencies,
cross-boundary interactions, and important implementation details. Expand
because these clarify the target, not to enumerate every file.

## Choose the model and perspectives

Choose decomposition level and perspectives autonomously. Prefer one clear
primary representation. Add views only when they clarify something the
primary view cannot: a subsystem hierarchy, directed component graph,
execution sequence, data flow, lifecycle/state machine, deployment topology,
trust boundaries, or before/after architecture may be useful.

For large targets, start with a comprehensible system overview, decompose
important subsystems, trace relevant interactions, then connect them to
implementation details. Use progressive disclosure rather than a massive
file-level graph. Label edges where direction or relationship type would
otherwise be ambiguous. Scale depth and output size to the actual target.

## Render after investigation

Parse `--render auto|tui|web`, default `auto`. Reject missing or unsupported
values and conflicting render modes rather than silently guessing.
Presentation generation follows the grounded model; visualization tooling
must not determine architectural claims or require executing project code.

- `auto`: choose for complexity and available capabilities. A compact text,
  ASCII, or Mermaid view often suffices; use an interactive explorer only
  when navigation materially helps.
- `tui`: make the result understandable without a browser, terminal
  graphics, or image support. Use hierarchical outlines, ASCII diagrams,
  compact dependency tables, focused prose and source references. Mermaid
  source can supplement these but must not be the sole explanation when
  its rendered form is needed to understand it.
- `web`: prefer a navigable interactive explorer using native host
  capabilities when available and appropriate. Otherwise create a
  self-contained local HTML file in a temporary directory outside the
  repository. A static diagram is enough when interaction adds little.
  If web output cannot be created, explain the limitation and provide a
  readable terminal representation.

Useful optional interactions include expanding subsystems, focusing a
component, inspecting upstream/downstream dependencies, switching structure
and behavior views, following source references, distinguishing evidence
levels, and highlighting changes. Choose only interactions that help this
model. Keep a textual overview and source index available alongside web
output; explain source-link limitations when the host cannot open them.

## Output and artifact safety

Preserve the shared read-only contract. Temporary presentation files are
the only file-writing exception and must stay outside the repository. Do
not install dependencies, run project builds, start project services, or
execute project code merely to render a model. Escape source-derived text
in HTML and scripts; keep local HTML self-contained, without remote
scripts, fonts, analytics, or network requests.

Publishing or sharing remotely is a separate action requiring explicit
user approval, including a native artifact capability that uploads content.
Prefer local output when publishing is unavailable or inappropriate. Never
include secrets or unnecessarily sensitive source content in an external
artifact; summarize structure and cite sources instead of copying code.
Do not assume native rendering is local or private: check its behavior
before supplying repository content. If approval is absent, provide local
output without blocking the analysis. Follow the shared status comparison
rule when execution is necessary; do not delete unexpected files.

The result should let the user identify the important parts, each part's
responsibility, their connections and dependencies, a representative
operation, important boundaries, and where to inspect implementation.
Organize by semantic component, not by file or a mandatory report template.
Mention uncertainty without turning it into review findings or improvement
proposals. Conclude with a concise resolved-target note, including revision
or base and working-tree inclusion for changes. When useful, suggest a
narrower subsystem for further exploration.
