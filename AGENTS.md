# AGENTS.md — contributor & agent guide

This repo holds the manuscript for *The Incompleteness of Observation*:

- `papers/` — the technical papers (`SM`, `GR`, `Substratum`, `Structure`, `Main`, …).
- `book/`   — the book chapters and the consolidated `The-Incompleteness-of-Observation-FULL.*`.
- `build.sh` — the canonical build script, at the repo root.

**This file is the single rules-and-method document in the repository.** The full working
methodology — session journal, operational state, long-form case studies, reference cards, task
queue — lives in the project's private records; what is here is the operative distillate, and it
is the document an agent loads at the start of a session. Keep it free of journal citations,
work-plan detail, per-cluster confidence figures, and engagement strategy: the repo is public, so
anything added here is published whether or not it is typeset.

Before drafting or reviewing a research plan, follow the accountable Issue's links to dependency
indexes and planning guides. Also search this repository for `is:issue is:open in:title "planning guide"`.
Use each applicable guide's stated scope to identify prior results, check the evidence and explain
what changes the proposed test. If no guide applies, continue from the accountable Issue and its
sources. After acceptance, the designated writer updates the relevant guides and checks whether a
synthesis is due. A guide grants no execution or merge authority (§§A.45, A.47, A.50).

The build has one entry point — `sh ./build.sh <papers…|--book>` — detailed in the build
recipe below; dropped glyphs are a hard failure. There is no other build step.

---

## RULE — Governing principle: truth-seeking; hard-to-vary revisions (§A.29)

**The project's goal is truth about nature — good explanations in Deutsch's sense: hard to vary,
reaching beyond the data they were built on, open to criticism** (*The Beginning of Infinity*).
The framework's survival is subordinate to it. A route closed by controlled computation is
progress of the same kind as a route opened, and is recorded with the same care; sunk cost
confers no protection, and "the framework needs this to be true" is never an argument.

- **Computational verdicts print only over green controls.** Preregister the decision *rule*,
  not the expected numbers; generate verdict text from the measurements. A verdict rendered
  over a failed control is void.
- **Layer-0 revisions must be hard to vary:** state *in advance* the existing results the
  revision preserves (these become its controls); deliver at least one independent prediction
  or postdiction beyond the problem it was built to fix; reject any variant that can be
  adjusted to fit any outcome.
- **The substratum follows the most basic rules consistent with observation, and no more.**
  Every posit of the substratum model — the posit ledger of `papers/Main.md`, including
  the lattice and its coupling range, the form of the update and
  the measure selection — is a hypothesis that may be false, not a fixed part of the framework.
  A posit is kept only where observation forces it or a stated result needs it; it records why it
  was chosen, and a weaker alternative is sought wherever one may exist. What counts as "most
  basic" is fixed by a criterion stated in advance, never chosen once the outcome is known. A
  posit added because the framework needs it, rather than because observation requires it, is
  judged by the Layer-0 test above. (Adopted 2026-11-20 by owner decision, `amaybaum`.)
- **Introduce, then challenge.** Do not prohibit the introduction of new scientific assumptions
  merely because they lack an independent derivation. Introduce assumptions explicitly when they
  enable meaningful theoretical progress, record which results depend on each, and subsequently
  investigate their necessity, sufficiency, derivability and eliminability. Each introduced
  assumption is a named hypothesis with a stated status, subject to the Layer-0 test above where it
  alters the substratum. Never present an assumed result as an independently derived result.
  A physical assumption begins from the physical property it describes, stated before its
  mathematical representation, and carries a stated level of support at each of three levels:
  mathematical (consistent and productive), physical (independently motivated, or with a
  plausible mechanism) and empirical (supported by observation, including observed confirmation
  of its distinctive predictions). Its ability to produce a desired result is not physical justification, an
  independent prediction is not empirical confirmation, and mathematical consistency is not
  physical justification. An assumption lacking physical justification may be investigated
  provisionally, but is not presented as physically established. This
  complements the rules above and replaces no other rule of this file; it governs research units
  authorized after its adoption, and leaves existing authorizations and preregistrations unchanged.
  (Adopted 2026-11-30 by owner decisions, `amaybaum`.)
