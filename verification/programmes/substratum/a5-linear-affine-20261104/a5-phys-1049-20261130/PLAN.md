# A5-PHYS (#1049): is there an independent physical reason for linearity of the substratum update? Plan, revision r3.3

**Standing: WIP / UNVERIFIED. Planning record only; no argument has been run.** Execution requires
an independent plan acceptance and a separate owner approval. Nothing here adopts, withdraws,
weakens or strengthens a premise (§A.50 item 6) or is proposed for the manuscripts. A5 remains a
posit (Main:738 (vii)).

- **Authorization.** Owner `amaybaum`, 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292 and
  #1049 comment 7280804235; quoted in EVIDENCE.md §0. Planning only.
- **Proportionality (owner, #914 comment 7280723092).** "Do not increase administrative or
  verification complexity merely because more investigations are running." Every element below
  feeds the decision rule (§6) or a control (§7).
- **Accountable Issue** #1049. **Branch** `research/a5-phys-1049-20261130`. **Directory**
  `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/`, the #1049
  programme directory (no `verification/programmes/foundations/` exists at the base).
- **Base** `main` = `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`; `Main:n`, `SM:n`, `Sub:n` are lines at
  the base.

**Revision r1.** Answers the independent review of r0 at `fe6008b2` (REVISE, R1–R8 and nits), with
the coordinator's decision on R4 and its correction: the must-preserve set M is fixed in advance, and
a weakening that loses a result of M is reported as admissible with costs, not as preferable (§4, §5).

**Revision r2.** Answers the delta re-review of r1 at `5c1bca4f` (N1–N3 and nits): W3 is moved to
§5(b) as content-adding, with M checked at the level of each statement (N1); a D3 match through W1f
is scoped as A5 up to the choice of origin (N2); M's admission criterion and the reachability
consequence are stated, with an owner question (N3); §3.1, §3.3 PM1 and K6 are corrected (nits).

**Revision r2.1.** Applies the acceptance nits of r2 at `e630b736`: §9's reachability names W1f
alone; §8 states how the W1f translation is reported; PM1(1b-ii) is scoped to odd order.

**Revision r3.** Targeted amendment of r2.1 at `245bdbdf` implementing the owner's Q-O9 ruling
(#1049 comment 7282173659; EVIDENCE §9): M holds observed content and explanatory consequences at
the observer level, not linear-rule statements; existing theorems are kept as conditional
statements under their own hypotheses (§4); (a2), (b2), the cost report, D3/D4 and §9 follow.
Nothing else changes.

**Revision r3.1.** Answers the review of r3 at `4ba16c8c` (A1–A5 and nits) and applies the owner's
further rulings (owner `amaybaum`, #1049 comment 7282352470, rulings of 2026-11-30T15:02:41Z; EVIDENCE §9): the three kinds of linearity (§1); one bridge rule and a
symmetric no-import guard applied to W0 as to every candidate (§4); M-1 without C4; M-11 as the
measured couplings, an empirical target, with SM §6 outside M; a refuting member rejects only that
member (§4, §5); D3, D4 and §9 follow. Owner: "The objective is to identify the physically
justified dynamics, not to defend A5."

**Revision r3.2.** Answers the delta check of r3.1 at `7e1e2041` (B1 and nits 1–4, coordinator's
choice on B1): the real-valued extension, background and small parameter are each candidate's
declared free choices under H-bridge (§4, §9); the kinds-of-linearity map names the W1f and W1 cases
(§1); rejected members reduce the class (§4 (h1)); M-11's credit, trivial pass and target precision
are stated (§4); §9's reachability statement is narrowed.

**Revision r3.3.** Applies C1, C2 and the optional items of the acceptance of r3.2 at `952d5ef1`:
"admissible extension" is defined (§4); the declared extension, background and small parameter are
not (b3) variants (§4, §5); M-11's gate combines the target and theoretical uncertainties, and the
residual asymmetry is named (§4).

**Goal link (§A.47).** #1049 (tier Foundational), and through it the §A.29 minimality question for
ledger item (vii) that POSIT-MIN D1 (#1169) leaves to the owner. The unit decides whether a physical
premise, stated before its representation, forces linearity of the substratum update, forces only a
weaker property, or forces nothing; and whether a weaker or alternative assumption is preferable by
the criterion of §5. No expected outcome is part of the link.

**Labels.** [K] kernel on `main`; [P] manuscript at the base; [P-main] research record on `main` at
its stated review standing; [W, EC] as UNIV-1 labels its results; [P-off] off `main`, provenance
only; [P-here] argued in this unit; [O] external, bibliographic.

## 1. Question and objects

**Question (owner).** Why should fundamental physical dynamics be linear, rather than whether
linearity is mathematically convenient. Superposition of disturbances, reversibility and
composition are candidate motivations, not established justifications.

**Already settled and cited:** A5-LA N1–N11, LINAFF-SEL-1, POSIT-MIN (vii) (EVIDENCE §2).

**Objects, never merged.** *O-rule*: the substratum update. *O-law*: the induced evolution of laws
(permutation operator), linear for every bijection (Main:272). *O-lift*: the observer-level real
lift (SM:224, SM:232), with no proved bridge from O-rule (SM:232). A verdict at O-law or O-lift is
not a verdict on A5.

**Three kinds of linearity (owner `amaybaum`, #1049 comment 7282352470, rulings of 2026-11-30T15:02:41Z).** "Observed low-amplitude
superposition does not necessarily imply fundamentally linear dynamics." Defined now:
- *Fundamental linearity*: O-rule is in `LIN_V` or `LIN_*` (§2). A5 is this kind.
- *Effective linearity*: O-law or O-lift is exactly linear while O-rule need not be (O-law is so for
  every bijection, Main:272).
- *Approximate linearity*: O-lift is linear to leading order in a stated small parameter (amplitude
  about a stated background, or inverse wavelength), within a stated regime, with the order of the
  corrections stated.

What bears on which kind: T1, T4, T5 and PM1, PM2, PM4, PM5(5b) bear on fundamental linearity
(O-rule); M-1, QNL, PM3(3b), (3c) and PM8 on effective linearity at O-law; M-8, F1 and PM6 on
approximate linearity at O-lift; F2–F4 contradict exact effective linearity of the observed fields
and are compatible with approximate linearity; M-10 and M-11 bear on none directly. A match through
W1f is reported as fundamental linearity up to a site-wise translation; a match through W1 as
*fundamentally affine* (O-rule in `AFF_V` \ `LIN_*^site` allowed). Every outcome reports which of
these it supports.

**Shared ingredient (xiii).** Main:738 (xiii): "each site of (viii) carries a previous and a current
value in a finite abelian group, and one step is $x(t+1) = F(x(t)) - x(t-1)$". A5 is additivity of
`F` over that group (EVIDENCE §1), and the second-order step uses its subtraction. Every verdict on
the second-order class is therefore reported as conditional on (xiii); each PM is also read on the
first-order class (§3), where no group structure is given.

## 2. Ladder at O-rule (fixed in advance)

Let `V` be the site group of (xiii), φ_F(u, v) = (v, F(v) − u) on (V^Λ)², and call V² the *pair
alphabet* of a site. For the first-order class, φ is a local bijection of A^Λ for a finite cell
alphabet `A` with no stated group structure.

- `G`: φ any local bijection (on the second-order class: any local `F`; bijectivity is automatic,
  [K] `a2_every_substratum`).
- `AFF_V`: `F = A + b`, `A` additive over `V`. `AFF_V^fix` (the H-NR rung, §4): `AFF_V` with a
  fixed point of φ. `LIN_V`: `F` additive over `V` (A5).
- `AFF_*`, `LIN_*`: there are an abelian group `H` and one bijection τ of the cell (pair) alphabet
  onto `H`, the same at every site, such that τ^Λ ∘ φ ∘ (τ^Λ)⁻¹ is an affine (respectively additive)
  map of H^Λ. `LIN_*^site`: the same with site-dependent bijections τ_n.
- `PERM` ⊂ `G`: permutive rules; incomparable with `LIN_V` and `AFF_V`.

Inclusions: `LIN_V ⊂ AFF_V^fix ⊂ AFF_V ⊂ AFF_* ⊂ G`; `LIN_V ⊂ LIN_* ⊂ LIN_*^site`;
`AFF_V^fix ⊂ LIN_*^site` (by A5-LA B0.2 [P-main], an affine rule with a fixed point is
translation-conjugate to its linear part, and a translation of (V^Λ)² is site-wise); `LIN_* ⊂ AFF_*`.
"Weaker" means larger class.

*Note (r0's W2).* A rule in `LIN_*` is linear in other labels; a named group `H` is a reading of A5
up to relabelling, not a separate candidate. It enters only through D2's scope (§6).

**Witnesses for the rungs (each a known answer used in §7).**

| Separation | Witness | Layer |
|---|---|---|
| in `AFF_V`, not in `LIN_*^site` (hence not in `AFF_V^fix` or `LIN_*`) | S1 (SM:240): affine, no fixed point; a relabelling carries fixed points to fixed points and an additive map fixes 0 | [P] |
| in `G` (second-order), not in `AFF_*` | Q = R_{2^16} on ℤ³: no bijection of its pair alphabet onto an abelian group makes it affine (UNIV-1 Proposition 1.4) | [W, EC A4] |
| not in `LIN_V` over its stated group | `hexSubstratum` ([K] `hexSubstratum_not_A5`) | [K]; covers only "not `LIN_V`"; its `AFF_V` and `AFF_*` status is not stated |
| in `G` (first-order), not in `AFF_*` | none on `main` | rung without witness |
| in `LIN_*^site`, not in `LIN_*` | none on `main` | rung without witness |
| other q for R_q | none on `main` | rung without witness |


## 3. Candidate physical motivations

Each PM is a physical statement, then fixed formal readings; each reading receives one O-rule verdict
on the second-order class (conditional on (xiii)) and one on the first-order class: `FORCES LIN_V`,
`FORCES LIN_*`, `FORCES AFF_V`, `FORCES AFF_*`, `FORCES OTHER(named)`, `STATE-ONLY`, `NOTHING`, or
`UNDETERMINED(node)`, with flags `REPRESENTATIONAL` (K6) and `TARGET-CITING` (K7), and the three
support levels of §3.2.

### 3.1 Readings with known answers (cited; reproduced by K8, not re-argued)

| Reading | Expected verdict | Source |
|---|---|---|
| PM2(2a) reversibility as bijectivity of the second-order form | `NOTHING` at q = 2^16 (Q is reversible and not in `AFF_*`); at other q no witness on `main` (§2), so the verdict there is reported `UNDETERMINED` | [K] `a2_every_substratum`; UNIV-1 Prop. 1.4 |
| PM2(2c) time-reversal symmetry | `NOTHING` | A5-LA N5 |
| PM3(3a) composition in time, (xvi) | `NOTHING` | Main:738 (xvi): it "excludes no finite-horizon law" |
| PM3(3b) composition of non-interacting parts; PM3(3c) mixtures with no-signalling | `STATE-ONLY` | O-law linear for every bijection (Main:272); A5-LA N3; EVIDENCE §5 |
| PM5(5a) Schumacher–Werner quantizations of reversible classical CA | `NOTHING` | every reversible CA quantizes to a permutation unitary (Main:272) |
| PM8 precision bounds on nonlinear quantum evolution | `STATE-ONLY` | object is O-law |
| PM1(1a) superposition as base-point independence of differences in `V` | `FORCES AFF_V`; S1 satisfies it | A5-LA N2, C1 |

### 3.2 Support levels: written tests

- *Mathematical:* `consistent` if a model satisfies the premise and the must-preserve set M of §4
  (a cited witness); `productive` if the premise is used in the derivation of a stated result.
- *Physical:* `plausible mechanism` if a stated physical process produces the property;
  `independently motivated` if the premise is stated in its source without reference to linearity
  (K7(ii)) and rests on a cited principle or observation independent of OI.
- *Empirical:* `compatible` if no anchor of EVIDENCE §4 contradicts it under the anchor's
  hypotheses; `distinctive consequence observed` if a consequence the premise implies and its denial
  does not is matched by a raw or direct observation (§A.24), not by a fit.

### 3.3 Open readings (the depth of the unit)

**PM1, superposition of disturbances.** *Physical statement:* two disturbances, each producible
alone, propagate without affecting one another; the evolved joint disturbance is fixed by the
separately evolved disturbances by a rule that depends neither on the background nor on the time.
- **(1b)** A binary operation ★ on the cell alphabet (pair alphabet on the second-order class),
  with these axioms, fixed now: (★1) applied site-wise; (★2) cancellative on both sides (so, being
  finite, a quasigroup); (★3) the same ★ at input and output and at every time; (★4) φ(x ★ y) =
  φ(x) ★ φ(y) for all configurations. No identity element, associativity or commutativity is
  postulated. Sub-readings, each fixed now: (1b-i) (★1)–(★4) only; (1b-ii) plus mediality,
  (x★y)★(u★v) = (x★u)★(y★v); (1b-iii) plus associativity. *Test:* which rung each forces.
  Cancellation excludes the projection magma, under which (★4) is vacuous.
  - (1b-ii): a medial quasigroup has the form x★y = α(x) + β(y) + c over an abelian group (its
    Toyoda group), and an endomorphism of it is affine over that group (Toyoda–Bruck, cited from
    memory and checked before use, EVIDENCE §5). For odd order, x★y = 2x − y is medial and every
    affine map is an endomorphism of it. So (1b-ii) forces at most `AFF_*` and, for odd order, admits all
    of it at that ★; for even pair-alphabet order (q = 2^k) this is open. It cannot reach D2.
  - (1b-iii): an associative quasigroup is a group, not necessarily abelian; the verdict may be
    `FORCES OTHER` (an endomorphism-up-to-translation of a possibly non-abelian group).
- **(1c)** The same relative to one distinguished background (a vacuum). *Test:* K7 (a distinguished
  background is a zero).

**PM4(4a), locality with reversibility.** *Physical statement:* influence propagates at bounded
speed, the law is the same everywhere, and no distinctions are lost. *Reading:* Curtis–Hedlund–Lyndon
form plus invertibility, first-order class. *Test:* whether `AFF_*` is forced; no witness on `main`
separates the first-order class from `AFF_*` (§2), so the node either finds one in the literature
(EVIDENCE §5) or stops `UNDETERMINED`.

**PM5(5b), Clifford quantization.** *Physical statement:* the quantized substratum dynamics is
free (Gaussian). *Reading:* Clifford QCA, which correspond to linear symplectic classical CA
(EVIDENCE §5). *Test:* the rung forced at O-rule, and whether the premise is independently
motivated or restates free dynamics, against the field-level anchors F2–F4 of EVIDENCE §4.

**PM6, small-amplitude linearity.** *Physical statement:* observed propagating disturbances are
small against the scale at which response departs from linear. *Readings:* (6a) linearization at
O-lift; (6b) a stated notion of small amplitude on the cell alphabet (ℤ/q admits no total order
compatible with addition [O]). *Test:* the object constrained; and whether (6a) gives an alternative
explanation of the observed linear propagation of EVIDENCE §4 that a `G` or `LIFT` rule supports,
which bears on W3 and W4 under §5 and on M-8 (§4).

*Deferred (R8):* PM4(4b), (4c) and PM7 (conserved additive quantities). Their r0 known answers
(A5-LA N4; [K] `hexSum_mass_hexGas`) are recorded in EVIDENCE §2 and do not enter the rule.

## 4. Candidates tested

**Must-preserve set M (fixed now, from EVIDENCE §3; the same for every candidate; owner ruling on
Q-O9, EVIDENCE §9).** Admission criterion (unchanged): Main's rule-blind roots, and every result at
[P] or better through which the corpus compares the substratum with an observation. What M holds
for an admitted row is its independently established observational or empirical content and the
explanatory consequence an alternative must reproduce, stated at the observer level as observed,
not the row's linear-rule statement.

| M entry | From | Observed content (level) | Explanatory consequence to reproduce | Theorem kept as a conditional statement |
|---|---|---|---|---|
| M-1 | I-1 to I-4 | finite-horizon statistics of observed systems and their quantum representation (O-law) | an exact fixed-basis unitary representation of the observed finite visible law from a reversible realization | Main §2.3, §3.4 (the representation and readback theorems) and the [K] identifiers of I-1, I-4, under their hypotheses (a bijection on a finite representative). Every candidate is in `G` and meets them, so M-1 holds for every candidate by citation. Accessible history memory (C4) is not in M-1; it stays an anchor for T5 under (a1), (b1) |
| M-8 | I-8, I-9 | isotropic propagation of long-wavelength disturbances at one finite speed, with superposition at low amplitude (E4; EVIDENCE §4 F1) (O-lift) | an observer-level isotropic second-order wave equation with one coupling, as approximate linearity: at leading order in amplitude about a stated background and in wavelength, derived from the candidate's own rule | SM:224 Lemma and Sub:159 (SM §4.1 Theorem), under A4, E4, nearest-neighbour range and A5 |
| M-10 | I-10 | the observed local gauge algebra su(3) ⊕ su(2) ⊕ u(1) of the Standard Model (O-lift) | that algebra, the u(1) factor included, obtained from the substratum's local structure by the candidate's own route | Sub:163 and SM Theorem 5, under single-copy H-link, H-cust, the specified charged action and A6 |
| M-11 | I-11 | the measured gauge couplings, as empirical targets, at the reference scale M_Z in the MS-bar scheme, with the u(1) normalization stated (EVIDENCE §4 MC; values from memory, checked before use) (observer level) | none required: no candidate, A5 included, has an established derivation of them (owner `amaybaum`, #1049 comment 7282352470, rulings of 2026-11-30T15:02:41Z). The gate is that a candidate's account, if it gives one, is not contradicted by the targets within the target uncertainty combined with the account's own stated theoretical uncertainty (EVIDENCE §4 MC). A candidate giving no coupling account passes the gate trivially; this residual asymmetry is a consequence of the owner's ruling that no candidate is required to derive the couplings. A derivation is reported as a credit (targets matched minus parameters fitted); the credit does not enter D2–D4 and is reported beside the outcome | SM §6 is not in M. It stays a candidate statement: a retrodiction with three fitted parameters (δ₀, A, B) against three couplings, one computed ambient value 1/α₀ = 23.25 and two structural constraints (SM §6.3); its native u(1) reading carries H-observer-bundle and H-Y-vertex; its map is a candidate (SM:811) |

"(O-lift)" and "(O-law)" name the level at which content is checked; the observations themselves are
made at the observer level.

LINAFF-SEL-1 S0 is kept as a conditional statement on its carrier and places no requirement on
candidates. Existing theorems are preserved as conditional statements under their original
hypotheses; a candidate is not required to satisfy those hypotheses (owner ruling).

Excluded, each for its content (EVIDENCE §3 states the use of every row):
- I-5: a channel property of one displayed 𝔽₂ realization; no comparison of the substratum class
  with an observation passes through it.
- I-6: what A5 entails for the coupling graph, which T1 places in tension with observation;
  preserving it would preserve the tension. It serves W0's test.
- I-7: invariants and cycle structure of the exact linear rule; the corpus uses them to motivate a
  nonlinear route (SM:294), not to compare with an observation. It serves W0's test.
- I-12: a period theorem for the linear ring; no observation is compared through it.
- I-16 to I-18: kernel audits that take A5 as a hypothesis to locate its uses; they compare nothing
  with observation.
- I-19: a stationarity condition on the lift, found representation-dependent (LINAFF-SEL-1 D4); no
  observation is compared through it.
- I-20 to I-23: law-selection, diffusivity and record-component results under open hypotheses of
  #1059 and #914; no stated comparison with an observation passes through them.
- I-24 to I-26: consequences of A5 that the record places in tension with observation (T4, T5) or
  that bound computation (Theorem L). They serve W0's test.

**Bridge rule (one rule for every candidate, W0 included).** H-bridge: the observer-level lift of
a candidate's rule is the leading-order description of that rule's dynamics about a stated
background, in a stated small parameter. It is unproved (SM:232), available to every candidate or to
none, and carried into every conclusion that uses it. W0 has no other route to M-8 at O-lift: SM:224
read at the lift needs either H-bridge or linearity posited at the lift, and the second is barred by
(h3). The plan states this as W0's position, not as a cost peculiar to A5.

A ℤ/q rule has no intrinsic small amplitude (PM6(6b)), and its real-valued extensions are not
unique. Under H-bridge each candidate, W0 included, therefore declares three free choices, fixed in
advance of its test under (a3) or (b3) and counted among its free choices: the real-valued extension
F̃ of its rule, with its representative convention; the background; and the small parameter. W0
declares the integer lift of its linear map on a fixed representative convention and carries the
representative dependence (LINAFF-SEL-1 Q-R(c)) into its result. A candidate with no admissible
extension leaves its M-8 node `UNDETERMINED`. (h3) applies to the extension: F̃ may not be chosen
as, or be equivalent to, the wave-form or a linear update at the lift.

*Admissible extension (the same for every candidate).* F̃ is given by one stated formula applied to
every member of the class (one map F ↦ F̃, not chosen per member); F̃ reduces to F mod q on the
declared representatives (W0's integer lift meets this); and (h3) applies. Once fixed, the declared
F̃, background and small parameter are not variants for (b3) or (a3); those checks range over the
candidate's other free choices, as listed in the table below. The same applies to every candidate.

An entry of M "holds under W" when all three checks pass, each stated in advance and applied to W0
exactly as to every other candidate (owner `amaybaum`, #1049 comment 7282352470, rulings of 2026-11-30T15:02:41Z: "Apply it symmetrically to A5 and every
alternative. A5 must not receive preferential treatment."):
- (h1) *Own derivation.* The observed content and explanatory consequence of the entry are derived,
  at the level stated in the table, from W's class together with the other ledger items, H-bridge
  where used, and named hypotheses, for every member of the class that satisfies them, except
  members rejected under (h2), which are listed; the class claim then concerns W minus the listed
  rejected members, and §5's "largest class" ordering applies to that reduced class. Each named
  hypothesis the derivation adds is
  listed and carried into the conclusion. For W1f the change of labels its definition supplies
  (A5-LA B0.2) is admissible, and the match is scoped as in D3.
- (h2) *Support level and refuting members.* The derivation is a paper derivation at [P-here] or
  better, or cites one at [P-main], [P] or [K]. Numerical or member-by-member evidence alone leaves
  the entry `UNDETERMINED`. A member satisfying the premises whose dynamics contradicts the observed
  content, shown at [P-here] or better, is rejected, and only that member (owner `amaybaum`, #1049 comment 7282352470, rulings of 2026-11-30T15:02:41Z): "Reject
  only that member unless the obstruction is proved to apply to the entire class." A class is
  EXCLUDED by an entry only by a proof that the obstruction applies to every member meeting the
  premises, with any admissible named hypothesis.
- (h3) *No imported formula or content.* The derivation may not take as a premise, at the level
  checked, the linear formula it is to reproduce: a linear or wave-form update posited at O-lift
  for M-8, a linear stabilizer computation posited rather than derived for M-10. No added named
  hypothesis, and no characterization of rejected members, may state or be equivalent to the
  entry's observed content or explanatory consequence; a selection of "the linear members" is such
  a characterization. Not an import: a leading-order expansion of the candidate's own rule about a
  background under H-bridge (PM6(6a)), and the application of a cited lemma (such as SM:224) to the
  leading-order rule so obtained. Fitted observed values, at most, per entry (the A5 route's count):
  M-1 0; M-8 0 (the coupling α stays free and is not fitted to an observed value, Sub:159); M-10 0;
  M-11 not gated (fits are counted in the credit). A derivation that breaks (h3) is not credited.
  W3's lift-level linearity posit is such an import for M-8, so it cannot be used to reproduce M-8.

| Id | Class | Kind | Free choices fixed now |
|---|---|---|---|
| W0 | `LIN_V` (A5) | baseline; tested like the others | none |
| W1f | `AFF_V^fix` (H-NR at O-rule) | weakening | fixed point of φ of any form (uniform or not); the lift version on cov is LINAFF-SEL-1's and is not re-tested |
| W1 | `AFF_V` | weakening | none |
| W3 | `LIFT`: `G` at O-rule plus a linearity posit at O-lift (SM:224 form, α = 1/d at the lift) | content-adding (A5 does not imply lift-level linearity: no bridge, SM:232) | the lift-level posit as stated; the lift map φ → L_obs is not used; the posit is not credited toward M (h3) |
| W4 | `G` | weakening | none |
| X1 | `G` \ `AFF_*`, relative to a site factorization (POSIT-MIN's non-affinity clause, inclusion reading) | content-adding | the site factorization and the inclusion reading, as POSIT-MIN states them |

## 5. "Preferable" (fixed before any argument; coordinator's decision on R4)

**(a) Weakenings (W1f, W1, W4).** Following §A.29 ("the most basic rules consistent with
observation, and no more"), a weakening W is preferable to A5 iff
- (a1) D2 does not match, and no anchor of EVIDENCE §4, under its stated hypotheses and through a
  stated bridge to O-rule, implies the content A5 adds to W;
- (a2) every entry of M holds under W (checks (h1)–(h3), §4). An entry W does not reproduce is not
  offset by citing the A5 theorem, which stays a conditional statement under its own hypotheses;
- (a3) W's free choices are as fixed in §4, and no variant within them is chosen after results.

No independent prediction is required of a pure weakening: it adds no content. The most basic
qualifying W is the largest class in §2's order. A weakening that meets (a1) and (a3) but not (a2)
is reported as **ADMISSIBLE-WITH-COSTS**: the entries of M it does not reproduce are listed as
explanatory gaps of W, and the A5 theorems for them stay conditional statements under their
hypotheses. That report does not by itself make D3 match. Rejected members (h2) are listed with
W's report. A W is reported as **EXCLUDED** by an entry only under (h2)'s whole-class proof.

**(b) Content-adding alternatives (W3, X1), and W0 tested the same way.** X is preferable to A5 iff
- (b1) no anchor contradicts X under the anchor's hypotheses;
- (b2) every entry of M holds under X (checks (h1)–(h3), §4), and X yields an independent prediction or postdiction
  beyond the problem it was introduced to fix (T1, T4, T5 for W3; T4 for X1), derived at [P-here]
  or better;
- (b3) X is hard to vary (no variant within its free choices, other than its declared extension,
  background and small parameter, fits either result);
- (b4) W0 fails (b1) or (b2) under the same test.

An X that meets (b1), (b3) and the prediction clause of (b2) but does not reproduce every entry of
M is reported as ADMISSIBLE-WITH-COSTS, and EXCLUDED only under (h2)'s whole-class proof, as in (a).

**W0's own test, reported in every outcome.** W0 runs (h1)–(h3) like every candidate: M-8 only
through H-bridge (§4), each hypothesis carried; M-10 through Sub:163 and SM Theorem 5 with their
hypotheses checked under (h3); M-11 against the measured targets as for any candidate. (b1) against T1, T4, T5 and the field anchors; (b2)
against its recorded consequences (UNIV-1 Theorem L; NR-1 Theorem 3.3; Main:370; SM:294 invariants),
asking whether any is a prediction confirmed by a raw or direct observation.

## 6. Decision rule (first match; applied once, after §3 and §5 have run)

**Robustness.** Each `UNDETERMINED` node is resolved to the strongest and to the weakest verdict it
admits, and D2–D4 are evaluated under every combination. One first match is reported with the nodes
named; differing first matches give D1.

| Clause | Condition | Outcome |
|---|---|---|
| D0 | a control of §7 fails or is vacuous | VOID |
| D1 | robustness gives different first matches | **INCONCLUSIVE**, naming each node and the outcome it selects |
| D2 | a PM reading is `FORCES LIN_V` or `FORCES LIN_*` on the second-order class, carries neither flag, is `independently motivated`, passes §8, and no anchor contradicts it under hypotheses it leaves in force | **Outcome 1, LINEARITY-JUSTIFIED** (physical level; empirical level reported separately). With scope `LIN_*`, A5 over ℤ/q is justified only up to a relabelling of the pair alphabet. Conditional on (xiii) |
| D3 | some W meets §5(a), or some X meets §5(b), and the role-exchanged pass of §8 raises no flag on it (a raised flag is reported, and that candidate does not count) | **Outcome 2, WEAKER-OR-ALTERNATIVE-PREFERABLE**: the most basic qualifying W and every qualifying X; every ADMISSIBLE-WITH-COSTS candidate is listed beside them with its costs, and every EXCLUDED candidate with its entry. A match through W1f alone is reported as "A5 holds up to the choice of origin (a site-wise translation)", since `AFF_V^fix ⊂ LIN_*^site` (§2), and not as support for a nonlinear rule |
| D4 | otherwise | **Outcome 3, NO-SUFFICIENT-JUSTIFICATION**, listing every ADMISSIBLE-WITH-COSTS candidate with its costs and every EXCLUDED candidate with its entry; if an anchor forces A5's content (§5(a1)), it is named |

A reading that meets D2's forcing condition but is contradicted by an anchor is reported as
"physically motivated premise in tension with observation" and the rule continues at D3. In every
outcome the unit reports: each PM verdict with flags and support levels; W0's test; every W and X
result; which of the three kinds of linearity (§1) the outcome supports; and whether any
independent physical justification of A5 was identified.

## 7. Controls

- **K1.** S1 satisfies PM1(1a), PM2(2a), (2c), PM3(3a); S1 ∈ `AFF_V` \ `LIN_*^site` (§2).
- **K2.** Q (UNIV-1 Proposition 1.4 [W, EC A4]) is reversible and in `G` \ `AFF_*` on the
  second-order class at q = 2^16. A reading of reversibility that appears to force `AFF_*` there is
  void. The witness covers that rung only, at its [W, EC] layer.
- **K3.** `hexSubstratum` is not `LIN_V` over its stated group ([K]). It witnesses nothing about
  `AFF_V` or `AFF_*`.
- **K4.** For S1 and Q the permutation operator is linear and unitary (Main:272): a reading every
  permutation operator satisfies is `STATE-ONLY` or `NOTHING` at O-rule.
- **K5 (positive control).** The linear wave rule ([K] `waveSubstratum_A5`) satisfies every reading;
  a reading that excludes it is either mis-formalized (stop) or bears against A5 (recorded).
- **K6 (relabelling, on φ).** For φ in `LIN_V` and a non-affine bijection τ of the pair alphabet,
  the same at every site, φ′ = τ^Λ ∘ φ ∘ (τ^Λ)⁻¹ is the same dynamics in other labels. Known answer:
  φ and φ′ are conjugate (same cycle type), and φ′ ∈ `LIN_*` with witness τ. Whether φ′ is of
  second-order form over some group structure on `V` is not used. Conjugating `F` alone is not a relabelling of
  the dynamics (the step subtracts in `V`) and is not used. A reading stated in physical terms gives
  the same verdict for φ and φ′; otherwise it is flagged `REPRESENTATIONAL`, unless it states a
  physical premise fixing the group, which is then tested as a PM.
- **K7 (target-citing).** (i) Remove every clause that refers to a group operation on states
  (including the subtraction of (xiii)), a distinguished state, additivity or the conclusion; if the
  verdict falls below `FORCES LIN_*`, flag `TARGET-CITING`. (ii) If the source introduces the
  principle as linearity, or the corpus introduces it because A5 is needed, it is not independent.
- **K8 (reproduction).** Reproduce the §3.1 table's verdicts for PM1(1a), PM2(2a), PM2(2c) and
  PM3(3a) from their citations.

## 8. Maximum-skepticism pass (§A.31)

For every branch that keeps A5 (a `FORCES LIN_V` or `FORCES LIN_*` verdict; D2; W0 passing (b2)):
(MS1) K6 on the specific reading; (MS2) K7(i) on it; (MS3) K7(ii); (MS4) does it also exclude an
anchored behaviour (overshoot); (MS5) does a second admissible reading of the same statement give a
weaker verdict (if so, the weaker is reported). A W or X matching D3 receives the same five
questions with the roles exchanged. The site-wise translation linking W1f to W0 is reported through
D3's scope sentence and is not by itself an MS1 or K6 flag in that pass.

## 9. Disclosure: known and expected outcomes

- **Known.** §3.1's verdicts. T1 bears on `AFF_V` as well as `LIN_V` (POSIT-MIN (vii)(d)(1)). No
  bridge from O-rule to the field-level anchors is stated (SM:232).
- **Reachability.** Outcome 2 via §5(a) needs a weakening that reproduces every entry of M by its
  own derivation ((h1)–(h3)); via §5(b), a content-adding alternative that does so and passes the
  prediction test. Outcome 3 follows when D2 fails and neither branch fires. Every candidate, W0
  included, reaches M-8 at O-lift only through H-bridge, and M-8 asks for approximate linearity, so
  a nonlinear rule can meet it through the expansion step of (h3); M-1 holds for all by citation;
  M-11 gates only against contradiction. No candidate is therefore excluded from D3 by M as
  defined: a weakening can make D3 match if its M-8 and M-10 derivations succeed, it meets (a1)
  and the role-exchanged pass of §8 raises no flag; a content-adding candidate (W3, X1) needs in
  addition (b2)'s prediction and (b4). Each candidate's M-8 derivation runs on its declared
  extension, background and small parameter, fixed in advance (H-bridge, §4); W0's carries the
  representative dependence of its integer lift, and a candidate with no admissible extension
  stays `UNDETERMINED` at M-8. Expected status, from the record (not assumed):
  - W0 (`LIN_V`): M-8 under H-bridge through SM:224; M-10: whether any of H-link, H-cust, the
    charged action and A6 states or is equivalent to the observed algebra is to be checked under
    (h3): node `W0/M-10`.
  - W1f (`AFF_V^fix`): M-8, M-10 through the translation of A5-LA B0.2. Not recorded: whether
    M-10's condensate reading survives a non-uniform translation: node `W1f/M-10`. A match is
    reported as A5 up to the choice of origin (D3).
  - W1 (`AFF_V`): M-8: the offset sources only the uniform mode and the linear part's dispersion is
    unchanged (A5-LA D2); whether the driven uniform mode at resonance (LINAFF-SEL-1) is compatible
    with M-8 about a stated background: node `W1/M-8`. M-10: the stabilizer of the affine rule
    loses the singlet U(1) (A5-LA D3, candidate) and no other u(1) has been examined (A5-LA D16):
    node `W1/M-10`. A W1 match would be a genuinely affine substratum.
  - W4 (`G`): M-8 through H-bridge and the leading-order expansion of PM6(6a) about a stable
    background, with members such as Q's explosive vacuum (UNIV-1 [W, EC]) rejected if shown at
    [P-here]: node `W4/M-8`. M-10: whether a stabilizer computation applies to the leading-order
    lift of a nonlinear rule: node `W4/M-10`. Neither is on record.
  - W3 (`LIFT`, §5(b)): its lift posit is not credited (h3), so for M it reduces to W4, plus
    `W3/pred`.
  - X1 (non-affine, §5(b)): the W4 nodes restricted to non-affine rules, plus `X1/pred` (beyond T4).
- **Expected first match.** If D2 fails, as the known verdicts suggest, D3 is decided by the nodes
  above, all open at plan time: `W0/M-10` (whether W0 itself meets M-10 under (h3)), `W1f/M-10`,
  the W1 nodes, and the W4 nodes with `W3/pred` or `X1/pred`. The most basic qualifying W is
  reported, so a W4 match would select approximate linearity from an unrestricted rule. With these
  unresolved the robustness clause gives **D1, INCONCLUSIVE**, naming the nodes; resolved, the
  first match is D3 if any candidate meets §5, otherwise D4. In every outcome the report states
  which kind of linearity is supported and whether an independent physical justification of
  linearity was found.
- **H-NR.** The coordinating audit that introduced the term (EVIDENCE §7, provenance only) records
  no independent prediction a native observable can read (E-4 telescoping). W1f supplies no
  prediction, which a pure weakening does not need (§5(a)); its status turns on M alone.
- **Expected, not assumed.** PM6 `STATE-ONLY` at O-lift, with (6a) a candidate alternative
  explanation of linear propagation; PM4(4a) `UNDETERMINED` unless the literature supplies a
  first-order witness outside `AFF_*`.
- **Open.** PM1(1b-i)–(1b-iii), PM1(1c), PM5(5b); W0's (b2); X1's (b2) (a prediction beyond T4).

## 10. Productivity test and stop

**Gem** iff (1) a reading of §3.3 receives an O-rule verdict with K6 and K7 run, or (2) W0 or X1
meets or fails (b2) through an identified prediction. Otherwise record-only. Depth-first, reading by
reading. A node stops `UNDETERMINED` when it needs computation, a new premise, a manuscript change,
an owner reading (Q1, Q2, Q4b, Q4c, POSIT-MIN D1, D2) or sources beyond EVIDENCE.md and those they
cite directly. The work ends after the rule is applied and three passes give no NEW finding.

## 11. Authority and limits

Paper-only: source reading and hand algebra; no computation, Lean, manuscript or registry edit. One
independent plan review and one independent result review; writer and reviewers as the owner
designates. The result confers no scientific status (§A.45 rule 1) and adopts nothing. It does not
establish: that A5 should be kept, restricted or dropped (an owner decision, §A.50 item 6; POSIT-MIN
D1); that no principle forces linearity beyond the readings fixed here; linearity at O-law or O-lift
as a result about O-rule; the SM:232 bridge; owner rulings Q1, Q2; Q4b, Q4c; #1059's law selection;
any result of P8, RECFORM-1 or RECFORM-2 (off `main`).
