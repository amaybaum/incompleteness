# OI-GAUGE-UNIFICATION (#1694): paper-level investigation plan (revision 2)

## 0. Standing

- **Status.** Draft plan, revision 2, answering the independent review `GAUGE-REVIEW.md` (REJECT;
  B1–B4, N1–N13) and the coordinator's instruction of the same revision on the top-level outcome
  classes; disposition in §7. WIP / UNVERIFIED, model-written, paper-only. It contains no result. It
  is not a frozen preregistration under §A.39 or §A.50 item 5 and freezes nothing.
- **Authorization in force.** Owner decision on #1694, comment 7307356625 (`amaybaum`,
  2026-12-01T09:53:28Z), covering the audit and this plan, one independent review, then the owner's
  approval: "Execution beyond the authorized scope requires my separate approval." Nothing here is
  authorized for execution. Executing any step S1–S5 needs a separate recorded owner authorization
  naming it (§A.45 rule 3).
- **Inputs.** The companion audit `GAUGE-AUDIT.md` (revision 2; entries E·, findings F·, gaps G·),
  pinned at `main` `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`. Line conventions and the level
  notation G1ₛ–G4ₛ (Structure §2.2's scheme) are the audit's.
- **Goal link (§A.47).** Serves #1694 (High, provisional), and through it the common foundations of
  #914 (OI ↔ QM) and #873 (gravity), as the Issue's block states. The plan tests Methodology §19's
  proposal that gauge freedom and observational incompleteness are one principle (audit E5.1), at
  the QM, gravitational and SM levels, and classifies the result as physical unification,
  mathematical correspondence or no substantive unification (§1.2); it does not fix the expected
  class. The same owner decision states: "OI–QM reconstruction remains the highest scientific
  priority" (#1694 comment 7307356625, `amaybaum`, 2026-12-01T09:53:28Z). This plan does not
  displace work on #914 and its steps are sized to run beside it.

## 1. Conventions fixed in advance

### 1.1 Four kinds of transformation

Every transformation examined is classified into exactly one kind, relative to a stated datum `D`
(S1) and interface `I`. The classification is made from the transformation's action, before any
inclusion question is asked.

| Kind | Definition |
| --- | --- |
| **R (redundancy)** | acts on substratum realizations (`S`, `φ`, prior, site identification) and maps a realization to one with the same `D` at the same `I`, `I` held fixed |
| **Y (physical symmetry)** | maps a state or preparation to a different one and commutes with the dynamics or channel; `D` changes as a function of the preparation, its law does not |
| **L (passive relabelling)** | preserves `D` only if `I` (partition, readout labels, site coordinates) is transported with it |
| **C (representation covariance)** | acts only on a representation of `D` (complex matrix, Hamiltonian, dilation, completion, observer-level lift), leaves `D` unchanged, and has no action on the substratum realization |

Tie-break: a transformation acting on substratum realizations is R, Y or L, never C; a
transformation acting only on representations is C or Y, never R. "Gauge", in a verdict, means R
or C, and the verdict states which. Y and L results are reported as such and not called gauge.

**Local-gauge criterion (Dirac/Bergmann).** A class of R (or C) transformations is *local gauge*
when its elements may be chosen as independent arbitrary functions of site and of time step, so
that for a fixed datum the coordinate evolution is underdetermined after any time `t₀` by such a
choice (the hole-argument form). A class that is R but only time-independent, or only constant
across sites, is *global* R. Diffeomorphism-type redundancy, in a verdict, requires local gauge in
this sense with elements that move sites (not only internal values).

### 1.2 Outcome classes

**Per question.** Each question ends in exactly one of: **positive** (the stated map or inclusion is
proved on the stated class), **negative** (a counterexample or proof of non-existence on the stated
class), **partial** (proved on a named subclass, complement open or negative), **inconclusive**
(neither, with the blocking step named). A negative is stated only for the construction or class
tested; it never extends to every observer-level extension.

**Top level (objective 5 and every place the plan classifies unification).** Exactly one of the
following three classes is assigned, by the criteria below, which are fixed now and are each
reachable from the possible S1–S4 outcomes. Where the criteria of more than one class are met, (a)
takes precedence over (b), and (b) over (c).

- **(a) Physical unification.** One principle `P`, named in the S1 note before S2–S4 run, from which the gauge
  freedoms of at least two of the QM, gravitational and SM levels follow by descent maps that pass
  Q5a (well defined on a stated datum, compatible with composition, kernel and image identified),
  with every condition carried. `P` must meet §A.29's warrant as judged in §3: an independent
  physical motivation; the existing results it preserves stated in advance as controls; at least one
  consequence beyond the freedoms it is used to explain, stated before it is checked and checked
  only on material not used to formulate `P`; no adjustable form. Methodology §19's principle qualifies only if it meets these criteria. Shared mathematical
  language alone (common use of fibres, orbits, groupoids or quotients) does not qualify for (a).
- **(b) Mathematical correspondence.** The freedoms of at least two levels share a stated
  mathematical structure that is proved, not only named: they are the fibre or orbit structures of
  maps into one S1 datum `D_I` (or into two data related by a proved comparison map), the
  factorization through `D_I` or the comparison map is proved, and at least one property is
  transferred by it from one level to another (an inclusion, a homomorphism between the freedoms,
  or a control result of §1.4 holding at both levels for the same reason). No common physical
  origin is established. "Each freedom is the fibre of some map from descriptions to data" does not
  meet this criterion.
- **(c) No substantive unification.** Neither (a) nor (b) is met.

Neither (b) nor (c) is evidence for or against a common physical origin beyond the constructions
tested. A proved obstruction (for example no descent map from S1's datum to G1ₛ on a class X) is
recorded as a negative result at question level, where it keeps its value whatever the top-level
class.

### 1.3 Evidence and verdicts

- Evidence labels are the audit's (K, A, D, R, P, O). Results produced under this plan are paper
  derivations (D) or exact algebra (A), labelled so; none is described as kernel-checked.
- Each verdict sentence is generated from the decision rule of its step and the recorded findings.
  A verdict that depends on a control is printed only if the control behaves as stated; otherwise
  the question is reported inconclusive with the failed control named.
- Every equivalence a step states is traced one direction at a time (§A.34).

### 1.4 Controls (existing results only; no new computation)

| Id | Control | Expected behaviour of any proposed relation or map |
| --- | --- | --- |
| K1 | Theorem 24(i), uniform relabelling (audit E1.3; kernel `familyAt_hiddenConjugate`) | classified R at the coherent-channel datum |
| K2 | fibre-dependent relabelling `σ_v` (E1.3) | R at the population datum `T_ij(t)`, not R at the coherent datum; a relation treating the two data alike fails |
| K3 | `ST3_pairC` (E1.7) | equal channels at every time with no hidden-unitary conjugacy; a structure claiming "equal channel family ⇒ conjugate" fails |
| K4 | transpose branch (E2.5, E2.6) | not implemented by any unitary; a map landing in the unitary part must say where the transpose branch goes |
| K5 | emergent global phase (E2.9) | the identity on `(S, φ)`; a map claimed onto G1ₛ must account for it |
| K6 | Corollary 9.8 scope (E1.13) | off-reference freedom stops being R when the hidden sector is preparable; a relation must change accordingly |
| K7 | A6-cov identity (E4.4) | holds on every link-coupled rule; not counted as a constraint satisfied |
| K8 | relabel check (S3) for every R verdict at the relational datum `D_I^rel` and every R verdict under H-ATT | the same transformation's kind for the coordinate-labelled datum `D_I` without H-ATT is recorded; if it is L there and the datum giving R is the L-quotient, the result is reported as a non-gem (coherence relabelling, §A.31), not as diffeomorphism redundancy; a positive at `D_I^rel` or under H-ATT requires content beyond the L-quotient |

## 2. Steps

S1 defines the data the others use. S2–S4 are independent given S1. S5 assembles. Each step
states its questions, the results it may use and at what scope, any hypothesis it may name, the
decision rule, the deliverable and what counts as failure.

### S1. The observational-equivalence structure (objective 1)

**Questions.**
- **Q1a.** Fix an interface `I = (V/H partition, hidden prior class, preparations, readouts,
  access: one-time / multi-time / instruments, time horizon n ∈ ℕ ∪ {∞})`. Define the datum
  `D_I(S, φ)` so that the data of audit E1.2, E1.3, E1.8, E1.9, E1.10, E1.12 and E2.5 are its
  special cases. Is `D_I`-equality an equivalence relation on realizations, and which of those data
  are strictly finer than which?
- **Q1b.** Do Theorem 24(i), (iii) and the GR site injections (E1.10), with composition stated per
  horizon `n` (the injections are equivalences on `[0, nΔt]` only), generate (α) a group acting on
  one carrier, (β) a groupoid (invertible morphisms between carriers), or (γ) a category with
  non-invertible morphisms whose generated equivalence relation is `D_I`-equality on its image? Is
  (i) after (iii) defined when the enlarged hidden prior is not uniform?
- **Q1c.** Can family (ii) be stated as a map of data, or is it outside the structure?
- **Q1d.** For nested interfaces `I ⊂ I'` (GR Appendix A), does `D_{I'}`-equivalence imply
  `D_I`-equivalence, and does the converse hold? What, if anything, relates equivalence at two
  non-nested partitions (E3.6)?
- **Q1e.** Define the **relational datum** `D_I^rel`: the coordinate-labelled datum on equivalence
  classes of pairs (realization, interface) under site relabellings that transport the interface
  (the L transformations of §1.1). This needs no attachment hypothesis. State which existing data
  are relational in this sense and which depend on site labels.

**May use.** Audit E1.1–E1.15 at their scope; E2.5 for the operational datum; GR Appendix A (E1.11).
Not used as premises: E1.5 beyond its hypothesis status; Structure's G4ₛ beyond Proposition 9.5's
proof sketch (re-derived if used); Methodology §19 (E5.1), which is under test.

**Hypotheses it may name.** None for Q1a–Q1c and Q1e, which are definitional. Q1d may need a rule
comparing observers with different partitions; if so it is named H-OBS, with motivation
(operational: two observers compare records through a common sub-interface) and controls fixed
now: Main's partition-relativity lemma (`Main:86`) and GR Theorem A.2 (`GR:743`) must be preserved.
H-OBS is local, not a framework premise, and every conclusion using it carries it.

**Decision rule.** Q1b's answer is the most specific of (α), (β), (γ) all of whose defining
properties (closure, identity, inverses where required, associativity, well-definedness on `D_I`
per horizon) are proved; each property is proved or refuted separately. A property neither proved
nor refuted makes Q1b partial. Controls K1–K3 and K6 must hold.

**Deliverable.** A definitions-and-propositions note: the coordinate-labelled and relational data,
the relation, its type, the place of each existing datum, and a table of which Theorem 24 family is
R, L or outside, per datum and horizon. If a principle `P` is to be offered for class (a), the S1
note names it, with its motivation, controls and beyond-the-freedoms consequence (§3), before
S2–S4 run; a principle not named there cannot support class (a).

**Failure.** No single `D_I` covers the coherent and operational data; then S1 reports the minimal
set of data it needs, and S2–S4 run per datum.

### S2. QM phase and representation freedoms (objective 2)

**Questions.**
- **Q2a.** Let `Rep_I` be the map from QM models (Hamiltonian, complex matrix `Θ`, coherent
  completion) to `D_I`. Are G1ₛ (with shift and antiunitary branch, E2.4), the phase-locking
  rephasing (E2.2) and the coherent-completion fibre (E2.5) each exactly a fibre symmetry of
  `Rep_I` on its stated class (kind C)?
- **Q2b.** Is there a map `F` from S1 morphisms to those fibre symmetries, well defined and
  compatible with composition? Possible outcomes: `F` exists and is non-trivial on a stated class
  (positive or partial); every S1 morphism acts trivially on `Rep_I^{-1}(D)` as a set (negative for
  "induced" on that class); neither shown (inconclusive).
- **Q2c.** Separate fixed-interface invariance from operational equivalence: with the preparation
  class enlarged as in K6, which QM freedoms remain R or C?

**May use.** Audit E2.1–E2.10 at their scope; H-BG only as the conditional premise of E2.4, carried
into every conclusion using it; Structure 9.7a/b (K, E2.8) with OI's mixed-reference limitation.

**Hypotheses it may name.** None beyond those named in the cited theorems (H-BG, completion
existence). The plan does not supply phases, instruments or completions (#914's sourcing question).

**Decision rule.** "Induced" is printed only if `F` is exhibited, proved well defined on S1's
datum and compatible with composition, and its image identified; K4 and K5 must be accounted for.
"Not induced on class X" is printed only with a proof or counterexample on X. Otherwise
inconclusive.

**Deliverable.** A note classifying each QM freedom (R, Y, L, C) against S1's datum and stating `F`
or its obstruction.

**Failure.** E2.4–E2.5's fibre characterizations do not apply to S1's datum (for example the
coherent family at uniform prior is not complete operational data); then Q2a is answered per datum
and Q2b is restricted to the data where they apply.

### S3. Diffeomorphism redundancy (objective 3)

**Questions.** Q3a and Q3b are answered twice, for the coordinate-labelled datum `D_I` and for the
relational datum `D_I^rel` of Q1e, without H-ATT. Q3c is answered only if H-ATT is named.

- **Q3a.** Classify the discrete relabellings in the corpus (`G_rel` of E1.14; graph isomorphisms
  of E1.6; site injections of E1.10; lattice translations and rotations of E3.5; permutations of
  hidden sites fixing `V`, time-independent and time-dependent) as R, Y, L or C for each datum, and
  apply the local-gauge criterion of §1.1 to each R class.
- **Q3b.** On the state-dependent graph class (E3.3; non-linear updates admissible), is there a
  class acting jointly on state and graph that is R for a stated datum, meets the local-gauge
  criterion, and moves sites (not only internal values)? Is the admissibility of time-dependent
  descriptions (posit (xvi), `Main:740`, composition of one map) a precondition, and is it met? If a
  local-gauge positive needs time-dependent descriptions that posit (xvi) excludes, weakening (xvi)
  is put to the owner (§A.50 items 2 and 6) and is not assumed; Q3b is then reported inconclusive
  with that blocking step.
- **Q3c (only with H-ATT).** With the interface attached to graph-intrinsic data, do the answers to
  Q3a/Q3b change, and does K8 pass?
- **Q3d.** What would a continuum statement need? State the conditions under which a discrete
  local-gauge R class would converge to diffeomorphism redundancy, given that the curvature step
  (E3.4) and the smooth-manifold input (E3.1) are open. No continuum claim is made unless those
  conditions are established in the step.

**Plain statement of reach without H-ATT.** For the coordinate-labelled datum, a transformation that
moves the observer's sites preserves the datum only with the interface transported, so it is L by
§1.1; such transformations cannot be R there. For the relational datum they are R by the
construction of `D_I^rel`, which by itself is a relabelling of L as R (K8). Without H-ATT, the
positives Q3a/Q3b can reach are therefore confined to (1) relabellings supported on hidden sites,
which leave `V` and the coordinate datum unchanged, and (2) any class shown to meet the local-gauge
criterion at the relational datum with content beyond the L-quotient. Objective 3 has no route to a
positive for diffeomorphism-type redundancy acting on the observer's own region without H-ATT or
another relational interface hypothesis. The plan does not construct one.

**May use.** Audit E1.6, E1.10, E1.14, E3.1–E3.9 at their scope; SM §3.1's constraints (i)–(iii)
(`SM:108`) as the definition of the class in Q3b.

**Hypothesis it may name: H-ATT.** The observer's interface is defined by graph-intrinsic data (for
example the causal cone of a region identified by its own record structure, not by site labels).
- *Motivation, independent of Q3:* an embedded observer has no access to site labels, only to the
  records its region carries and the dependency structure they reveal (Main §1.4, posit (viii)).
- *Controls preserved, fixed now:* Main's causal-cone theorem; the boundary-only dependence lemma
  (`GR:112`, E1.10); Main §3.5's rest-frame lemma (`Main:680`).
- *Tests it can fail, fixed now:* (i) covariance: two relabelling-isomorphic (state, graph) pairs
  must receive data-equal H-ATT interfaces; a counterexample refutes H-ATT as stated. (ii) the
  marker: if identifying the observer's region requires a marker that itself breaks relabelling
  symmetry, the R class under H-ATT is at most the stabilizer of the marker; if that stabilizer
  reduces to relabellings supported off the observer's region, H-ATT adds nothing beyond the H-free
  result and is reported as such. (iii) K8.
- *Consequence beyond Q3, stated before checking:* H-ATT implies that two observers whose regions
  carry isomorphic record structures have equal data whatever their site labels (an equivalence
  across partitions bearing on Q1d and E3.6); S3 states this and checks it against Q1d. Failure
  condition, fixed now: the consequence fails if S1's Q1d exhibits two observers whose regions carry
  isomorphic record structures (an isomorphism of their record sequences and of the dependency
  structure those records reveal) and whose coordinate-labelled data `D_I` differ; H-ATT is then
  reported refuted as stated.
- *Status:* posited for this investigation, local, not a framework premise. Every R verdict that
  rests on it carries it. It is not introduced to make Q3 positive: it is named only if its
  motivation and tests above are accepted in the plan review, and Q3a/Q3b are reported without it
  first.

**Decision rule.** For Q3a each relabelling's kind is decided by its action on the datum with `I`
fixed: unchanged datum → R; unchanged only with `I` transported → L; and so on; each R class is
then labelled local gauge or global R by §1.1's criterion. Q3b positive requires an exhibited class
with all three properties on a stated state class; negative requires a proof that on that class
every datum-preserving map that moves sites is L or Y, or fails the local-gauge criterion. A verdict
uses "diffeomorphism-type" only if local gauge holds and sites move; "diffeomorphism" only with
Q3d's conditions established. An R verdict at `D_I^rel` or under H-ATT is printed only if K8
passes.

**Deliverable.** A classification table for both data, the local-gauge labels, Q3b's class or its
obstruction, and, if H-ATT is named, Q3c's comparison.

**Failure.** S1's data are not defined for state-dependent graphs; then Q3b is reported inconclusive
with that blocking step.

### S4. Standard Model gauge structure (objective 4)

**Questions.**
- **Q4a.** Is an A6-cov transformation supported on hidden sites, applied by conjugation with the
  link data transported (E4.4), an element of Theorem 24(i)'s family? Does its image stay inside
  the dynamics class the relevant results assume (Structure Proposition 9.5's "OI-class")?
- **Q4b.** For transformations supported on visible sites: are they R, L or Y for S1's datum? (This
  classifies them against the datum only; their physical admissibility as OI gauge transformations
  for #1049's affine-offset question stays with #1049.)
- **Q4c.** Does any S1 morphism map to the stabilizer of Theorem 5 or to its local version, or do the
  `U(6)`, the condensate and the charged action enter only at the observer level (kind C, or
  inputs)? The Theorem 5 premise ledger (E4.3) and the A1-11 forward local gauge algebra record
  (E4.9) are used as reviewed records (R) and not redone.

**May use.** Audit E4.1–E4.11; H-link, H-cust, the charged action and `O`-equivariance as named
conditional inputs carried into every conclusion. The complex structure on the carrier enters as
#1217's premise.

**Hypotheses it may name.** None. The plan does not presuppose the SM group and does not read any SM
theorem as a substratum-level gauge statement.

**Decision rule.** Q4a positive requires a proof on the stated class; negative a counterexample (a
link transport that is not a conjugation of `φ` by a hidden-only bijection, or a conjugate outside
the class). Q4c positive requires a well-defined, composition-compatible map with identified image;
otherwise the step reports which inputs are observer-level only.

**Deliverable.** A note stating Q4a's result, the Q4b classification and the Q4c input ledger.

**Failure.** The A6-cov interface (additive link couplings, finite alphabet) does not match S1's
datum; then Q4a is reported per datum.

### S5. Bridge conditions, descent maps and the unification class (objective 5)

**Questions.**
- **Q5a.** For each candidate descent map from S2–S4 and the existing ones (symmetry descent E2.10;
  Proposition 9.5; nested trace-outs E1.11): is it well defined on S1's datum, compatible with
  composition, and what are its kernel and image? Which controls K1–K8 does it pass?
- **Q5b.** Test Methodology §19's proposed identification (E5.1), level by level: at each level, is
  every freedom found in S2–S4 an instance of "surplus constituted by indistinguishability at a
  stated interface" (soundness direction), and is the converse shown on any class (completeness
  direction, otherwise open, cf. #914 row 19)? Record §19 as holding, partially holding or failing
  at each level, with the datum.
- **Q5c.** Which bridge conditions (named hypotheses, missing structures) does each map need, and is
  each independently motivated (§A.29) or introduced only to make the map exist?
- **Q5d.** Assign the top-level class (a), (b) or (c) of §1.2.

**Decision rule.** Q5d is read off the Q5a table and Q5b–Q5c by §1.2's criteria: (a) only if a
principle meeting §3's warrant yields descent maps positive under Q5a at two or more levels, and
its beyond-the-freedoms consequence is stated and checked; (b) only if the proved shared structure
and transferred property of §1.2(b) are exhibited; otherwise (c). A failed map is reported for that
construction only. A finding that §19's principle holds at each level in the soundness direction
alone is not by itself (a) or (b).

**Deliverable.** A synthesis note with the Q5a table, the per-level §19 verdicts, the bridge-
condition list with each condition's status (justified, posited, open), and the class.

## 3. New assumptions (§A.29)

The plan proposes no framework premise and no posit-ledger change. It may propose new physical
assumptions where they are independently justified under §A.29; it does not introduce one in order
to reach class (a) or a positive in any step. Named hypotheses in this plan: H-OBS (S1), H-ATT
(S3), and any principle `P` offered for class (a), named in the S1 note and assessed in S5. For each:

- it is stated before it is used, with an independent physical motivation, and is a named
  hypothesis with status "posited for this investigation";
- the existing results it must preserve are listed in advance as controls (H-OBS and H-ATT: §2);
- at least one consequence beyond the question it serves is stated before it is checked, or the
  hypothesis is reported as ad hoc and conclusions depending on it are reported conditional and
  weak; for `P`, failing this excludes class (a);
- a variant adjustable to fit any outcome is rejected;
- every conclusion that uses it carries it;
- any proposal to adopt it is put to the owner separately (§A.50 item 6) and judged by the Layer-0
  test where it alters the substratum.

An independently motivated hypothesis is not excluded because it lacks a derivation.

## 4. Coordination

| Issue | Boundary |
| --- | --- |
| #914 | S2 uses #914's kernel results (E2.4–E2.7) at their scope and does not source phases, instruments, coherent completions or F2's extension. Completeness of Theorem 24's generators is #914 row 19's ("Lemma 24.1: gauge exhaustiveness"; closed PR #1003 on gauge-action non-uniqueness is linked there); S5's completeness question only records its status. Findings bearing on O-PHASE or LIFT are reported to #914. #914's O-ACC/O-REC successor plan has priority for shared review capacity. |
| #873 | S3 does not attempt field equations, source coupling, the curvature step or the Mannheim comparison. |
| #1049 | S4 does not assess amplitude-scale gauge, affine versus linear selection or A5; it uses the Theorem 5 premise ledger as landed. #1049's body leaves the admissibility of site- and time-dependent coordinate changes as OI gauge transformations to be established separately: S3 Q3b and S4 Q4b classify such transformations against S1's datum only, and report findings bearing on admissibility to #1049 rather than deciding it. |
| #1169 | No posit-ledger change; no use of unadopted premises (A1) as established; E4.9 (#1336) used as R. |
| #1217, #1211, #983 | Complex-structure sourcing, SM–QM prerequisites and branch selection are theirs; S4 records where they enter. |

Audit findings F1–F7 are reported to the owner for routing to an accountable Issue; F5 waits on
S1's outcome, and F6 bears directly on S5's Q5b. This plan makes no correction.

## 5. Non-goals

- No manuscript, book, census or kernel change; no new verification machinery; no computation,
  enumeration or Lean build.
- No completeness proof for Theorem 24's generators (#914 row 19).
- No derivation of quantum mechanics, of the Standard Model group, of Einstein's equations or of a
  continuum limit.
- No claim that sharing a substratum, or sharing mathematical language, establishes common gauge
  descent; no claim that a failed construction establishes impossibility in general.
- No status change for any existing result, and no new framework premise.

## 6. Procedure and resources

- **Writer.** One designated writer (per the owner's designation for #1694). One independent
  non-author review of this plan before owner approval, as authorized.
- **If execution is authorized.** S1, then S2–S4 (any order), then S5; one result note per step; one
  independent review of the S1 note before S2–S4 rely on it, and one review of the S5 synthesis.
  If H-ATT or a principle `P` is named, its statement and tests are part of the reviewed S3 or S5
  note before any verdict using it is printed. Paper-only; no CI beyond what pushes trigger.
- **Stop conditions.** A provenance anomaly (§A.26); evidence that a cited result does not hold as
  stated (reported, step paused); any need for a premise change or computation (put to the owner).

### Invariant → checkpoint

| Property asserted of execution | Checkpoint |
| --- | --- |
| no step uses an unstated hypothesis; every named hypothesis is carried | each note's hypothesis list, checked by the S1 and S5 reviews |
| each verdict follows its decision rule; the class follows §1.2's criteria | review compares verdict text with the rule and findings |
| controls K1–K8 accounted for where cited | the Q5a table |
| no overlap with #914, #873, #1049 work | review checks each note against §4 |

## 7. Review disposition

| Finding | Change in this revision |
| --- | --- |
| B1 | §0 goal link and S5 Q5b reframe objective 5 as a level-by-level test of Methodology §19's proposal (audit E5.1), with §22 (E1.15) as its soundness half; S1 does not use §19 as a premise; F6 routed and tied to Q5b (§4) |
| B2 | K1 cites the kernel witness `familyAt_hiddenConjugate`; S2 cites 9.7a/b as K; the audit restricts the no-witness statement to Theorem 24(iii) |
| B3 | §1.2 replaces the old Q5c with three top-level classes (a) physical unification, (b) mathematical correspondence, (c) no substantive unification, per the coordinator's instruction; (b) needs a proved factorization or comparison map and a transferred property, so "each is a fibre of some map" no longer qualifies and (c) is reachable; shared mathematical language excluded from (a); Q2b's evaluative gloss removed |
| B4 | Q1e defines the relational datum without H-ATT; Q3a/Q3b answered for both data without H-ATT; local-gauge (Dirac/Bergmann) criterion added to §1.1 and S3's rule; plain statement that no positive for diffeomorphism-type redundancy on the observer's region is reachable without H-ATT; H-ATT carried into every verdict using it, given fixed tests it can fail (covariance, marker stabilizer) and a prior consequence; K8 control added |
| N7 | §1.1 R/C tie-break: R acts on realizations, C only on representations |
| N8 | S1 rule: "the most specific type all of whose properties are proved" |
| N9 | H-OBS controls listed: `Main:86`, `GR:743` |
| N10 | `I` carries a horizon `n`; Q1b composes per window |
| N11 | §4: #914 row 19 and PR #1003; #1049 admissibility boundary for S3/S4; E4.9 not redone (S4) |
| N12 | §0 quotes comment 7307356625 with author and time for the priority statement |
| N13 | Q1d asks "does the converse hold?" |
| N1–N6 | Audit-side; see the audit's disposition |
| R1 (re-review) | §1.2: precedence (a) over (b) over (c) |
| R2 (re-review) | §1.2: (c) defined as "neither (a) nor (b)"; value of a proved obstruction recorded at question level |
| R3 (re-review) | K8 and S3's decision rule apply to every R verdict at `D_I^rel` as well as under H-ATT |
| R4 (re-review) | §1.2(a) and S1 deliverable: `P` named in the S1 note before S2–S4, its further consequence checked only on material not used to formulate it; H-ATT's consequence given a stated failure condition |
| R5 (re-review) | Q3b: any need to weaken posit (xvi) goes to the owner (§A.50 items 2 and 6), not assumed |
| Coordinator, top-level classes | §1.2 (a)/(b)/(c) with criteria fixed in advance, each reachable; §3 allows independently justified assumptions, carried into every conclusion, and forbids introducing one to reach (a); S5 Q5d applies the classes; scope otherwise unchanged |