- **External description and embedded observer.** Every investigation of physical observation,
  information, measurement, prediction, computation, communication or operational access
  distinguishes two perspectives.
  - *External (Laplace's demon).* An idealized analyst has complete mathematical access to the
    specified microscopic or other complete description: its states and evolution and, where they
    exist and are well defined, its hidden variables and counterfactual histories. This is an
    analytical idealization. It implies neither that such an observer exists, nor that the world is
    deterministic, nor that every quantity is computable, nor that arbitrary interventions are
    available.
  - *Embedded.* An observer is a physical subsystem of the universe under investigation. What it
    can acquire, retain, process, compare, communicate and use is evaluated through operations
    physically admissible under the dynamics that also govern the systems it observes, with the
    materials, interactions and resources available to it.

  Where relevant, keep apart information that is (1) present in the microscopic state,
  (2) identifiable or reconstructible by the external analyst, (3) physically accessible to an
  embedded observer, (4) retainable, combinable, processable and communicable by it, (5) usable for
  its later decisions and interventions, and (6) repeatedly and sustainably obtainable under stated
  conditions. These are distinct questions, not necessarily an ordered hierarchy. A claimed step
  from one to another needs its own argument, construction or theorem, with its additional
  assumptions named. None of the following steps is valid by itself:

  - from microscopic dependence to operational signalling;
  - from the mathematical existence of a measurement, transformation, preparation or procedure to
    its physical implementation;
  - from mathematical distinguishability, reversibility or computability to physical
    distinguishability, recoverability or feasible computation;
  - from each of several answers or facts, counterfactual ones included, being defined or
    separately obtainable to all of them being accessible together;
  - from information in the microscopic state to a physical record of it;
  - from operational inaccessibility to the destruction of microscopic information;
  - from the failure of one apparatus to a limit on every embedded observer;
  - from a prediction by the external analyst to one an embedded observer can obtain and use in time.

  A claim of physical possibility identifies the kind of operation and observer, and the
  preparations, resources, controls and mechanisms needed, separating what is supplied from what
  the model realizes or derives. A supplied capability is an assumption: a conclusion resting on it
  is stated as conditional on it. A claim of physical impossibility covers the relevant class of
  physically admissible observers, including permitted improvements, auxiliary systems,
  composition, adaptive strategies, retained records and later interactions. It states that class
  and its basis, in the dynamics or in a named assumption; a result for a narrower class claims
  only that class. A limit on access introduced to obtain a wanted result is an assumption, not a
  finding. Conditions on resources, geometry, preparation, causal structure, interventions,
  precision or time are stated with the claim.

  How the two perspectives are related is itself an object of investigation. They may coincide in
  some domain or differ. Neither is taken for granted, nor is it taken for granted that
  every microscopic distinction is accessible, that determinism implies operational
  predictability, or that limited access produces, or suffices to select, quantum mechanics. Each
  may be investigated as a named hypothesis; as a conclusion, it is established independently and
  within its demonstrated scope. This is a rule of method. It adds no physical premise and changes
  no status. It leaves frozen records, existing authorizations and the record of earlier work as
  they are and imposes no retrospective administrative obligation; errors found with it are
  corrected under the ordinary rules. §A.47 item 7 states the check. (Owner decision 2027-01-02,
  `amaybaum`; in force from its merge.)

**OI's research target (a hypothesis, not a premise or a result).** OI tests whether quantum
mechanics is the effective description an embedded observer obtains through finite measurements
of a deeper dynamics that need not be quantum or finite, and whether that distinction explains
how vacuum energy gravitates. The test is whether one independently specified substratum and
observer interface derive what is actually measured, consistently across experiments.
Representing quantum statistics is not deriving them; where a derivation fails, that is a
finding, and quantum rules are not inserted to fill it. Status is stated in the papers.

---

---

## Code Review Rules

### Whole-framework scope

- `papers/Main.md` presents the framework's central results; it is not the
  complete proof corpus. Proofs, derivations, hypotheses and scope
  qualifications also live in the companion papers and their appendices, the
  book's appendices, the Lean modules under `verification/lean/` and
  `verification/lean-mathlib/`, and the verification records under
  `verification/`. A review of what OI has
  established audits that whole corpus, not Main alone.

- `papers/Main.md` must be independent of downstream companion papers. Main
  may mention downstream results but must not depend on them, including
  through indirect labels or unnamed references. Permitted mentions include
  forward pointers to later work, descriptions explicitly labelled as
  conditional or proposed, and references identifying further applications;
  each mentioned result is identifiable as downstream and carries its own
  status where it has one. Main must not use a downstream result to prove
  its claims, present a downstream conclusion as established by Main, or
  require a downstream theorem for its argument to be valid. Test: removing
  every downstream reference must leave Main's proofs, assumptions and
  conclusions intact; if removal changes what Main establishes, the passage
  contains a dependency, not merely a pointer.
  Every claim, proof, hypothesis and scope
  qualification in Main must retain sufficient support within Main, through
  its own argument or an appropriately cited, independently verifiable theorem
  or evidence record, with all necessary assumptions explicit. Genuine
  foundational inputs may be cited as inputs, with their content and
  assumptions stated. Whether an item is foundational or downstream is
  determined by its actual logical role, not merely by the paper containing
  it. Removing a reference without preserving the claim's support is not a
  correction: unsupported claims must be independently established, narrowed
  or withdrawn.

- Main is wholly upstream of every downstream companion paper. Its
  scientific claims, mathematical statements, proofs, premises, and their
  logical justifications must be independent of all downstream scientific
  results and mathematical proofs, directly and indirectly. A claim, proof,
  lemma, calculation or Lean theorem is downstream for this rule when its
  direct or transitive logical dependencies require downstream-specific
  science or mathematics, not merely because it first appeared in another
  paper. Main must not rely on such support, whether named, unnamed,
  relabelled or hidden behind intermediate citations or Lean theorems.
  Reproducing an argument from a downstream paper does not by itself
  establish independence: its premises and all proof dependencies must
  be checked against Main's own foundation and independent sources.
  Main may independently establish a statement also discussed downstream
  using only its explicit foundational inputs and independently checkable
  mathematics or evidence without downstream proof dependencies. Main's
  declared foundational contributions are the roots of its proof graph:
  its headline theorems and characterizations, and the statements of their
  premises and scope, need not be consumed by another Main result. An
  auxiliary result belongs in Main only if one of these roots depends on
  it directly or transitively; merely stating a result in Main does not
  make it a root. Do not add a proof to Main merely because a downstream
  paper uses the result or to replace a downstream citation. Relocate
  unneeded results together with their necessary proofs to the upstream-most
  downstream paper that uses them. When Main proves a result, downstream
  papers cite Main's proof rather than repeat it; this does not bar the
  required book/FULL mirrors, independent Lean verification or
  genuinely new downstream extensions.
  An external foundational input remains permissible only when its role,
  status, assumptions and independent support are explicit; calling a
  downstream result "foundational" does not make it so.
  For each Main claim, trace actual dependencies across the whole corpus.
  If a claim needs downstream science or mathematics, remove or relocate
  that claim to the appropriate downstream paper, preserving its strongest
  valid result there; do not transplant its proof into Main simply to keep
  the claim. Relocating a valid result is not retracting it from OI. Theorem
  recovery before concession. If a mathematical claim lacks a complete
  independent proof, it must not be presented as established. Before
  approving a substantive narrowing or withdrawal of an unrefuted
  mathematical claim solely because its proof is missing or incomplete,
  reviewers must require a documented, proportionate attempt to recover the
  proof in the paper where the result logically belongs. The attempt must
  identify the strongest existing result, its hypotheses and dependencies,
  the proposed derivation or repair, the verification performed, and the
  precise remaining gap. A short recovery note within the correction unit is
  sufficient for a minor gap; substantial theorem gaps require their own
  scoped, independently reviewed recovery work. Failure to recover a proof
  is not disproof. Preserve established weaker results and classify the
  unrefuted stronger claim as open. Relocating a valid result and its proof
  downstream without weakening it is not a concession and does not trigger
  recovery. A valid counterexample or disproof requires correction or
  withdrawal of the refuted claim without delay. An unsupported claim must
  not remain presented as established while recovery proceeds. Conditional
  claims may rely on explicitly named
  hypotheses labelled by their status (justified, posited or open), with
  every condition carried into the conclusion. Never disguise a
  conditional assertion as unconditional or independently derived, and
  never introduce unstated or ad hoc premises to rescue a conclusion.

- Trace each claim to where it is actually proved or derived, with its
  dependencies and assumptions across documents, before classifying it. A
  proof's absence from Main is not evidence that the result is unproved: "the
  framework does not establish X" is a negative claim and needs the corpus-wide
  search of §A.19.

- Classify what the trace finds by the layer that supports it — kernel-checked
  formal proof, exact algebra, exhaustive finite computation, mathematical
  derivation on paper, numerical evidence, or conjecture — and, separately, by
  whether it is conditional on named hypotheses. Each link of a claim's chain
  takes the strongest support it has anywhere in the corpus; the claim takes its
  weakest link (Steps 2–3 of the audit method) and every link's hypotheses, and
  no more (see "Claim/evidence boundary"). A source supports only what its own
  proof establishes for the statement as made: a document asserting a stronger
  result than its proof reaches is a finding, not support, and an equivalence is
  traced one direction at a time (§A.34).

- Check cross-document consistency without assuming that Main supersedes a more
  detailed proof elsewhere, or the reverse. Where documents differ, the
  maintained, most careful statement is the authoritative anchor (§A.25 step 2),
  and the difference is a finding to propagate. Rigor decides, not detail: a
  source determines what is established only when its actual proof, assumptions
  and dependencies support the claim, and a more detailed document does not
  outrank a less detailed but more rigorous one.

- This applies with particular force to the quantum equivalence, the
  gravitational results and the Standard Model reconstruction, whose supporting
  arguments are distributed across several papers, Lean modules and
  verification records.

### Claim/evidence boundary

- Flag a review blocker when a changed mathematical, physical, or status claim is
  stronger than the evidence supplied by the PR. In particular check for:
  witness → theorem, finite test → universal claim, necessary → sufficient,
  available → derived, conditional → unconditional, and ambient/background
  calculation → native OI prediction.
  Safe path: narrow the statement to the proved scope or supply an independent
  derivation/control establishing the stronger claim.

- When a probe claims a result about the framework's actual construction, verify
  that the quantity tested is derived from that construction rather than from an
  invented surrogate or illustrative distribution.

### Exactness and controls

- Do not accept floating-point evidence as certification of an exact zero, exact
  rank, exact identity, exact leading order, or algebraic obstruction when an
  exact/combinatorial calculation is available.

- A computational verdict is invalid if a required control fails, is vacuous, or
  merely reproduces the claimed formula. Decisive probes need an independent
  control or countercontrol appropriate to the claim.

### Status, propagation, and provenance

- A change to a claim, numeric value, or theorem/status classification must be
  checked across its maintained corpus mirrors. Flag stale contradictory status
  surfaces or generated artifacts.

- Preserve historical provenance. Correct current working-draft text forward;
  do not rewrite historical commits or status records merely to make the history
  agree with the latest result.

- Freeze and head movement. A round's freeze is the exact commit `F` the owner
  designates, and the verifier rejects any change to its control-plane files after
  `F` (§A.39). A head that moves after `E` moves by reconciliation: review what
  the reconciliation brings in, and check that the landing adds exactly the
  execution's own changes, each conflict resolved by merits (§A.39).

- Keep verification layers distinct: Lean/kernel certification, exact algebra,
  exhaustive finite computation, numerical evidence, and prose/status checks do
  not substitute for one another.

### Bridge and no-go scope

- Do not promote a shared necessary ingredient into an identification of two
  obstructions, a bridge, or an equivalence without an explicit formal map.

- State negative results only for the construction or class actually ruled out;
  do not turn failure of the current construction into impossibility of every
  observer-level extension.

## The audit method (condensed)

### S/C/L/R/P/M/E — the primary classifications

- **S** — Strictly parameter-free structural prediction. No fitted
 parameters; chain walks end-to-end with all links Solid.
- **C** — Conditional structural. Chain walks modulo a stated open
 assumption (e.g., "conditional on Cond 2"). Empirical match
 unaffected.
- **L** — Layered conditional. Chain walks given Layer 2 inputs;
 closure path is a specific active research direction (e.g., "S → L
 pending Direction 10").
- **R** — Retrodiction. Fitted to observation by construction; cannot
 falsify in the precision-upgrade sense. The structural content lives
 in *what's predicted given the fit* (universality, structure of
 remaining quantities), not in the fitted value.
- **P** — Phenomenological input. A specific quantity is taken from
 experiment because the framework doesn't yet derive it.
- **M** — Mass-chain inheritance. Empirical match given a single
 upstream empirical input (e.g., $m_e, m_\mu$ given $m_\tau$).
- **E** — Explicit empirical input. Some specific input enters the
 chain from experiment (acknowledged honestly).


### The four-layer framing

A separate axis from S/C/L/R/P/M/E. Captures *where in the substratum-
to-emergent stack* a prediction's derivation lives:

- **Layer 0** — Gauge structure (what gauge groups exist, what
 representations, structural constraints from C1-C3).
- **Layer 1** — Structural form (Cabibbo's $1/(\pi\sqrt{2})$, Wolfenstein
 $\sqrt{2/3}$ — pure substratum geometry/representation theory).
- **Layer 2(a)** — Operator-relation structural (e.g., the structural
 form of Cond 2 *given* that the relevant operators exist).
- **Layer 2(b)** — Solution-specific (mixing-angle values within a fixed
 operator structure).
- **Layer 3** — Mass-scale and bijection-specific (the specific values
 of $m_s$, $\mu_c$, $\mu_w$, etc., that pick out which $\varphi$).

Predictions span layers. The §7.6-style table needs both a
classification (S/C/L/...) and a layer assignment for each entry.


### Substratum / emergent / mixed (architectural classification)

Used in Step 5 (architectural review). Every load-bearing element of
a calculation lives in one of three architectural layers:

- **Substratum** — Bijection $(S, \varphi)$ on cubic lattice with
 coupling matrix $M(\mathbf{n}, \hat e_j)$. Predictions: pure
 structural ratios from geometry/representation theory.
- **Emergent** — Unitary QFT after trace-out: induced gauge couplings,
 RG running, Coleman-Weinberg potentials, $Z$-factors. Predictions:
 PT/RG outputs.
- **Mixed** — QFT machinery in derivation, but specific substratum-level
 inputs constrain the output (the most typical case for §7's
 quantitative predictions).

Framework's stated rule: *"group structural, couplings emergent."*

### Per-prediction procedure (Steps 1–7)

1. **Identify the derivation chain** — every link from substratum premise to the quoted number.
2. **Classify each link** — Solid / Motivated / Sketch, with the weakest link governing.
3. **Triage the chain** — decide what the weakest link makes the prediction (S/C/L/R/P/M/E).
4. **Literature search before closure attempts** — a gap may already be closed externally, or
   known to be hard; neither should be discovered after the work.
5. **Framework-architecture review** — place every load-bearing element as substratum / emergent /
   mixed and check the QM-emergence interface; most historical overclaims entered here.
6. **Probe sketch-grade links** — cheapest decisive computation first; "park with named gap" is
   the precise demote when a probe is out of reach.
7. **Update the prediction's classification** — and propagate it corpus-wide per §A.25.

### External comparison under OI (§A.24)

Measurements in OI are trace-out projections and the dark sector is a description artifact, so
classify any external datum before comparing: **raw/direct** observables (baryonic masses, lensing
deflections, decay rates, line and peak positions) must be reproduced as-is; **inferred**
quantities that pass through a ΛCDM-style pipeline are compared at the level of what the pipeline
measured, not its model-dependent summary. The comparison is checkable and never immunizing: a
raw-direct miss is a miss.

### Correctness vs consistency (§A.23)

A result sits on the **correctness** axis iff it is a novel empirical confrontation — a framework
output not fit to the data, against an independent measurement. Everything that confirms the
framework's claims follow from its premises sits on the **consistency** axis. External
replication/review *banks* a result on whichever axis it already occupies; it does not move a
consistency result onto the correctness axis. Internal work — however careful — moves consistency
only.

---

## RULE — Whole-corpus propagation & consistency check (§A.25)

**A claim edit is not complete until it is propagated corpus-wide.** A single-location edit silently
desynchronizes the corpus — this has bitten us in both directions (the book once lagged the papers on the
dark-energy downgrade; the book once *led* the papers on the Cabibbo `c_λ` closure).

**Minimum necessary manuscript changes.** Each manuscript edit must be limited to the smallest
change that corrects a specific, evidenced scientific, mathematical, status, or consistency defect
and its necessary consequences. Preserve correct claims, proofs, derivations, structure, and voice;
do not bundle stylistic rewrites, reorganization, speculative additions, or unrelated cleanup with
a correction. Apply the corpus-wide propagation rule below to every genuinely affected passage,
including maintained mirrors, and regenerate only the affected publication artifacts. Before review,
map each substantive edited passage to its triggering finding; separately justify and review any
broader change that is demonstrably unavoidable. A passing build or checker does not by itself
justify enlarging the manuscript diff.

Whenever you change a **claim**, its **classification** (status / layer / tier; any of
*theorem / derived / forced / open / hypothesis / conditional / retrodiction*), or a **numeric value**:

1. **Grep the whole corpus, not the file you're in.** Search every `papers/*.{md,tex}`, `book/*.md`, and
   `book/The-Incompleteness-of-Observation-FULL.md` (plus any derivatives) for the phrase **and its
   paraphrases/symbols**. Shared claims recur in abstracts, bodies, §9-style conclusions, summary tables
   (e.g. appendix-a `G`-rows), cross-reference remarks, and the book mirror.
2. **Propagate from the authoritative anchor** — the maintained / most-careful statement (usually the body,
   or a referee-grade *Status* note). `git log -1 --format=%ci -- <path>` settles vintage when unclear.
   **Propagation is bidirectional** — check whether the book lags *or* leads the papers; don't assume.
3. **Mirror every mirror.** `FULL.md` duplicates each chapter — a chapter edit must be mirrored into
   `FULL.md` and vice-versa. Companion papers that restate a shared claim must agree.
4. **Preserve legitimate non-target uses.** The same phrase can be correct elsewhere (e.g. "theorem level"
   is right for the characterization theorem and the Brandner 2025 theorems; only the dark-energy
   *magnitude* was the overclaim). Verify each hit's context before editing.
5. **Regenerate or flag derived artifacts.** After a content edit, regenerate the affected `.tex/.pdf`
   (see below) **or** flag them stale **in the same commit**. Never leave a distributed PDF inconsistent
   with its source.
6. **Verify by re-grep.** Confirm zero stale occurrences remain and the legitimate uses survive; state the
   surviving count in the change record.

**Abuse-guard:** *"I only edited the one place I was looking at"* is exactly the failure this rule prevents.

---

---

## RULE — Provenance integrity: anomaly sweep, quarantine-don't-delete, deterministic replay (§A.26)

Added 2026-07-25 after an integrity event: a second uncoordinated writer (most likely a concurrent
session on a shared container) produced 26 unaccounted files in the gate work area, detected only by a
filename collision.

*[Amended 2026-07-25: this rule originally opened with a "one writer at a time" clause requiring a
`REPO_LOCK` file carrying session id + timestamp + scope, and forbidding writes when an unowned fresh
lock was present. That requirement is withdrawn. In practice it added an artifact to maintain without
preventing anything, and a hand-written lock whose timestamp and scope drift out of date is itself a
source of error rather than a guard against one. The detection and containment rules below — which are
what actually caught and bounded the originating event — are unaffected.]*

1. **Anomaly ⇒ full sweep, then halt.** Any file you didn't write and can't source to the pristine
   upload/checkout triggers a complete integrity sweep (working copy vs pristine vs your own logged
   writes) *before* any further substantive work. Decisive measurements never run over an unresolved
   provenance anomaly.
2. **Quarantine, never delete.** Unaccounted artifacts move to `evidence/<event>/` with a hash+mtime
   manifest, content untouched. They may later be *verified read-only* (replay-matches, internal-claim
   checks) but are never adopted as data; if their content is right, re-derive it under your own trail
   and credit the quarantined source for priority.
3. **Deterministic replay is the integrity primitive.** Checkpoints carry full-precision parameters and
   observable series; regeneration must replay-match elementwise or the run halts. (This gate caught a
   real precision defect on 2026-07-25 before it could contaminate a verdict.)

---

---

## RULE — Status changes in a working draft: correct in place, no in-manuscript change records (§A.27)

The repository is a **working draft**: the latest revision is the canonical text, and the
manuscript carries only the current state. Empirical or archival status changes therefore reach
their manuscript dependents **as corrections to the text itself** — the affected statement is
rewritten where it is derived and the superseded wording is deleted, not annotated. No dated
bracketed status notes, no "earlier revisions stated …", no reader-side version tracking. A date
stamp does not convert self-narration into a status artifact. What changed is recorded in the
repository's own history and in the change note accompanying the change; readers of the draft see
the draft.

Three constraints, all learned the hard way:

- **Same-session propagation.** A result that bears on a manuscript claim is applied to the text
  in the same session it is accepted — §A.25 applied to results, not just edits — and to every
  parallel source, per §A.14.
- **Manuscript voice only.** No internal-ledger vocabulary (*graded motivated-unverified*,
  *implementation-unrecovered*), no internal filenames or phase labels, no process jargon a reader
  cannot resolve. State what is established, for which object, at what precision, and what remains
  unverified — in the paper's own register. Internal bookkeeping stays in the off-repo working logs.
- **Never assert-then-qualify.** A claim that has lost its support is removed, not tagged; a
  correction appended beneath a surviving assertion leaves the claim asserted and disclaimed in the
  same breath (§A.30).

One exception: a document that is deliberately **not** the canonical draft — a frozen or superseded
file — may carry a standing notice of that fact, since that states current standing rather than a
revision record.

---

---

## RULE — Editorial integrity: assertions, status, self-narration, identifiers (§A.30)

- **Remove the assertion; keep the derivation.** A result that loses its support comes *out* of
  abstracts, enumerations, blurbs, and counts; the situation is stated declaratively where the
  result is derived. Never assert-then-qualify: a claim tagged "unsupported" in the
  manuscript's voice has been asserted and disclaimed in the same breath.
- **Status lives in status artifacts, in the artifact's own idiom** — scope sections, dated
  status tables (§A.27). A status table licenses status, not editorial voice: if every
  other cell is two words, the changed cell is two words.
- **The document never narrates its own history.** No "formerly," no "is not listed," no
  "withdrawn from" in the manuscript's voice, and a date stamp does not make such narration
  admissible; the record of change lives in the repository's history and the change note (§A.27),
  never in the manuscript.
- **Fix the root cause, not the label.**
- **Claim IDs are identifiers, not ordinals** (e.g. appendix-a `G`-rows): never renumber
  successors, never reuse a retired ID, never annotate the gap. And a removed claim can hide in
  a **count** — after any inventory change, grep the totals corpus-wide (§A.25). The one
  exception is renaming or renumbering under an identifier migration (§A.48); no ID is ever reused.

---

---

## RULE — Gem-finding investigation mode, depth-first (§A.31)

Added 2026-08-07 by owner instruction, condensed from the project's private methodology
(Part VII), so the mode is invocable from the public subset.

Two investigation modes exist and are prioritized differently. **Closure mode** is
structured around closing a claim: identify the residual gap → hypothesize the derivation
that fills it → test → update the classification. **Gem-finding mode** is structured
around exposing hidden assumptions: identify the load-bearing step → ask *what assumption
am I implicitly making here that could be wrong?* → investigate (literature, dimensional
analysis, re-derivation, code check) → update the methodology, and the claim's status only
if a real issue is found. The gem-finding question is *what could go wrong*, not *how do I
make this work* — bias toward skepticism, not extension. Closure attempts that produce
structural understanding without binary closure are positive outcomes.

**Triggers:** (1) a claim repeatedly fails to close across sessions — the diagnostic
refines without closure; (2) methodology output accumulates faster than classification
changes; (3) the target is recognized as high-instrumental-yield — its hidden assumptions,
if found, propagate to other claims — in which case gem-finding may be the right *initial*
framing and should run *before* lower-yield investigations, so the assumption-watch
markers help those catch their own issues earlier.

**Depth-first execution (the DFS form).** Fix a PRODUCTIVITY TEST before starting: the
investigation is a gem iff it yields a fact strictly stronger than the obvious restatement
AND either constrains something or exposes a hidden assumption; otherwise it is a non-gem
(coherence relabeling). The propagation bar is better-than-coherence; below it,
record-only. Then walk the fork depth-first as numbered branch nodes, each closed by an
explicit check (code, algebra, citation) with the verdict recorded at the node; select the
decisive branch at each level rather than surveying breadth. When a branch's outcome is
favorable to the framework, apply maximum skepticism to that branch specifically —
pressure-test the favorable reading before accepting it.

**Output classification:** NEW (a structural blind spot not previously characterized) /
POSITIVE (validates an inheritance or assumption — also valuable) / ELABORATING /
CONFIRMING / BORDERLINE. **Fixed point:** continue until ~3–4 consecutive passes yield no
NEW findings. **Cross-propagation:** a hidden assumption found in one claim's audit often
applies to others; record it as an assumption-watch marker, not just a local fix.

---

## Build recipe (regenerating `.tex` / `.pdf`)

Requires `pandoc` + a LaTeX engine with `xelatex` (e.g. `brew install pandoc texlive`).

**Use `sh ./build.sh`.** It loops over the sources with the header include written in, so
the flag cannot be omitted. `sh ./build.sh` builds everything;
`sh ./build.sh SM GR` builds named papers; `--book` builds only the book. It runs from any
directory. It reports the *distinct* glyphs xelatex
dropped, which is what tells you what to add to `unicode-fix.tex`. Five papers were once
published with artifacts built without the header — the recipe below was correct and was
simply not followed, which is why the loop exists.

The equivalent commands, for reference:

```sh
# Papers (no TOC, no section numbering):
pandoc papers/<NAME>.md -s --pdf-engine=xelatex \
  --include-in-header=tools/unicode-fix.tex -o papers/<NAME>.tex
pandoc papers/<NAME>.md -s --pdf-engine=xelatex \
  --include-in-header=tools/unicode-fix.tex -o papers/<NAME>.pdf

# Book (populates the manuscript's Contents after the cover):
pandoc book/The-Incompleteness-of-Observation-FULL.md -s --toc --metadata=toc:false \
  --pdf-engine=xelatex --include-in-header=tools/unicode-fix.tex \
  -o book/The-Incompleteness-of-Observation-FULL.tex   # and .pdf
```

`tools/unicode-fix.tex` — one shared copy for papers and book — maps raw-Unicode Greek/math glyphs to Computer-Modern
equivalents via `newunicodechar`, so xelatex doesn't silently drop them (e.g. a title's `ℏ`, or `φ`) while
keeping the Computer Modern look. Always pass it with `--include-in-header`. After building, check the
xelatex log for `Missing character` warnings.

**Horizontal rules: use `***`, never `---`.** A bare `---` line is ambiguous in pandoc's
markdown — it can be read as a YAML metadata delimiter *or* as a table rule. The latter is the
dangerous one: it silently typesets the rest of the document into a narrow table column
(one word per line, headings rendered as literal `##`), inflating one 37-page document to 198
mostly-blank pages before it was caught. It produces no error. **Check page count and median
characters-per-page after building any new document**; a plausible page count is part of the
build, not a nicety. Note `papers/SM.md` (17), `papers/Main.md` (8) and the book (80) still
contain bare `---` rules that happen to render correctly; switch them to `***` if touched.

**Constrained-environment caveat:** if the build environment lacks a package (e.g. `lmodern.sty` absent,
no network) and a shim or workaround is used, the resulting PDFs are provisional — flag them (STALE
note or commit message) and rebuild on the canonical toolchain before any release or DOI deposit.
The `.tex` outputs are unaffected (pandoc emits them without invoking LaTeX).

---

## Honesty conventions

- **Consistency ≠ correctness — track them separately.** *Consistency* = internal coherence (no
  contradictions; claims match their stated support). *Correctness* = the estimated probability the
  framework actually matches reality.
- **Consistency / honesty edits do not, by themselves, move correctness.** Relabeling a claim adds no new
  evidence, and matching an already-known value is a *retrodiction* (discounted — already priced into the
  band) — so a pure cleanup/alignment change is logged "bands unchanged." Correctness moves only from genuine
  new confrontation: a *novel* prediction confirmed by new data (↑), a prediction falsified (↓), or a
  first-principles derivation that closes a previously-open gap (↑) or is excluded (↓).
- **The asymmetry that does hold:** an honesty *downgrade* — conceding a claimed proof is actually
  open/conditional — can only hold or lower correctness, never raise it (you don't become more likely-true
  by admitting you proved less). And consistency work is a *force-multiplier* on the correctness tests, not
  a direct band-mover. (Condensed as §A.23 above; full treatment in the private records.)
- Prefer *conditional / retrodiction / empirically-anchored / open* over *derived / theorem / proved* when
  the body doesn't fully support the stronger word.
- **Adding to the repo requires the same burden of proof as a claim (§A.28).** Before committing a file,
  section, or status note: is the risk it addresses *verified* rather than anticipated, will it still be
  true after the next change, and can it not live in a commit message or the off-repo log instead? If any
  answer is no, leave it out. Where a check is cheap, run it and remove the hazard rather than document it.

---

## Working rules — short form

- **§A.12 Depth-first investigation.** Multi-avenue questions are driven one avenue at a time to
  exhaustion or a genuine wall before pivoting; breadth-first scoping that reports partial results
  across many avenues is the recorded failure mode. (Operationalized for gem-finding in §A.31.)
- **§A.14 Parallel manuscript sources.** `book/The-Incompleteness-of-Observation-FULL.md` and
  `book/ch*.md` are parallel sources, not derived from each other; the same content edit lands in
  both, and the propagation audit greps distinctive phrases across the pair (§A.25 step 1 covers
  this corpus-wide).
- **§A.16 Run the cheap probe.** Understanding is the terminal aim and computation is instrumental
  to it: when a computation might bear on the question, the default is to run it and see. "This
  can't bear on it" is itself an unverified claim.
- **§A.17 Peer review is the verification stage.** Its absence is the normal condition of
  in-progress work, not a constraint on development. Proceed; bank externally later (§A.23).
- **§A.18 Guard the recency ratchet.** The newest thread is always the one in working memory;
  rebuild the assessment of what matters from the whole record, not from the latest marker.
- **§A.19 Read the whole framework first.** Answers are distributed across companion papers;
  before any negative, gap or novelty claim ("the framework is silent on / omits / contradicts
  X"), wherever it is made, a research plan included, search the full corpus — the answer is
  often already there.
- **§A.21 A probe's sign can be an artifact.** Before trusting the direction of a numerical
  result, run an exactness or symmetry control that checks the modeled operation preserves what it
  provably must.
- **§A.22 Valence moves need new results.** A conclusion may not become stronger or weaker by
  re-narration; every valence shift is backed by a new computation, representation-theory result,
  or external input.
- **§A.28 Repo minimalism.** The repo is public and permanent; the burden of proof is on adding,
  not omitting. Before committing a file: it must be needed by a reader of the manuscripts or the
  code, be maintained, and not leak process. Process artifacts are cheap to add and expensive to
  retire. The standard is symmetric for active material (§A.48): obsolete text, terminology or
  structure is not kept merely because it exists. Removing a scientifically meaningful premise,
  proof condition or dependency still requires evidence that the surviving claims remain valid;
  evidence on `main` is removed only under §A.46 item 6.
- **§A.40 Where verification runs; CI-first resource discipline.** Run bounded, deterministic
  smoke checks locally before a push: one tool self-test, the V3 verifier's self-test and corpus,
  `legacy_records_check.py`, cheap round controls, and Python compilation/static checks.
  **Classify work by total cost, not the cost of one iteration.** Repeated self-tests, mutation
  campaigns, large enumerations, full probe suites, Lean kernel/Mathlib builds and the release
  gate run in CI; shard independent cases with a matrix where useful. If a local task becomes
  heavy, stop and publish the partial state and proposed CI plan instead of running for hours.
  Exact-head `check-run` attestations are §A.39's; launch approval is §A.43 item 4's.
  **Keep local checkouts small.** Prefer repository APIs and reuse of an existing worktree, sparse
  checkout or partial clone over repeated full clones and duplicate object stores. Full-history
  gates and isolated, no-alternates recovery tests belong in CI with the complete required objects;
  a shallow or shared-store test is not equivalent. Never delete unapproved evidence to make room,
  and never treat a generated artifact as redundant because its generator is kept: a kept generator
  does not guarantee exact reconstruction. RAM-backed scratch is disposable: preserve substantive
  work and review evidence durably, with its digest, as soon as it exists. A result is reported as
  obtained only once it is so preserved, and a worker as running only on evidence of its current
  activity.
  **Disk thresholds.** Measure free space on the filesystem that holds session and agent
  transcripts before starting an agent or allocating a checkout. Below 500 MB free, start no
  additional agents; below 250 MB free, suspend nonessential work and preserve its progress.
  Measure actual consumption and apply stricter limits when it warrants them.
  **Shared object stores.** A store that other clones borrow objects from (`--shared`,
  alternates, linked worktrees) has a named owner and a recorded list of its dependents. While
  any dependent exists, nobody, its owner included, deletes, replaces, reinitializes, prunes or
  garbage-collects it; it is retired only by coordinated retirement, after every dependent has
  been made independent or itself retired. Prefer independently recoverable clones that can
  refetch every object from the GitHub repository whenever practical.
- **§A.41 Verification proportionate to the assurance required.** Verification is designed
  around the assurance a result needs, not around a comprehensive verification system. A check,
  tool, review or gate is added only for a stated material risk that existing checkers, reviews,
  proofs and CI do not cover; an approach whose verification outgrows the result it protects, or
  whose requirements mainly protect its own machinery, is simplified or put to the owner beside a
  direct route. A preregistration carries an invariant→checkpoint table: every property it asserts
  of its execution names the checkpoint that measures it, or is not asserted, and a cheap
  mitigation of a named hazard is a frozen precondition or checkpoint. An accepted check or review
  is reused where the inputs it read are shown byte- or tree-identical, and otherwise reviewed
  again only for the change and what it affects. A review plan fixes its writer, reviewers and
  cycles in advance; work ends when its criteria are met. A failed check showing a defect in the
  candidate blocks, whatever another cycle costs; one showing only that the checker cannot apply
  may, with the owner's approval, be replaced by a check establishing the same requirement
  directly, the failed result kept. A frozen plan rehearses its landing against the repository's
  actual rulesets, required checks and checker modes before freeze.

---

## Lessons register (why the rules exist — one line each)

- Dark-energy "theorem-level" overclaim recurred in 7+ places across five documents; the first fix
  left the book asserting the stronger claim for weeks — and the book has also *led* the papers
  (Cabibbo c_λ). Hence §A.25 and its abuse-guard.
- A second uncoordinated writer once left 26 unaccounted files in an active work area, found only
  by filename collision. Hence §A.26: sweep-then-halt, quarantine-never-delete, replay-match.
- Fifteen dated status notes accumulated under a rule that prescribed them; four sites asserted a
  claim and withdrew it in the same breath. Hence §A.27 as it now stands, and §A.30's
  no-self-narration clause — a date stamp does not make narration admissible.
- A mechanical status-word swap across nineteen sites once labeled a chain proved while calling its
  conclusion unsupported. Hence §A.30's remove-the-assertion rule.
- One removed claim left a stale count quoted at twenty-two sites in nine files. Hence: after any
  inventory change, grep the totals corpus-wide.
- A numerical probe once returned a confidently wrong-signed verdict from an unfaithful
  approximation that survived several turns. Hence §A.21's control requirement.
- The seven manifestations of the QM-emergence-interface antipattern (catalogued in the private
  records) are the recurring reason Step 5 exists; every historical overclaim audited traced to
  one of them.
- Two sealed executions had their pull-request builds go red for one reason only: an archive
  clause had entered main after their base was cut, so the synthetic merge ran a newer guard
  against an older head. One was first reported as a stale watcher, and the job log said
  otherwise. Hence §A.39's exact-head rule — a pull-request run tests a synthetic merge, so check
  the exact-head run before calling a red badge a research failure, and never cure it by merging
  main into a certified execution.
- A landing's obligation table collided on four rows at once, three of which a sibling round had
  moved since the base; taking either side wholesale would have silently reverted a label merged
  twenty minutes earlier. Hence §A.39's resolve-by-merits rule and its check that a landing adds
  exactly the execution's own diff.
- The Act 21 control plane used one name, `B`, for its drafting snapshot and for the execution
  base its chronology control defined; after the merge two of its mechanical preconditions could
  not hold at the real base, one naming the drafting SHA as `B` and one requiring a token absent
  from a tree that now contained the preregistration carrying it. Caught in owner review and
  corrected by append-only amendment. Hence the `D` / `B` / `M` vocabulary §A.37 records; a
  native round has no mandated base, its execution anchored at the designated commit `F`.
- A retirement round's transformation reproduced its frozen output byte for byte and passed every
  local check, while deleting ten statements of the code it retained: six of them control flow,
  one a flag set late in a loop and read by the loop's condition, and three loops that changed a
  copied registry through their loop variable. Only running the output in CI exposed them, the last
  three in the successor round's run before its freeze. Reproducing a frozen blob shows the plan
  was executed faithfully, not that the plan was valid. Hence §A.39's rule for destructive
  transformations and §A.41.

- An audit of `main` found frozen records citing design trees on disposable branches, CI logs that
  expire, and four logs held only in a session scratchpad. Pinning such content by SHA had been
  treated as retaining it. Hence §A.42: evidence for an enduring claim is retained on `main`, with a
  manifest for records already frozen.
- One agent deleted and reinitialized a shared base clone in RAM scratch while six other
  agents' clones borrowed objects from it. Five lost the objects their trees referenced mid-task,
  and every result read from them after the deletion was void until each clone was repaired and
  the checks re-run; a successful refetch alone did not revalidate earlier results. Hence §A.40's
  shared-object-store rule: no deletion, replacement, reinitialization, prune or garbage
  collection while dependents exist, with a named owner, tracked dependents and coordinated
  retirement.
- A preservation plan once proposed archiving every historical run head in an inventory and
  extracting every expiring log, because their refs and logs were at risk. It did so before asking
  which surviving claims needed them. Hence §A.42 item 5: retention follows necessity, not
  exposure.
- In its first four days the evidence-retention archive grew to half the repository's tracked
  files and about ten thousand lines of checker code, slowed the required check several-fold, and
  held research pull requests red over citations of runs it had not yet retained, while no
  manuscript claim depended on it and its gate step caught no defect. Hence §A.42's reduced form:
  claims rest on a commit on `main`, a recipe and a stated result.
- KTRANS-SEP-1 halted after `F` because a frozen control read the module's lines from a run log
  that `F`'s tree could not produce, and its successor's drafts then spent four review rounds
  fitting their verdict into a 5,000-line served tail whose contents cache replays rearranged.
  Hence §A.44: verdicts read exit statuses and step conclusions, never log text.
- Evidence landings in one audit were reviewed for byte identity, CI and unchanged verdicts, and
  their references to branch-only content were accepted as "provenance only" without tracing what
  each supported. One landed proposition is proved from a proof held only on a closed
  pull request's kept branch. Keeping that branch and assigning the gap to an Issue were taken as
  enough. Hence §A.42 item 8: every off-`main` reference is traced to its claim before landing,
  and responsibility is not retention.
- For at least four weeks, agent-written Issue and pull-request text was stored with long
  repository links (`blob` and `tree`) rewritten into code spans, so that they no longer linked,
  and some texts gained a footer; the cause is not located. It was found only when a byte-exact
  read-back compared the stored text with what was sent. Hence §A.49.
- In the A1 retirement a self-protecting verification tool gave way to a direct route, landing
  conflicts and an evidence gap surfaced late, and a delegated cleanup worker retried a refused
  deletion, exceeded its scope and deleted fixtures whose generator was kept. Hence §A.41, §A.42
  item 8, §A.40, §A.50 item 3, §A.51.

---

## §A.32 Technical register only in paper prose

Inserted or edited text in `papers/` uses a neutral technical
register. Prohibited there (the book's essay chapters keep their own
register by design):

- meta-commentary on the corpus's own discipline, honesty, or history
  ("the discipline maintained throughout…", "stated in that register
  throughout", "the temptation resisted…");
- reader-instruction phrases ("should not be read as…", "the reader
  should note…");
- rhetorical parallelism doing the work of argument ("neither borrows
  the other's strength");
- self-assessment of the framework, favorable or unfavorable, outside
  status labels (proved / conditional / open / named hypothesis).

State the mathematical content and its status; nothing else. Review
notes and DELTA-NOTES are exempt. Enforcement:
every block's closing battery greps the diff's ADDED lines for the
phrase family above (and additions to it as found); any hit blocks
the ship until neutralized. Adopted 2026-08-10 after the b68 sweep
(nine sites neutralized in Main the same day).

## §A.33 No label-restating, caps emphasis, or revision-history voice in paper prose

Extends §A.32. Additionally prohibited in `papers/`:

- **Tautological label-restating**: sentences whose predicate restates
  the subject's own type ("Lemma 1 is a lemma", "this posit is a
  posit"). State the claim the classification makes, not the label
  assignment.
- **ALL-CAPS emphasis** in prose. Capitals are reserved for acronyms,
  named conditions and hypotheses ((C1)–(C4), (EM), H-χ, H-spin), and
  code identifiers. Status vocabulary in ledgers uses the same
  lowercase register as claims ("proved", "conditional", "open",
  "impossible").
- **Revision-history self-reference** in claims: "is now settled",
  "in its current form", "the corrected form", "as redefined",
  "no longer". Claims are stated timelessly; the revision history
  is kept out of the paper.

Enforcement: the closing battery's added-lines scan (§A.32) gains a
caps-emphasis regex (mid-sentence [A-Z]{4,} outside the whitelist) and
the history-phrase family; hits block the ship. Adopted 2026-08-10
after the b70 catch; the same-day audit swept the existing corpus.

## §A.34 Directional witnesses for every displayed equivalence

Every displayed equivalence in exposition — a boxed `iff`, a biconditional,
"is equivalent to", "exactly when" — requires **separately identified kernel
witnesses for each direction**, named in the citation beside it. The check is
directional, not a count: a citation list under a box satisfies §A.25 while
still leaving one direction unproved.

Explicitly, none of the following is a converse:

- an **extension** theorem (every finite-stage object extends to the limit);
- a **uniqueness** or **canonical isomorphism** theorem (any two objects
  satisfying the hypotheses are isomorphic);
- a **density** or **closure** theorem (the constructed object is the closure
  of the stages);
- a **characterization relative to fixed data** (the object is unique *given*
  those stages and that dynamics).

Each of these derives a conclusion *from* the hypotheses. A converse derives
the hypotheses from the conclusion, and needs its own theorem. Where only one
direction is proved, the display states that direction — an isomorphism, a
uniqueness, an inclusion — rather than an equivalence.

Adopted 2026-09-03 after the Level III freeze: the propagation round drafted
`OI_Q iff quasilocal fixed-lattice QM`, propagated it to six sites, and passed
the gate, while the kernel proved only that the region completion is the unique
quasilocal system carrying the substratum's stages and dynamics. Nothing in the
kernel derived the OI_Q conditions from the existence of such a system. The
error was in prose strengthening the directionality of a proved theorem, and it
was caught in owner review rather than by any check; the same-session
correction restated the box as the uniqueness theorem and added the missing
scope guard at all six sites.

Enforcement: reviewers check each displayed equivalence against its cited
theorem statements, one direction at a time. In a research thread whose target
is an equivalence, the audit file carries the two directions as separate
pre-registered questions with their own status.

## §A.35 Registry contract for the Lean-to-manuscript census

`tools/lean_manuscript_census.py` (release-gate step `lean-manuscript`) is
complete **relative to the maintained registry**
`verification/lean-manuscript-census.json`: it resolves every cited kernel
identifier, refuses a paragraph that cites a superseded identifier without its
successor, requires every `OIBridge` module to carry a disposition, and
requires every family the manuscripts carry to name at least one anchor that is
present. It cannot infer that a theorem inside an existing module has become
stronger. A strengthening whose supersession entry or anchor is not recorded
passes all four checks.

The contract that closes the gap: **every publication-facing strengthening of a
theorem inside an existing module updates the registry in the same commit**,
with a supersession entry for the identifier it replaces and an anchor for the
statement the manuscripts must now carry. A new module is caught mechanically
(it has no family); a stronger theorem in an old module is caught only by this
contract. The registry is part of the change, as the `.tex` is part of a
manuscript edit (§A.25 step 5).

Adopted 2026-09-05 at the census round: the census note first promised that any
kernel strengthening reaching the guards and not the papers would be caught at
the next run, which the mechanism does not deliver on its own; one family
recorded as carried by the SM paper named no anchor, so its result could have
left the paper unnoticed. Both were corrected in owner review.

Enforcement: guard `R7-MSP` pins this section, the anchor requirement in the
census tool and the contract sentence in the registry; reviewers check that a
commit strengthening a theorem in an existing module touches the registry.

## §A.36 Placement of verification artifacts

New audits, preregistrations, results and amendments go under a **programme**
or **audit** directory inside `verification/`, never at the `verification/`
root. A new artifact's home is decided by the **programme/audit hierarchy** —
and by the programme's own index once one is present — placed with the round
or the audit family it belongs to; a round whose category is genuinely new
adds a directory rather than a root file.

`verification/MIGRATION-MANIFEST.md` governs a narrower thing: the migration
destinations of the **existing grandfathered root artifacts**. It is not, and
cannot be, the authority on where a future artifact belongs — a new round has
no source entry in a mapping built from the old root set.

The root is reserved for `README.md` (the landing page), `ROADMAP.md` (the obligation
queue frozen as a historical record at `9613b21c`; planning and priorities are kept in GitHub
Issues, §A.43) and the manifest itself.

Preregistration and outcome stay **together**, inside the round that produced
them, with amendments in that round's `amendments/` subdirectory. They are not
split into global `preregistrations/` and `results/` folders: the split-PR
protocol already separates them in time, and separating them in space as well
leaves the relationship recoverable only from filenames.

`lean/`, `lean-mathlib/` and `coverage/` are out of scope for this rule. They
are technical subsystems with their own structure, and their layout is governed
by their own conventions.

Enforcement: `tools/artifact_placement_check.py` (release-gate step
`artifact-placement`) fails on any root-level `verification/*.md` the manifest
does not account for — the manifest serving there as a grandfather list, not as
a destination authority. The check is one-directional — it never complains that
a manifest entry has moved to its destination — so it holds across the
migration without amendment. It carries a self-test that drives the real
comparison through an unlisted name, a grandfathered name and an
already-migrated name.

The manifest's two forms are rendered from one mapping in
`tools/build_migration_manifest.py`, and release-gate step `manifest-drift`
runs that script's `--check` mode, which re-renders both and compares them to
what is checked in. A hand-edit to either generated file fails the gate. That
mode requires no particular layout on disk, so it holds after the migration as
well as before; the separate `--verify-tree` mode, which asserts the mapping is
in bijection with the root artifacts, is meaningful only beforehand and is
opt-in for that reason.

---

## §A.37 Round lifecycle before V3 (record)

This section is a record. It governs no new round and provides for none: every round begun after
`V3-11`'s landing runs under §A.39. It keeps what is needed to read the records of the rounds that
landed before V3, each of which keeps the protocol under which it landed. The full text of this
section as it governed those rounds is `AGENTS.md` at `f9a9acaa44e4982d7814200c46bf1da222b4cbfc`,
and each round's own frozen chronology control states its shape in terms; a preregistration is not
reinterpreted after its outcome is known.

### How those rounds ran

The earliest rounds ran in three pull requests: a control plane carrying the preregistration
alone, an execution, and a separate landing. From this section's adoption they ran in two: the
control plane, then one execution pull request that, once its head was certified, carried the
landing as well. The control plane was reviewed, amended before its merge and only then, and
merged before any execution object existed; merged, it was immutable, and an execution that
diverged from it recorded the discrepancy rather than repairing the freeze. Its merge commit was
the mandated execution base, from which the execution branched and from nothing else.

Before certification an execution never absorbed later main: no merge from main, no rebase, no
amend, no force-push. Certification fixed the sealed execution commit, which never changed. The
landing merge took current green main as first parent and exactly that commit as second, with
conflicts resolved in the landing and never in the sealed commit. A **sealing** round, one whose
preregistration prospectively owned seal state, then took a pin commit that recorded its sealed
head and landing merge; a **non-sealing** round took the landing alone. Freezes written before
that wording say **guarded** and **unguarded** for the same distinction, and keep the meaning
their own chronology controls fix.

### The vocabulary of their records

- `D` — the drafting snapshot: the commit against which a control plane was written and its
  drafting-time measurements taken. Never the mandated execution base merely because the control
  plane was drafted from it.
- `B` — the mandated execution base: the certified merge commit on `main` of the latest
  control-plane artifact governing the round, the preregistration or its latest
  execution-affecting append-only amendment.
- `M` — a candidate control-plane merge, built by continuous integration to test `B`-scoped
  conditions before `B` existed; predictive test state only.
- `E` — the sealed execution commit, certified at its exact head.
- `L` — the landing merge, first parent main and second parent `E`.
- `P` — a sealing round's pin commit, after `L`.
- **execution mode** and **archive mode** — the guard's two ancestry checks for a sealing round:
  against its base while it executed, and, once pinned, against the sealed object, whose pinned
  merge's second parent had to equal the sealed head.
- **seal records** — from `SI-2`'s landing, one JSON record per round under
  `verification/seals/`: `kind: "sealed"` with `base`, `sealed_head` and `merge`, or
  `kind: "base-only"` with `base` alone. Before `SI-2` the same state was legacy constants in the
  guard file, which `SI-3` removed.
- **`control-plane-preconditions` blocks** — rows scoped at `D`, at `B` or from `D` to `B`,
  which a control plane could carry for mechanical checking.

### Their records now

The records of those rounds — their preregistrations, amendments, result notes, seal records under
`verification/seals/` and `V2` certificates under `verification/certificates/` — are listed with
their blobs in `verification/infrastructure/legacy-records.json`, and the release gate's
`legacy-records` step keeps every one unchanged and admits no new file under a closed namespace
(§A.39). The mechanisms that checked their chronology at every later head — the guard's ancestry
and seal clauses, the control-plane base check and lint, and the `V2` certificate verifier — were
retired by round `V3-14`, whose preregistration lists what each checked and what now protects it.

A question one of those rounds left open, or froze and never executed, is taken up by a new native
round, which cites the old freeze as provenance and leaves the old record as it stands.

---

## §A.39 Native V3 rounds

From `V3-11`'s landing every new round runs under the native lifecycle of
`verification/infrastructure/v3/architecture.md`. `V3-9`, which adopted this section, ran under
§A.37; `V3-10` and `V3-11` ran under it as provisional pilots. Each round keeps the protocol under
which it landed:

1. **One pull request from `D`.** The round's control plane — its preregistration, carrying one
   `v3-round` block and one `v3-governed-paths` block, and any amendments — is drafted on a single
   pull request from the drafting snapshot `D`. Drafting ends when the owner designates the exact
   commit `F`. No commit after `F` changes the control plane.
2. **Linear execution to `E`.** The execution commits follow `F` linearly. The owner designates the
   certified execution head `E`.
3. **Reconciliation, if needed.** Later history enters the round only through reconciliation
   merges after `E`: first parent a later base on whose first-parent chain `D` lies, second parent
   `E` or the previous receipt commit. The last reconciliation is `Λ`. Conflicts are resolved in the
   reconciliation, never in `E`, and **by merits, not by side**: each row or block is taken from
   the branch that owns it, the round's own from `E` and every row a later round has moved from
   the base. A clean automatic merge is not evidence of a correct one where both sides touched the
   same files; compare the landing with the execution's own diff and account for every difference.
4. **The receipt.** `tools/v3_receipt.py` builds the receipt from the round's exact object ids and
   the attestation records the host holds. `Q` is a single-parent child of `Λ` that adds only the
   receipt and, for a sealing round, its seal record. `tools/v3_verifier.py --verify-round Q` must
   print `VERDICT  HOLDS` before the pull request lands.
5. **Landing.** The pull request lands through ordinary review and merge. How it lands is not part
   of the round's validity.

**The check runs at `F` and `E`.** A `check-run` attestation names the commit it was run on. Before
`F` is designated, the round's branch is held at exactly `F` and the workflow is dispatched on it
(`workflow_dispatch`); the run whose `head_sha` is `F`, with every job green, is `F`'s `check-run`
attestation, and only then is `F` designated and the branch moved on. `E` is attested the same way
before it is designated. A pull-request run tests a synthetic merge, not `F` or `E`, and is not
recorded as their attestation. These are host attestations, which the receipt records and no
predicate of `tools/v3_verifier.py` reads. So a red pull-request badge on a round held at `F` or `E`
is diagnosed against the exact-head run first; it is never cured by merging main into the round
before `E`.

**A halted round.** A round that halts after `F` instead of reaching a designated `E` follows the
specification's `S12`: it appends the withdrawal commit `W` when execution commits exist, or,
when none exist, the single-parent child of `F` that changes only record paths and carries the
result note; it reconciles as `S9` requires; it builds a halted receipt with
`tools/v3_receipt.py`, which carries `F`'s owner-designation and `check-run` attestations and none
for `E`; `--verify-round Q` must hold; and it lands through the same ordinary pull request.

**Authority.** A native round is protocol-valid exactly when `tools/v3_verifier.py --verify-round Q`
prints `VERDICT  HOLDS` on its receipt commit `Q`. The release gate's `v3-receipts` step runs
`tools/v3_verifier.py --receipts` at the commit under check: it verifies every receipt in the tree
from the commit that last wrote it and fails on any that does not hold, so the required
`Mathlib bridge` check carries the V3 verdict. The host attestations a receipt records, the owner's
designations and the check runs, are outside the verifier's semantics: no predicate reads them.

A native round carries no guard clause, seal manifest record, round certificate or
`control-plane-preconditions` block: its receipt, `verification/receipts/<round>.json`, is its
protocol record. The guard (`V1`) keeps running on its pull request as on any other and still
fails the release gate on a failed check, but it checks content — kernel modules, manuscripts and
notes — and never a round's chronology; it does not decide whether a native round is
protocol-valid.

**Two immutabilities, kept apart.** They protect different populations by different mechanisms, and
neither stands in for the other:

- **Native rounds' records** — each round's record directory and seal record — are kept by
  `tools/v3_verifier.py --receipts` (the specification's `G13`): once a round's receipt holds, its
  record directory and seal record at every later commit must be exactly those at its receipt
  commit. A correction is made by a new native round in its own record.
- **The records of the rounds landed before V3** are kept by the release gate's `legacy-records`
  step, `tools/legacy_records_check.py`: every record listed in
  `verification/infrastructure/legacy-records.json` keeps its blob, and no file is added under a
  closed namespace. The manifest changes only as the governed work of a native round whose receipt
  holds and whose governed paths name the manifest: a migration, a repair or a change to the
  population is a native round, and a commit that changes a record and the manifest together
  fails.

**Destructive transformations.** A mechanically destructive round states separately whether it
retires authority, reachability and physical presence. Every physical edit is frozen explicitly;
no deletion is authorized solely because an algorithm inferred the deleted code to be dead.
Preservation is checked independently, mutation-tested in both directions, and the exact generated
executable tree is exercised in CI before freeze. Beside the transformation, the freeze therefore
carries:

- **the edit ledger** — every change as a splice of the base: its span, the hash of the old text,
  the new text and its hash, and the reason for it. The ledger is the authorization; nothing
  outside it may change. An algorithm that finds dead code is a discovery mechanism: a deletion it
  proposes exists only as its own entry in the frozen ledger;
- **a preservation checker independent of the transformation** — it imports nothing from it,
  rebuilds the expected output from the base and the ledger alone and compares bytes, and checks
  what is retained structurally: retained functions untouched, control flow removed only with its
  governing block, nothing removed from a surviving block but what the round retires, no in-place
  change removed from an object, or an alias of one, that surviving code reads, and no binding
  removed that surviving code still resolves to. Deleting or rewriting retained code must fail it,
  and so must restoring retired code;
- **the execution evidence** — the workflow run, on a disposable branch, on exactly the predicted
  execution tree less the result note, and in every event mode used to certify `E`. The runs are
  design evidence recorded in the preregistration, not `check-run` attestations.

---

## §A.42 Durable evidence and self-contained verification

An enduring claim (a research result, a certification or a governed decision) can be re-established
by an independent reviewer from `main` alone.

1. **What a claim rests on.** A computational claim names a commit reachable from `main`, the
   command that regenerates its result, and the result to expect: stated in the record, or in a
   small structured file beside it when the record cannot state it or the environment must be
   pinned. Only deterministic outputs are expected, not timestamps, durations, cache behaviour or
   output order.
2. **Provenance is not evidence.** CI runs and logs, run and job ids, host comments, scratchpads
   and commits not reachable from `main` may be cited as provenance. None of them is the sole
   support of an enduring claim, and naming such content by id or digest neither retains nor
   establishes it. Content a claim needs from an off-`main` commit lands on `main` no later than
   the claim.
3. **Resolvable identifiers.** Every full commit or blob id added to a governed record names an
   object that exists in the repository when the record lands, and an id offered as a claim's
   support names one reachable from `main`.
4. **Exact bytes.** A claim about an artifact's exact bytes, such as its digest or a line
   position in it, is made only when that artifact is small and on `main`. Raw logs and
   transcripts are otherwise not committed. Anything committed is first scanned for
   secrets and sensitive data (tokens, keys, signed URLs, IP and e-mail addresses); a redaction is
   recorded, and the redacted copy carries its own digest.
5. **Necessity, not exposure.** Only what a surviving claim needs is retained. An expiring log, a
   ref that may be deleted or a run inventory is not a reason to retain anything, and its loss is
   not recorded. Before a branch is deleted, check that no surviving claim rests on content that
   only the branch holds.
6. **Forward only.** Frozen records are never edited (§A.39, `legacy-records`). A mutable file
   that cites content not on `main` is corrected in place (§A.27, §A.30); a frozen record is
   corrected only by a new native round. Retention never strengthens a claim, and never repairs a
   failed check by changing its evidence.
7. **Native rounds.** Receipts record host attestations as §A.39 defines them; this section adds
   no verification, and no retained or local output is a `check-run` attestation. `E` is on `main`
   once the round lands, so the round's workflow run at `E` re-establishes its computational
   claims, and no separate retention pull request is needed. An owner designation a record relies
   on is quoted in that record with its author and time.
8. **Trace every off-`main` reference.** Every reference a record makes to content not on `main`,
   such as a commit, branch, pull request, Issue, comment, CI run or path, named by id or by number,
   is traced to the claim it is attached to when its landing is planned (before freeze for a frozen
   plan), so that what a claim needs lands no later than the record, and again before it lands. Each
   reference is classified by reading that claim:
   - **provenance:** the claim does not use the referenced content;
   - **support on `main`:** the content the claim uses (for a result proved elsewhere, its proof) is
     on `main` and supports the claim as it stands there; any difference from the cited version is
     stated;
   - **support off `main`:** a gap.

   "Provenance only" is a finding about each reference, never a label applied to a group of them. A
   record that says a result is proved from, inherits, uses or preserves another record's result
   cites support. A result, control or verdict that depends on commits, such as on their order or
   ancestry, uses those commits, and copying their files to `main` does not make them reachable from
   it. A gap is closed no later than the record lands (item 2): by landing the content the claim
   needs, or, for a mutable record, by narrowing the claim (item 6). Keeping the branch that holds
   the content does not close a gap. Neither does assigning it to an Issue, which records
   responsibility, not retention. A gap that cannot be closed lands only by a recorded owner
   decision; a record on `main` quotes it with its author and time (item 7) and names the claim it
   leaves unsupported, and it is then an exception to item 2 for that claim alone.

Records frozen under this section's earlier form, and rounds frozen at `F` under it, keep the form
under which they were frozen; a preregistration is not reinterpreted. That form is `AGENTS.md` at
`df9e601ebe2a4e5af2a82f2d06ca2797c3a10f88`. The evidence-retention archive those records cite is
read from `main`'s history: `verification/audits/evidence-retention/` at
`48b18ac54e39920a4fc4bbb8ee1d1b6cebea2c29` (tree `c8b7e8861dfbb79af1a71c8cef8fcfaf0acea85e`) holds
the objects it retains, its manifests and its tools, and a recipe that names one of those tools runs
at that commit.

Enforcement: reviewers check items 1–6 and 8 on every record that lands, beside byte identity, CI
and verdicts. Item 8 applies to every landing after its adoption, frozen records included; it
changes no frozen record's text or verdict. A gap it finds in an earlier landing is closed by
landing the content the claim needs, or by correcting the citing record as item 6 allows.

Adopted 2026-10-16, after an audit of `main` at `fc5abade` found frozen records citing commits off
`main`, CI log citations that expire, and cited logs held only in a session scratchpad. Reduced to
this form on 2026-10-20, after a cost review found that no manuscript claim cites a CI run, that every
build re-checks the kernel's claims, that receipts' attestations are provenance the verifier never
reads, and that the gate's history-mode checks re-verified inputs that could no longer change on every
build.

---

## §A.43 Issues for plans; PR-first publication for active work

**Planning-only, inactive and not-yet-started threads use open GitHub Issues**, not
placeholder pull requests. An Issue states the question, scope, next action, dependencies
and activation condition; it is not evidence or a governed native-round control plane.
**Active research, formalization, native V3 round drafting, audits, extractors and repairs
use one guiding draft pull request**, opened after the first scoped active commit.
A research-only thread currently producing or independently reviewing substantive
calculations is active even if no result is adopted or merge is planned; historical
results on a paused thread do not alone keep its PR active. The PR tracks pushed work in progress; a
local checkout, agent scratchpad or private worktree is not the authoritative tracker.
Reuse a thread's guiding PR; reviewers and checkpoints do not each need separate PRs.
A draft PR is neither approval nor certification nor the durable evidence on `main`
required by §A.42.
The open Issues, under §A.45, are the repository's record of planning and
priorities; `verification/ROADMAP.md` is frozen and is not updated. Neither confers scientific
status, which rests on the proofs, Lean modules, manuscripts and verification records themselves.

1. **Make the work visible at the right stage.** Open an Issue for a proposal or backlog
   item. When substantive work starts, open or reuse its guiding draft PR after the first
   scoped active commit and link Issue ↔ PR, before extended work or independent review.
   Identify the objective, base or drafting snapshot `D`, authority limits, dependencies
   and next check. For native rounds, opening and drafting the control plane from `D`
   is already active work requiring the §A.39 one-PR-from-`D` lifecycle; an Issue cannot
   replace that PR. Before `F`, the round PR branch may receive only single-parent commits
   changing that round's permitted preregistration/control-plane files. Every other
   checkpoint must go to a linked research or staging branch; push its safe commits and
   link their exact SHAs from the guiding PR. Do not leave substantive work only locally.
2. **Publish checkpoints continuously.** Run the applicable cheap local checks (§A.40),
   then commit and push each meaningful milestone promptly to its workstream branch,
   rather than holding it until independent review, F designation or merge approval.
   Incomplete or failing work may be published as clearly labelled `WIP / UNVERIFIED`,
   with the failing checks and limitations stated. Keep the guiding PR's head, description
   and checkpoint comments aligned with the actual current work and its exact SHAs.
   Reviewers inspect pushed immutable SHAs and record verdicts and outstanding findings
   on the guiding PR. A reviewer's local-only results are not a substitute for a pushed
   author checkpoint.
3. **Keep history and freezes intact.** Do not silently amend, force-push away or delete
   prior reviewed candidates or evidence. If the next candidate must be re-cut from an
   incompatible `D`, preserve the old head under a named remote ref before a separately
   authorized, lease-checked head update, or open a linked successor draft PR; any
   re-cut must still satisfy §A.39's single-parent, control-plane-only path from `D`.
   From the start of a candidate `F` or `E` exact-head hold until owner designation or
   explicit release of that hold, the round's branch must not move. After `F` is
   designated, §A.39's linear `F`→`E` execution and reconciliation rules govern it.
4. **Do not confuse publication with authorization.** An agent's WIP branch push or draft PR update
   is made by the designated writer of that branch under a recorded owner authorization that covers
   the work (§A.45 rule 3), a work package or another, with §A.51 item 3's preflight and read-back;
   a text write is made under §A.49. It does **not** authorize F/E designation, acceptance, merge to
   `main`, destructive ref movement or branch deletion. Before pushing, inspect every workflow that
   the push or its pull request triggers, including path-filtered workflows whose triggers depend on
   the diff or branch history (especially a non-fast-forward update). A push to a special trigger
   branch that starts a governed launch is itself a launch. A `workflow_dispatch` or special launch
   needs a work package that names it (§A.51 item 4), or otherwise the owner's approval each time.
   Ordinary automatic draft-PR CI is not an exact-head F/E attestation (§A.39, §A.40).
5. **Exceptions are narrow and explicit.** An owner-imposed hold on pushing must name
   its affected ref or artifact, reason and release condition and be recorded on the
   guiding PR where safe. Never infer a blanket `no push` rule from `no merge`,
   `no dispatch`, `no F/E designation`, or a hold on a special launch branch. §A.28's
   permanent-repository burden remains decisive for what lands on `main`; the following
   public-branch exclusions apply to *every* push, including WIP. Do not publish secrets,
   unredacted sensitive logs, prohibited artifacts or bulky temporary repositories;
   follow §A.28 and §A.42 and publish safe source, structured evidence, digests and
   traceable omission notes instead.
6. **Retire inactive planning PRs without losing work.** When a PR is only a plan or
   backlog placeholder, first open an Issue carrying its open work, decisions and links
   to the original PR, branch, immutable commit SHAs and source/evidence paths. Cross-link
   the Issue from the PR and close that PR **without merging**; preserve its branch,
   commits, discussion and research artifacts. Do not delete refs, rewrite evidence or
   imply that unlanded claims are adopted. Link any subsequent active draft PR to the
   Issue, checking its actual base and existing evidence anew. A PR merely waiting for
   CI, review or a governed authorization is still an active PR, not a planning-only PR;
   do not close it to satisfy a count. A native V3 round with no designated `F` may be
   retired to an Issue only after any candidate-`F` exact-head hold is explicitly
   released; resumption requires a new guiding PR from a current `D`, citing the closed
   PR's control plane and immutable commits as provenance. Native V3 rounds otherwise
   retain §A.39's protocol throughout.

---

## §A.44 Structured evidence for computational verdicts

A verdict, stage requirement or control that decides what a CI run showed reads **structured
data**:

- the exit status of the check that computed the fact;
- the host's run, job and step records (identity and conclusions), read from its API, which
  returns them whole;
- files the check writes in a stated schema, where the claim's evidence can retrieve them (§A.42).

It does not parse free-form log text. Where a fact is observable only in a tool's printed output,
such as a build status, a cache result or a report a compiler prints, the workflow turns it into a
structured signal inside the job. Either the check that reads the output succeeds or fails, or it
sets an output that a marker step's `if:` condition reads, so that a step's conclusion carries the
fact. A marker step's name states the fact it records, and its condition is part of the frozen
workflow edit.

A served log is not complete evidence. The host serves a bounded tail of it, cached builds change
what earlier steps print and so where later lines fall, and its retention expires. A verdict read
from it inherits all three, and the absence of a line from the served part proves nothing about
the part not served. Logs remain diagnostics, and provenance under §A.42 item 2.

A preregistration frozen before this section keeps the evidence form it froze (§A.39). Control
planes not yet at `F` move to this form.

Adopted 2026-10-23 after the KTRANS-SEP-1 halt and its successor's drafting (lessons register).

---

## §A.45 Planning, priorities and authorization in Issues

GitHub Issues carry the planning record: what is owed, its priority, its prerequisites, its
readiness and its authorization. Each accountable Issue opens with a planning-status block. The
rules below govern that record (owner, 2026-11-03).

1. **Planning only.** GitHub Issues govern planning and priorities (§A.43). Scientific status lives
   in the linked evidence: proofs, Lean modules, manuscript statements and verification records on
   `main`. It never lives in an Issue, a label, a Project card or an Issue's open or closed state.
   Where an Issue and its source disagree, the source governs, and the disagreement is a finding.
2. **Administrative acts are not scientific acts.**
   - Closing an Issue never changes scientific status.
   - Creating a tracking Issue does not constitute proof, does not adopt a premise and does not
     authorize execution.
3. **A planning-status block grants no authorization.** An *Authorization* entry links the owner's
   recorded comment that grants it. It reads `not authorized` when no such record exists. **A
   priority is never authorization.** No work starts without readiness, recorded owner
   authorization, a designated writer and no conflicting writer:
   - the item is `ready`;
   - a recorded owner authorization covers that work;
   - a designated writer is recorded for that work;
   - no active item with a different writer writes the same branch, file or artifact.

   A work package (§A.51) is one such authorization: it covers the work its record names, by its
   designated writers, without a further authorization for each step, except as §A.51 item 2
   requires.

   Several items may be active at once (owner, 2026-11-03). Each new start also respects §A.40's
   resource limits.

   *Maintenance.* Planning-status entries, labels and Project cards may be updated directly to
   record an existing owner decision or a sourced fact, with a short source-citing comment. Such
   updates may not resolve an undecided question, widen an authorization or change scientific
   status. Changes to the rules of this section, to tiers, or to permission to start, integrate or
   publish require explicit owner approval.
4. **Four attributes, kept separate.** The planning-status block records:
   - *Tier* (priority);
   - *Prerequisites*;
   - *Readiness:* `ready`, `blocked: <prerequisite>`, `blocked: owner questions` or `undetermined
     pending owner decision`;
   - *Authorization:* `not authorized`, `read-only audit`, `paper-only`, `execution` or
     `undetermined pending owner decision`;

   and a *Status source* that links where the item's scientific status is established. Scientific
   status is not an attribute. `undetermined pending owner decision` names an open owner question,
   stated in the entry. It is not `ready`, it is not an authorization, and it grants no permission
   to start work. An Issue that carries several obligations lists them as rows of one table in its
   block, each with its own identifier and attributes.
   A block written after §A.47's adoption also carries that section's *Goal link*, which is planning
   only and is not a fifth attribute of the item's status.

   **Labels** summarize the block for filtering and never replace it: `tier: foundational`,
   `tier: high`, `tier: supporting` or `tier: exploratory`; `tier: provisional`; and
   `readiness: ready`, `readiness: blocked` or `readiness: partly ready`. An Issue with several
   obligations takes the highest tier among them. `readiness: partly ready` marks a block in which
   some parts are `ready` and others are not; a block whose readiness entry reads only `per part`
   takes no readiness label. Authorization has no label: it is read from the block and its linked owner
   record.
5. **New premises.** A proposal that adds a premise, mechanism or selection principle is judged
   under §A.29.
6. **One obligation, one accountable Issue.** A pull request is never an accountable home. A new
   deferral names its Issue when it is recorded.
7. **No formal holds** (owner, 2026-11-03). Formal holds are retired as a scheduling mechanism. All
   five previously held PRs enter the ordinary prioritized backlog. Backlog inclusion does not
   authorize execution, integration, publication or scientific claim promotion. Retiring the holds
   authorizes no new work, integration or publication, and waives no review or CI requirement. This
   rule supersedes the hold statements about #1009, #1023, #1011, #1003 and #918, wherever recorded,
   as a scheduling mechanism only; every other requirement in those statements, such as merge
   gates, reviews, CI or audits, remains in force as last recorded by the owner. Apart from the hold
   itself, a requirement that lasts while a hold is active, or that waits for a hold's release or
   lifting, is not discharged by this retirement; it stands until a recorded owner decision
   resolves it. This retirement affects only the five named formal PR holds. Separate restrictions,
   including #914 decision 7's readiness-dependent condition, are unaffected. Work starts only
   under rule 3. Integration and publication remain separately gated; each needs its own recorded
   owner authorization:
   - **Integrate:** reviewed work enters `main` with its scientific scope preserved.
   - **Publish or strengthen claims:** this requires physical justification, proof and
     publication-specific verification.

   Permission to investigate is not adoption of a proposed mechanism.

**Priority tiers.**
- **Foundational:** questions that determine OI's mathematical validity, its physical foundations
  or its central explanatory claims.
- **High:** major obligations that unlock foundational results.
- **Supporting:** important corrections, subsidiary derivations and dependencies.
- **Exploratory:** longer-term hypotheses and extensions.

A tier not marked provisional in its block is the owner's ranking (2026-11-03). A tier marked
provisional — `(provisional)` in the block, summarized by the `tier: provisional` label — is a
classification proposed in the 2026-11-03 migration of the planning record: it is not an
owner-adopted priority, implies no authorization or scientific acceptance, and is not a permanent
priority decision. These names are
distinct from the queue labels P0–P3 of the frozen `verification/ROADMAP.md`.

**Where things live.**
- The Issues hold each question, its scope, its quoted status and its planning-status block.
- [OI ↔ QM obligations](verification/programmes/oi-qm/OBLIGATIONS.md) holds the prerequisite
  matrix and logical (L) edges. Amend it by reviewed PR. Preserve #914 as decision history.
  Use #1958 for methods and synthesis and #1973 for milestones. Record each new decision on
  the accountable Issue and link affected Issues. A programme-wide decision belongs on its
  relevant guide or milestone Issue with links back to the investigations.
- Track each distinct investigation directly. Reuse an existing Issue when possible. A parent
  is optional. Use native dependencies for actual work blockers, not every research link.
  On [Activity](https://github.com/users/amaybaum/projects/3/views/2), set Programme to the
  primary question's area and keep its filtered view in sync. The Project README lists the
  areas. Programme is independent of §A.53 workstreams. At each transition verify both the
  card and native Issue status against the decision. Closing an index retires no obligation.
- The GitHub Project *OI Research Programme* shows administrative activity on Issues only, including
  which items are active; a pull request is tracked through its accountable Issue (§A.43), not as a
  card of its own. Project Status grants no authorization and confers no scientific status.
- `PO-1102`, cited in Authorization entries, is the paper-only authorization in #914 comment
  6567198108 for its named workstreams A–F: "planning, source reading, paper derivations and review
  preparation, not reopening any frozen execution stage".

---

## §A.46 Research records on `main` and established claims

`main` is the authoritative research record, not a collection of proved theorems only. An
incomplete scientific programme is distinct from an incomplete verification of a specific claim:
the first may have records on `main`; the second is a gap to be fixed. Presence on `main`, or a
citation to a file on it, never by itself certifies a premise for future research.

1. **Established claims.** A claim is presented as established only when it can be verified from
   `main` and its evidence meets the verification standard for its kind (§A.42; the Code Review
   Rules, "Keep verification layers distinct"). A claim landed under an owner exception to §A.42
   item 2 (§A.42 item 8) is not established.
2. **What lands.** Research evidence may land on `main`, even if its programme is unfinished, when
   an established claim needs it, when it is needed for reproducibility or to support records
   already on `main`, or when item 8 preserves it; its provenance, assumptions, status and
   limitations are stated accurately. Work that meets none of these conditions stays on its branch,
   tracked by its guiding pull request or Issue (§A.43). §A.42 item 5 and §A.28 govern what is
   added; item 6 governs removal.
3. **Results that are not established.** Incomplete, negative and inconclusive results that do not
   meet item 1's standard are not presented as established conclusions. Keeping or landing a record
   strengthens no claim (§A.42 item 6).
4. **Unverified claims on `main`.** A claim on `main` whose verification is incomplete, including
   one in a paper-only research record, has a stated status, an accountable Issue and a remediation
   plan; a status label alone does not resolve a verification gap. Its record distinguishes
   independently verified, partially verified, exploratory and known-invalid results, in the record
   or, for a frozen record, in a mutable record on `main` that cites it; a status that contradicts
   the frozen record's own conclusion is a correction under item 5 (§A.42 item 6; §A.45 rule 1).
   The same record states each such claim's remediation plan: the current evidence level, the
   verification that is missing, the accountable Issue, and the evidence or decision that would
   resolve the gap. A remediation plan authorizes no work (§A.45 rule 3) and may state that the
   obligation remains open.
5. **Remediation.** A gap is fixed by meeting item 1's standard, for example by landing the missing
   evidence, re-running the computation or recording an independent review on `main`. A conclusion
   that cannot be verified is narrowed or withdrawn where it is stated (§A.27, §A.30) or, in a
   frozen record, by the applicable reviewed round (§A.39; §A.42 item 6), and the evidence behind it
   stays unless it is removed under item 6.
6. **Removal and disposition of evidence.** Removal of research evidence from `main` is never
   automatic. It needs a specific justification, a documented audit of what depends on it, a
   recorded disposition, the original kept reachable in Git history without rewriting history, and
   separate owner authorization. A frozen record is removed only by the applicable reviewed round
   (§A.39; §A.42 item 6), never through ordinary cleanup; a record listed in
   `verification/infrastructure/legacy-records.json` is removed only as §A.39 provides for that
   manifest.
   Verified evidence, including verified negative and conditional results, is kept on `main`.
   For other material that has not met the verification standard for its specific claims, the
   normal proposed disposition is removal from the current tree *if the audit establishes that it
   is unnecessary*: no surviving claim depends on it; it is not needed to reproduce, check or
   interpret a retained result, including a negative result; and no code (Lean imports and scripts
   included), census, CI, frozen protocol, audit trail, governance requirement or retained record
   relies on it. The audit checks incoming citations and references as well as outgoing
   dependencies, and affected mutable references are repaired in the same reviewed change. A label
   of "unverified" is not a substitute for this audit, and the lack of a separately named reviewer
   does not by itself make unverified a computation that reproduces from `main` over its controls,
   or a kernel-checked theorem for the statement it proves. Unverified material that is still
   needed is kept only with its verification status and limitations stated in it or, for a frozen
   record, in a mutable record on `main` that cites it (item 4), and item 7 bars its use as
   established evidence; the evidence is fixed, or the claims that depend on it are narrowed or
   withdrawn (§A.27, §A.30; item 5), rather than the evidence deleted.
7. **No silent reuse of unverified premises.** Before a new result or established claim relies on
   existing research evidence, its reviewer identifies each material premise, checks the supporting
   evidence and assumptions against the applicable verification standard from `main`, and traces
   dependencies under §A.42 item 8. An unverified record, an author-posted acceptance, an Issue,
   or the mere presence of a file on `main` cannot serve as verification. Such material may be
   discussed as exploratory or historical context. Its use as a premise of an established claim
   requires independent validation of that specific premise; until then a claim that uses it is not
   established (item 1). A statement refuted on `main` is never used as true in a premise; where a
   frozen record states one, a mutable record on `main` that cites it names the refutation and its
   evidence (item 4; item 5 where it is that record's own conclusion). Verified conditional and
   negative results are eligible on their actual proved scope.
8. **Preserved research records.** A research record may also be preserved on `main` when all of
   the following hold:
   - it contains a substantive, nonredundant result, which may be conditional, negative or
     inconclusive;
   - its precise scope and the limits of its evidence are documented;
   - it has had an independent non-author review (an exact-head review by a further model is
     optional), and the checks its landing requires, including §A.42 item 8's tracing, are complete;
   - it has an accountable Issue, a verification status and, for each verification gap still open,
     a remediation plan (item 4);
   - its preservation has an explicit rationale, and a separate recorded owner decision authorizes
     its merge (§A.45 rule 7).

   Preservation establishes no claim (item 1). A model's acceptance is evidence of review, not
   independent mathematical verification, and landing a record does not change its evidence layer.
   For item 6 and §A.42 item 5, the scoped result of a record preserved under this item is a
   surviving claim that needs the record while that result remains applicable. This does not make
   the result established (item 1) or raise its verification status, and does not bar a separately
   authorized necessity or removal audit under item 6, which may examine whether it still applies.
   Research records that landed on `main` before this item's adoption with the support of their
   own scoped claim as their basis are reconciled with it: a landing-basis statement is corrected
   where needed, and missing verification and remediation information is added, in the record or,
   for a frozen record, in a mutable record on `main` that cites it (item 4), keeping the
   scientific record, its review provenance and its evidence layers. A pre-adoption record
   reconciled under this item counts as preserved under it for the surviving-claim rule, provided
   record-specific verification shows its applicable preservation conditions met and these and
   its historical authorization are documented. Reconciliation does not retroactively certify
   unmet verification or review requirements. Reconciliation removes nothing; removal is governed
   by item 6, and a record that supports an established claim keeps that basis.

Adopted 2026-11-04 by owner decision, after a proposed removal of partially verified research
records from `main` was found to break records on `main` that depend on them. Amended the same day
by owner decision, to make removal the proposed disposition of unverified evidence an audit shows
unnecessary and to bar unverified and refuted premises from established claims. Amended 2026-11-14
by owner decision (`amaybaum`, #1169 comment 6874035457, 2026-11-14T07:45:39Z), to state the
conditions on which a research record is preserved on `main`, what a remediation plan states, that a
preserved record's scoped result is a surviving claim, and the reconciliation of records already on
`main`, as directed by the rulings of 2026-11-13 and 2026-11-14 (#1169 comments 6865680499,
6872005186, 6872344927 and 6872828604). Amended 2026-11-17 by owner decision (`amaybaum`,
recorded at #1169 comment 6939659793), to make an exact-head review by a further model optional,
and the same day by owner decision (`amaybaum`, coordinating session) to state the rules without
naming specific models.

***

## §A.47 Goal link for research decisions

Every decision made during research evaluation is checked against the question: *what is the
ultimate goal, and what are the highest-priority items needed to achieve it?* The ultimate goal is
§A.29's. The programme's target, adopted by the owner and recorded in the planning record (§A.45),
serves that goal and never outranks it. The highest-priority items are the obligations the owner
has ranked highest under §A.45; a provisional tier is not such a ranking.

1. **Where it is recorded.** Each owner-decision record, planning-status block, unit plan or
   preregistration, and review recommendation made after this section's adoption carries a
   *Goal link*. The link names the item the work serves and what the work would decide for it, not
   the outcome expected, and it is not revised once results are in. Work that serves none, such as
   housekeeping, says so. A record frozen before adoption, or at `F`, keeps the form it froze
   (§A.39), and a Goal link is added to an existing block only by the owner.
2. **What it decides.** In addition to §A.45 rule 3, and authorizing nothing itself, work on a
   lower-tier item does not displace work on a higher-tier one without a recorded owner reason;
   opening a supporting or housekeeping unit while a higher-tier item is ready and unstaffed needs
   that reason. This never delays the correction of a refuted or unsupported claim, its
   propagation (§A.25, §A.27), an integrity sweep (§A.26) or a resource limit (§A.40).
3. **What it does not decide.** A goal link is planning, not evidence. It confers no scientific
   status (§A.45 rule 1), grants no authorization (§A.45 rule 3) and moves no claim's valence
   (§A.22). It never licenses a weaker standard of proof, or a conclusion the framework "needs"
   (§A.29). A route closed by controlled computation serves the goal as fully as a route opened.
4. **Gaps.** When the ranking shows an item needed to achieve the goal that no active item serves,
   that gap is itself a finding and is reported to the owner, with its accountable Issue
   (§A.45 rule 6).
5. **Lean-driven research first.** Whenever a scientific investigation admits a substantive
   mathematical formulation, prefer a theorem-driven approach with Lean kernel certification as its
   intended endpoint.
   - Identify the strongest scientifically meaningful theorem, characterization, quantitative bound
     or impossibility result that could advance the research objective.
   - Reuse existing kernel results, definitions and Mathlib infrastructure. Establish novelty before
     introducing new formalizations.
   - Prefer general results over model-specific calculations, and the weakest sufficient hypotheses
     over unnecessarily restrictive assumptions.
   - Use Lean as a research instrument for discovering missing hypotheses, testing conjectures and
     developing proofs, not merely for verifying completed paper arguments.
   - Prefer direct formal proof over repeated paper-only investigations or numerical experiments
     where it is reasonably feasible. Use paper reasoning, computation and empirical investigation
     where they provide a more productive route.
   - Treat positive theorems and impossibility theorems as equally valuable scientific outcomes.
   - Do not pursue trivial, redundant or scientifically unproductive formalizations merely to
     increase kernel coverage.
   - Keep mathematical derivation, physical justification and empirical support distinct. Kernel
     certification establishes the stated mathematical implication, not the physical validity of
     its hypotheses.

   When Lean is not the appropriate approach, state the substantive reason briefly. No additional
   audit or verification machinery is required. This item changes the default research method, not
   the scientific objectives, evidence standards or authorization requirements (§A.45 rule 3,
   §A.50, §A.51). Existing frozen plans remain unchanged (§A.39). Verification remains
   proportionate under §A.41.

6. **Integrated AoP–Lean research method.** Seek the minimal physically sufficient foundations
   of observed physics. Use the reverse-physics approach of Assumptions of Physics (AoP) to work
   back from a specified empirical or operational target to candidate physical conditions.
   Use Lean as in item 5 to discover theorems, expose missing hypotheses and test which weaker
   hypotheses suffice. Construct countermodels to test claimed implications and necessity
   within the stated scope. Justify candidate conditions independently on physical grounds
   (§A.29) and test whether the native dynamics and observer interface can realize the
   conditions and operations the reconstruction needs.

   Record the scoped outcome for each missing condition.

   - **Derived.** It follows from the existing OI foundations.
   - **Additional premise.** The chosen reconstruction needs it as an extra hypothesis, with
     independent physical justification under §A.29.
   - **Unresolved.** Its origin remains uncertain on the available evidence.
   - **Incompatible.** Satisfying it requires revising the existing OI foundations.

   A demonstrated incompatibility has the same scientific value as a derivation. Keep
   mathematical implications, physical justification and empirical support distinct (item 5).
   Reuse existing AoP investigations, Lean results, negative findings and premise ledgers within
   their established scope. Apply the method to authorized work in all OI research directions
   with proportionate verification (§A.41) and under the standing authorization and frozen-plan
   rules (§A.39, §A.45 rule 3, §A.50, §A.51).

7. **Perspective check.** For each consequential result about observational or operational
   capabilities, the existing research or review record answers, in proportion to the claim:

   - *External result.* What follows from the complete mathematical description of the model?
   - *Embedded result.* What can an observer constituted within the model actually acquire, retain,
     calculate, communicate, predict or accomplish?
   - *Connection.* Which steps from one to the other are demonstrated, which need additional
     assumptions, and which are unresolved (§A.29)?
   - *Implementation.* Which preparations, interactions, instruments, resources and controls are
     supplied, which are constructible and which are derived?
   - *Scope and stability.* What survives the relevant enlargement of observational capabilities,
     composition, repeated use and changes in available resources?

   Apply it in research design, derivation, computation, formal verification, independent criticism
   and the final assessment. Where applicable, state the microscopic property, the operationally
   accessible property and the relation between them as separate mathematical statements. In Lean,
   proving an implication is distinct from proving that the candidate dynamics and observer
   interface satisfy its hypotheses. A theorem about the external description stands as
   mathematics within its scope; its physical reading needs the connection justified. A purely
   mathematical result may be classified as such and needs no physical construction. The check
   creates no separate report and asks for no boilerplate: where the distinction is already clear,
   the claim's own wording suffices.

Adopted 2026-11-15 by owner decision (owner `amaybaum`, 2026-11-15). Item 5 added 2026-12-06 by
owner decision (`amaybaum`, coordinating session), for all OI research directions. Item 7 added
by owner decision of 2027-01-02 (`amaybaum`, coordinating session), in force from its merge.

***

## §A.48 Canonical clarity over historical compatibility

The active material presents the clearest scientifically justified version of OI. Active material
is `papers/`, `book/`, the READMEs, AGENTS.md (except its record sections, such as §A.37 and the
provenance paragraphs of §A.42), code comments, and the Lean formalization's names and docstrings.
It excludes verification records and every record that §A.39, §A.42 or §A.46 governs. Historical identifiers, terminology and structures are kept in active material only while
they remain useful; traceability lives in Git history and in the preserved research records, not
in the presentation of the current theory.

1. **Active material states the current theory.** Obsolete terminology, retired premises and
   superseded structures in active material are defects under §A.25. They are removed or rewritten
   where they appear (§A.27, §A.30), as their own scoped and propagated change, not bundled with
   another correction, not kept for compatibility and not explained by historical notes.
2. **Evidence stays trustworthy.** Frozen records, receipts, legacy records, preserved research
   records, and the evidence and status records that §A.46 items 4, 6 and 7 require are not edited
   for clarity (§A.39, §A.42 item 6, §A.46). Clarity never licenses a changed conclusion, a weakened
   claim, a broken proof dependency or a hidden premise; a result that needs a condition states it.
3. **Identifier migration.** A manuscript-facing identifier (a claim, posit, hypothesis or condition
   ID, or a kernel identifier that the manuscripts, the census or a record cites) may be renamed or
   renumbered only by an explicit migration that the owner approves in advance and an independent
   non-author review accepts. The migration:
   - states and demonstrates the clarity gain it delivers;
   - maps every old identifier to its successor, and reuses no ID: no identifier takes a meaning
     different from the one any record has given it;
   - traces every reference across the active material, the Lean modules, the census registry
     (§A.35), the guards and the coverage ledger, and updates each in the same change;
   - leaves frozen and preserved records unchanged, and records, in a mutable index on `main`, the
     successor of every old identifier those records cite;
   - is verified by the build, the kernel and every check that reads the identifiers.

   A §A.35 supersession of a strengthened theorem is not a migration. Outside a migration, §A.30's
   prohibition on renumbering and reuse is unchanged.
4. **Additions and removals carry the same burden** (§A.28). Removing obsolete active material
   needs no reason beyond its obsolescence; removing a scientifically meaningful premise, proof
   condition or dependency needs evidence that the surviving claims remain valid; evidence on
   `main` is removed only under §A.46 item 6.

This section authorizes no work (§A.45 rule 3); cleanup under it is housekeeping under §A.47
item 2.

Adopted 2026-11-21 by owner decision (`amaybaum`, #1169 comment 7058897767), implementing the
principle recorded at #1169 comment 7058521984, within the drafting scope of #1169 comment
7058574403 and the strict reading of identifier reuse confirmed at #1169 comment 7058783437.

***

## §A.49 Automated GitHub writes

Text that an automated agent writes to GitHub (Issue and pull-request bodies, titles, comments and
reviews), whatever the tool, can be changed before GitHub stores it. With Claude Code, long
repository links (`blob` and `tree`) rewritten into code spans and a trailing attribution footer have
been observed; their source and exact rules are not established. Whatever the tool or its attribution
settings:

1. **Check before writing.** Files and directories are named by path and commit, or by a github.com
   repository link (`blob` or `tree`; the URL counted alone, bare or in Markdown) of at most 101
   characters or with a `#fragment`. Text containing a longer such link without a `#fragment`, a
   carriage return or an invisible character (Unicode format characters, category Cf, including
   zero-width characters and the byte-order mark, or a non-ASCII space such as the no-break space) is
   not sent.
2. **Exact read-back.** After every write, the stored text is read back and compared byte for
   byte with an expected text fixed before the write: the text sent, for every body, title,
   comment, review and review comment. The stored text is accepted only when it is byte-identical
   to the expected text, or when it differs from it only by one transformation listed, by
   identifier and version, in the transport-difference allowlist stated in this rule. Each listed
   transformation states the fields it applies to and the exact characters it lets differ, and is
   decided by exact construction. This text is authoritative: a registry in code that applies the
   allowlist lists the same entries with the same effect, and where the two differ this text
   governs. The allowlist has one entry, `footer-attribution-1` version 1: in the body of an
   Issue, a pull request or a comment only, never in a title, a review or a review comment, the
   attribution footer (the line `---` followed by the line
   `_Generated by [Claude Code](https://claude.ai/code)_`) after content that is not empty, once
   at the very end of the stored text and not repeated there, and absent from, or likewise at the
   very end of, the text sent, with only the number of newlines before it (at least two) and after
   it differing; spaces, tabs and every other character are compared exactly. The newlines at the
   end of the content are not protected: where the content ends inside an unclosed block, such as
   a fenced code block, an HTML `<pre>`, `<textarea>` or comment, or a math block, a change in
   their number can be visible, and the footer can fall inside the block or be hidden. For every
   accepted difference, the complete sent
   and stored texts, their SHA-256 digests, the exact diff, and the identifier and version of the
   permitting transformation are kept as a record. The allowlist applies to an operation validated
   under it and to the write that validates an operation (§A.51 item 2); an operation validated by
   an exact match before the allowlist was adopted is held to an exact match until it is validated
   again under the allowlist. A transformation enters, changes in or leaves
   the allowlist only by owner decision, with independent review and its own regression
   controls; none is added because it has been observed. The text sent is chosen from the footer
   handling observed for that operation. Observed with Claude Code on 2026-11-23: comments posted
   through the REST API and pull requests opened through the GitHub connector were stored
   unchanged when the text sent ended with one blank line, `---`, the footer line and no trailing
   newline; a pull-request description edited through the connector had such a footer removed,
   and was stored unchanged when sent without one. Observed on 2026-11-25: Issue bodies edited
   through the REST API and sent without the footer were stored with it appended after one blank
   line, and one sent with two blank lines before the footer was stored with one. These are
   observations, not rules of the tooling. No normalization or fuzzy comparison is allowed. Any
   other difference, or a read-back that fails or cannot be completed, is a mismatch, resolved under
   rule 3.
3. **Resolve each write by its read-back.** Whatever the request returned, rule 2's read-back,
   made in full, decides:
   - *stored exactly as intended* (accepted under rule 2, in one object, with no field the write did
     not send, no label and no state changed): the sequence continues, with no owner decision;
   - *confirmed not stored* (a complete read-back, made after the request has ended and after the
     interval the agent service sets for a result to become visible, and for a create whose request
     returned no id repeated after that interval, shows the write created and changed nothing): the
     write is retried once, counting any earlier attempt of the same write, through the same
     operation and resolved in the same way, and any outcome of the retry but the first is a stop. A
     retry is the same write under the same grant, and validates the operation if it is stored
     exactly as intended (§A.51 item 2);
   - *stored with unintended modifications, duplicate or conflicting records,* or *uncertain*, an
     absence seen sooner and a read-back that fails, is partial or cannot be completed included: a
     stop, never a retry. Every stop keeps the evidence under §A.26, whatever was found, and tells
     the owner through a channel other than an automated GitHub write.

   A stop ends the sequence in which it occurs: no further GitHub write
   or push is made in that sequence, whatever the writer does on the failure; catching or ignoring
   the error does not continue it. A sequence is the writes made by one run of a plan (every
   automated writer runs one), in one writer process unless the plan's record names several, and
   then in all of them. The plan's identifier is fixed in the plan's record before the run and is
   never generated per process. The plan's record is not deleted, replaced or rewritten while the
   plan is active, and a plan whose sequence a halt has ended stays active until a recorded owner
   decision resolves that halt. The end of a sequence is recorded persistently for its plan; every
   process of the plan checks that record at the start of each write and push and again immediately
   before the write request, restarting a process does not continue the sequence, and only a
   recorded owner decision clears the record. Every automated GitHub text write, for every agent and
   session, then stops as well, unless every one of the following conditions holds, each decided
   mechanically from the write, its read-back and the local halt record; a stop the writer
   cannot see there does not count:
   - the read-back succeeded and found the write in exactly one object, and no field the write did
     not send, no label and no state differs from what the write should leave, judged against the
     read made before the write or, for a created object, the values a new object has;
   - every rejected difference lies wholly in a footer-shaped tail after the last character of the
     sent content: the text sent, less the newlines and any attribution footer at its very end
     (rule 2), is not empty and is stored unchanged as the start of the stored text, and what
     follows it there consists only of newlines and at most one exact copy of the attribution
     footer. Any other appended text stops every automated text write. This shape decides only how
     far the stop extends; a difference is accepted only as rule 2 provides;
   - no other operation has a stop under this rule outstanding, that is, one that no recorded owner
     decision has yet resolved.

   When all of them hold, only the failed operation is suspended, for every agent and session: its
   tool (the client, such as `gh api`), its path (the API endpoint, such as
   `PATCH /repos/{owner}/{repo}/issues/{number}`) and its kind of write (such as a body edit, as
   distinct from closing an Issue through the same endpoint). Other operations may then continue, in
   a later sequence, through validated mechanisms, once that evidence is kept and the owner told.
   Only a recorded owner decision resumes a suspended operation, after it is corrected and
   validated (§A.51 item 2), or lifts a stop of every automated text write; a later correction does
   not make a failed write a pass.
4. **No automated form comments.** In a governed thread, an Issue or pull request in which a frozen
   plan, an authority record or an owner decision admits the owner's form comments, no automated
   text whose first line begins, after leading whitespace and in any letter case, with `oi-` is
   written. No existing comment whose first line so begins is edited by an automated agent or tool,
   in a governed thread or elsewhere, nor is such a comment deleted, hidden, replaced or recreated
   by one so as to change what it says. The owner posts form comments by hand.

An authorization to write, for one write or standing (§A.51 item 2), waives none of these rules.

Adopted 2026-11-23 by owner decision (`amaybaum`, coordinating session); rule 2 amended the same
day; rule 4 and the closing sentence on authorizations added 2026-11-24 by owner decision
(`amaybaum`, #1169 comment 7124456482); rule 3 amended 2026-11-25 by owner decision
(`amaybaum`, #1169 comment 7171625550; drafted under #1169 comments 7165155374 and 7166845267), to
end the sequence on every mismatch and to stop every automated text write unless stated conditions
confine the mismatch to the failed operation; rule 2 amended 2026-11-25 by owner decision
(`amaybaum`, #1169 comment 7171625550; drafted under #1548 comment 7166079053), to accept a
difference from the expected text only when it is a transformation listed in the allowlist the
rule states, with a record of it; rule 3 amended 2026-11-27 by owner decision (`amaybaum`,
#1633 comment 7220499370), drafted under #1577 comment 7220195853, item 2, to retry once a write
confirmed not stored and to stop only on the other unresolved outcomes.

***

## §A.50 Actions that need the owner's approval each time

Rules that exist only in a session lapse unless this file states them or the owner restates them.
Beyond the gates of a frozen plan or round, which stand as written, these actions need the owner's
explicit approval each time:

1. merging into `main`;
2. for a plan that changes the posit ledger of `papers/Main.md` (including adding, removing,
   weakening, strengthening, replacing or reinstating a posit), such as the A1 retirement plan of
   #1169: freezing it, amending it once frozen, executing it, or dispatching its trials. A trial is
   any run that uses the plan's designated trial records, executes its trial procedure, or could
   change the plan's scientific status. Unit tests, synthetic controls and ordinary CI controls
   that do none of these are not trials; a case that may be one is put to the owner first;
3. deleting branches, Issues, pull requests or evidence, except deleting a branch reference when
   all of the following are checked before the deletion and the check is recorded, under §A.49, on
   the pull request that merged the branch or on its accountable Issue, stating the branch, the head
   commit checked, the `main` commit checked against and the result of each condition:
   - the head commit is an ancestor of `main`, so that every commit on the branch is reachable from
     `main` and nothing on the branch exists only there (§A.42 items 5 and 8);
   - no frozen record or protocol, verification mechanism (a workflow, including one whose trigger
     pattern matches the branch, a guard, a check or a tool) or operative record (a work package, an
     active workstream's checkpoint, or an open pull request whose base is the branch) depends on
     the branch by its name rather than on commits reachable from `main`; a record that cites the
     branch only as provenance does not count;
   - the branch is not protected by branch protection or a ruleset, and is not held at a candidate
     `F` or `E` (§A.43 item 3).

   The deletion is made only if the branch still points at the head commit checked. A deletion the
   host makes automatically at a merge is covered only when the merge is a merge commit into `main`
   made at the head commit checked, the repository permits no other merge method into `main`, and
   the other conditions were checked and recorded before the merge. Every other deletion of a
   branch, and every deletion of an Issue, a pull request or evidence, needs the owner's approval.
   An approval to delete covers only what it names; a changed inventory does not widen it;
4. sending material outside GitHub;
5. freezing a preregistration, protocol or experimental plan, including designating a round's `F`
   or `E` (§A.39), or amending one once frozen;
6. adopting, withdrawing, weakening, strengthening, replacing or reinstating a premise of the
   framework: a posit, axiom, mechanism or selection principle (§A.29, §A.45 rule 5).

Other work follows this file: work packages under §A.51, GitHub writes under §A.49.

Adopted 2026-11-23 by owner decision (`amaybaum`, coordinating session); item 2 amended, items 5
and 6 added and the closing line reworded 2026-11-24 by owner decision (`amaybaum`, #1169 comment
7124456482); item 3's exception for fully merged branch references added 2026-11-26 by owner
decision (`amaybaum`, #1169 comment 7202467295), drafted under #1169 comment 7202329986, item 3.

***

## §A.51 Work packages

A work package is one recorded owner authorization (§A.45 rule 3) for a bounded unit of work.
Within its boundaries it covers routine planning, implementation, corrections, reviews and evidence
recording, without a separate authorization for each comment, Issue update, pull request, push or
ordinary CI run. Its record is the owner's recorded comment that the item's Authorization entry
links. A package record, a change to one or a resumption of one that automation writes quotes the
owner's actual instruction with its author and time (§A.42 item 7); an agent infers from it no
permission broader than the instruction grants. Its limits and this file's bind every agent a writer
delegates work to, and an agent's assessment that the owner relays is not the owner's instruction.

1. **What it names.** The record fixes, and only a new owner record changes:
   - *scope:* the Issues and pull requests it works in, the paths it may change, the branches it may
     push to (item 3), the GitHub write operations and targets it may use, with the write that
     validated each (item 2), and the workflows it may run (item 4);
   - *writers:* the designated writer of each branch, file and artifact, with no conflicting writer
     (§A.45 rule 3);
   - *review:* which results need an independent non-author review, and before which step, beyond
     the reviews this file or a frozen plan requires;
   - *resource limits:* agents, CI runs and their cost, within §A.40;
   - *stop conditions*, beyond those of item 5;
   - its *Goal link* (§A.47).

   Work outside these boundaries is outside the package. A case the package does not clearly cover
   is put to the owner before it is done.
2. **Standing write grants.** An operation is validated when one write of it, made through the same
   tool and path under the owner's grant for that one write, passed §A.49's read-back: an exact
   match, or a difference that rule 2's allowlist permits, recorded as that rule requires. A
   package may grant its writers standing use of validated operations on its targets, without a
   grant for each write. An operation that is not validated needs a grant for each write. A
   standing grant to edit comments extends only to comments that the package's designated writers
   wrote under it; editing a comment written under another work package, or by the owner in person,
   needs a separate authorization. Every write remains subject to §A.49.
3. **Pushes.** A package's writers push only to the branches it designates. None of them is `main`,
   a protected branch, a branch held at a candidate `F` or `E` (§A.43 item 3), or a trigger branch
   whose push starts a launch the package does not name. Before each push the writer confirms that
   no stop is in force (item 5); that the push creates a ref, fast-forwards one or, as this item
   permits, deletes one with a lease on the head commit checked; that the commits meet §A.43 items 1
   and 5, the applicable checks of §A.40 have been run on them and any that fail are stated as §A.43
   item 2 requires; and that the push starts no launch the package does not name (§A.43 item 4).
   After the push the remote ref is read back and must equal the commit pushed, or, after a
   deletion, be absent. No force-push or history rewrite is made under a package, and no ref
   deletion except the deletion, under §A.50 item 3's exception, of a branch the package designates
   and names for deletion in its scope. An agent's push under another authorization meets the same
   conditions, with that authorization in place of the package.
4. **CI.** The workflows that run automatically on the package's pushes and pull requests run under
   it, within its resource limits. The package may name further workflows that its writers may
   dispatch or launch, each with its branch, its inputs or the rule that fixes them, and its limit;
   a launch condition that the workflow itself states stands. It does not cover the exact-head
   `check-run` dispatches at a candidate `F` or `E` (§A.39) or any run §A.50 reserves.
5. **Stop.** An unknown outcome of a push or launch, a step outside the package's scope, a failed
   preflight or push read-back (item 3), a §A.49 rule 1 refusal, a failed check the package names as
   a stop, or evidence that conflicts with the package's records stops the package's automated
   operations at once, as does a write that §A.49 rule 3 resolves as a stop, with the reach that
   rule gives it. A refused operation is handled by the rule that governs the refusal, not retried
   in another form, even a valid one the refusal suggests. The evidence is kept under §A.26 and the
   owner is told. Only a recorded owner decision resumes a stopped package or a suspended operation.
6. **What it does not do.** A package grants none of the actions of §A.50, waives no review, check
   or gate that this file, a frozen plan or a round requires, confers no scientific status (§A.45
   rule 1), changes no frozen record or its protocol (§A.39, §A.42 item 6) and authorizes no
   integration or publication (§A.45 rule 7). Planning-status maintenance (§A.45 rule 3) does not
   widen it.

Adopted 2026-11-24 by owner decision (`amaybaum`, #1169 comment 7124456482); items 2 and 5
amended 2026-11-25 by owner decision (`amaybaum`, #1169 comment 7171625550), to let a
difference that §A.49 rule 2's allowlist permits pass a validation write, and to confine a §A.49
mismatch to the failed operation where §A.49 rule 3 does; item 3 amended 2026-11-26 by owner
decision (`amaybaum`, #1169 comment 7202467295), to admit a leased deletion of a branch reference
under §A.50 item 3's exception; item 5 amended 2026-11-27 with §A.49 rule 3, to match it.

***

## §A.52 Writer handover

A designated writer (§A.45 rule 3, §A.51) may be replaced by another agent session, of the same or
another provider, without repeating approvals already recorded, restarting completed reviews or
resetting the work.

1. **Checkpoint.** The outgoing writer pushes its work to the designated branch (§A.43 item 2) and
   records a handover checkpoint as a comment on the guiding pull request, or on the accountable
   Issue for work that has none. The checkpoint states:
   - the exact branch and commit;
   - the completed and outstanding obligations;
   - the open scientific questions;
   - the review status and unresolved findings;
   - the authorized scope and restrictions;
   - any artifact withheld from the branch under §A.43 item 5, and where it is held;
   - the next concrete action.

   The checkpoint is kept current under §A.43 item 2; where the outgoing writer cannot write one at
   handover, its latest checkpoint and the pushed branch head are the state the replacement verifies.
2. **Designation.** The owner's decision designating the replacement writer is recorded on the same
   thread, or in a record linked from it (§A.51: quoted with its author and time when automation
   writes it). The outgoing writer then stops writing to that branch, file or artifact; until then
   it remains the writer (§A.45 rule 3). At a handover between sessions, the owner's decision also
   establishes the writer of each branch, file and artifact it covers and, from the records, which
   stops of every automated text write and which suspended operations stand (§A.49 rule 3, §A.51
   item 5); an unresolved incident stands across the change of session.
3. **Resumption.** The replacement writer:
   - reconstructs the context from this file, the owner records, the accountable Issue, the plan, the
     branch and its reviews;
   - confirms that the branch head equals the recorded commit;
   - continues under the existing scope, authorization and acceptance criteria.

   A mismatch is a stop under §A.51 item 5.
4. **Review.** A reviewer uninvolved in the work of either writer is preferred.
5. **Interrupted session.** When a writer's session stops without a handover, one owner instruction
   may start the recovery. It identifies the interrupted session and designates the replacement for
   the workstreams it names, directly or as those whose recorded writer is that session (item 2); a
   workstream the replacement cannot resolve from the records is put to the owner (§A.51 item 1). It
   may grant one validation write for each operation that the recorded authorizations already permit
   and whose tool and path are not validated for the replacement (§A.51 item 2), each within a
   package's targets or, for the record below, on the thread that record goes to. Such a grant
   permits only that write: it adds no operation, widens no scope and waives no approval, and a
   mismatch is handled under §A.49 rule 3. Neither the designation nor such a grant lifts a stop of
   every automated text write or resumes a suspended operation (§A.49 rule 3, §A.51 item 5); a write
   through a suspended operation, its validation write included, is made only as its resumption
   under those rules provides. A push is not validated under §A.51 item 2; each push meets §A.51
   item 3. Before any write, the replacement establishes which stops of every automated text write
   and which suspended operations stand (§A.49 rule 3, §A.51 item 5), from the owner's decisions
   (item 2) and from the threads it will write to and the records they link. A restriction that a
   record shows and no recorded owner decision has lifted or resumed stays in force; a record it
   cannot read, the interrupted session's halt record included, is treated as item 6 provides.
   While a stop stands it writes
   nothing; it makes no write through a suspended operation; and it tells the owner by the
   instruction's own channel. Its first write is the record of the designation and the takeover on
   the guiding pull request or accountable Issue of a workstream it takes over (item 1), quoting the
   instruction (§A.42 item 7) and listing each workstream the designation covers; its writes are a
   run of its own plan (§A.49 rule 3), and the replacement makes no other write until that record
   has passed §A.49's read-back. Where the comment operation is not validated, that record is its
   validation write. The replacement then:
   - reconstructs the state as item 3 requires, reading each thread beyond its latest checkpoint; in
     place of item 3's equality check, a branch head that descends from the recorded commit is
     accepted once each later commit is accounted for as the interrupted session's unreviewed work,
     and any other difference is a stop under §A.51 item 5;
   - reconciles every write, push, merge or launch the interrupted session may have begun against
     GitHub before repeating it; an outcome it cannot determine is a stop (§A.51 item 5);
   - treats work that is not on GitHub as unavailable, not recovered, and reconstructs it where
     needed from the latest checkpoint and the preserved records;
   - posts a recovery checkpoint (item 1) on each workstream thread, linking the record of the
     designation (item 2), and tells the owner, by the instruction's own channel, of the
     discrepancies, unavailable work and decisions that need the owner;
   - continues under the recorded authorizations, which a change of session does not renew or
     withdraw (§A.45 rule 3, §A.51); a recommendation, review or writer proposal is not one.

   The replacement writer reviews none of the work it or the interrupted session wrote. If the
   interrupted session resumes, it is no longer the writer of the designated workstreams (§A.45
   rule 3) and writes nothing to them.
6. **Entry point and missing records.** Recovery needs only the repository's identity and the
   owner's instruction. It starts from this file on `main`, which names, in §A.45 "Where things
   live", the Project and the planning record in open Issues. No one of these is indispensable:
   where one is missing or cannot be read, the replacement discovers the workstreams from the
   others, from open pull requests and their branches, and from the records on `main`. A record that
   something references, or that the host reports as deleted or inaccessible, is unavailable rather
   than nonexistent; where recovery depends on it, it is put to the owner. An authorization, review
   verdict or owner decision lifting a stop that cannot be read is not held unless a record on
   `main` quotes it (§A.42 item 7). No change of session, writer or environment lifts a stop or
   resumes a suspended operation, and no change of tool lifts a stop (§A.49 rule 3). A record of a
   stop or suspension that cannot be read, or the loss of a record that would show whether one
   stands, keeps in force the restriction it could show until the owner decides: no write for a
   possible stop, no write through the operation for a possible suspension, and no write where the
   kind cannot be established.

A handover authorizes nothing new and changes no scientific status. No handover file is added to the
repository.

Adopted 2026-11-26 by owner decision (`amaybaum`, #1169 comment 7190776267); items 5 and 6 added
the same day by owner decision (`amaybaum`, #1169 comments 7191506837 and
7191552531); items 2, 5 and 6 amended the same day by owner decision (`amaybaum`, #1169 comment
7202075726).

***

## §A.53 Workstreams and session providers

Work falls in three permanent workstreams: **framework integrity**, which maintains and improves the
existing framework; **scientific research**, which produces new mathematical and physical results;
and **verification and operations**, which maintains verification tools, infrastructure and
governance. The designated writer assigns work to a workstream dynamically, as the active packages
provide; no label records the assignment and no allocation of resources between workstreams is
fixed. Priorities and status stay in the planning record and the Project, and §A.45's rules and
every gate of this file apply unchanged. In §A.43, §A.45 and §A.52 a workstream is a unit of work
with its own branch and thread, not one of these three. The active work packages (§A.51) are WP-1,
WP-2 and WP-3, one for each workstream in that order, whose records are #1169 comments 7199703288,
7199704501 and 7199705637 (owner decision, `amaybaum`, 2026-11-26T17:49Z).

This file governs the repository: what work is authorized, how it is reviewed and verified, and what
lands. The management of agents inside a session, their number, concurrency, scheduling and
resources, and the recovery of a session's internal state are the session provider's, within the
provider's limits, any budget the owner sets and §A.40; the active packages' shared agent cap no
longer applies. No coordination Issue is kept. Where an active package's record names #1169 as the
place its writer is recorded, the writer is the one the owner's latest designation names (§A.52 item
2); where it names #1169 as a target for records of owner decisions and checkpoints, that target is
the Issue or pull request concerned among the package's targets; the package is otherwise unchanged.
#1169 is the accountable Issue of OI-QM-EXT-1. The records, owner decisions and authorizations it
holds stay in force as they apply, and a writer designation, stop or suspension recorded there
stands until a recorded owner decision lifts, resumes or replaces it (§A.49 rule 3, §A.51 item 5,
§A.52 item 2).

Adopted 2026-11-26 by owner decision (`amaybaum`, #1169 comment 7202075726), including the changes
to the active packages' writer reference and record targets stated above and the removal of their
shared agent cap, first decided at #1169 comment 7201128226.
