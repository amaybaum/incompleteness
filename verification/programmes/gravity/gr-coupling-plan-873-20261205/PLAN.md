# GR-PLAN (#873): the gravitational coupling gap, empirical discriminators and the status of a₀(z)

**Standing.** Plan only; WIP / UNVERIFIED; not yet reviewed. Nothing here is executed, no premise is
adopted, and no manuscript, Lean module, registry or Issue block is changed. A-KH (the Kodama–Hayward
completion of G3-OFFDS) is not adopted, and neither is any other horizon reading.

- **Authority.** Owner decision #914 c.7434606745 (2026-12-05), as relayed in the five-lane brief:
  planning and one independent plan review per viable lane only; "No scientific execution, no new
  computation, no new foundational premises; all gates, holds, deferrals and posit-ledger entries
  unchanged." "Physical measurement sourcing remains NOT PASSED."
- **Lane scope (brief).** GR (#873): gravitational coupling and empirical predictions, building on
  the gravity records on `main`, the preservation package on `prep/gravity-preservation-20261205`
  and the BTFR-z record on `prep/sci-preservation-20261205`.
- **Drafting snapshot D.** `main` at `35580d262a98be35df0b6903ae444d07a1688c40`. `GR:n` is line `n`
  of `papers/GR.md` at D.
- **Goal link (§A.47).** Serves #873 (G3, the vacuum-energy half of the target stated in AGENTS.md
  §A.29). The work would decide (i) whether a₀(z) = cH(z)/6 is a necessary consequence of OI results
  or a conditional extension, and which of its links the BTFR-z outcome bears on; (ii) which raw or
  direct observable would decide each conditional gravitational element that has an OI-side
  statement; (iii) which open inputs of the coupling gap those observables constrain. It does not
  decide the native coupling, the value of Λ_eff or any w(z).

## 1. Question

Which parts of OI's gravitational sector are necessary consequences of stated OI results and which are
conditional extensions; for each conditional element with a definite OI-side statement, which
raw/direct observable (§A.24) would eliminate it; and, specifically, what the BTFR-z tension says
about a₀(z) = cH(z)/6 and about the open inputs of the vacuum-energy coupling.

**Why it matters to the target (§A.29).** The target asks whether one independently specified
substratum and observer interface derives what is measured, including how vacuum energy gravitates.
Every derivation route for the native coupling examined so far ends in a named missing input (§2).
The gravitational sector's contact with measurement is therefore through conditional extensions, of
which a₀(z) is the only one so far confronted by a preregistered test, with an unfavourable outcome.
Knowing which premise that outcome bears on, and which raw observables would bear on the others,
fixes what the gravitational sector can and cannot be tested on now.

## 2. What existing results settle (§A.19 search done over `verification/programmes/gravity/`, `papers/GR.md`, the book mirrors and the two preservation branches)

| Item | Record | What it settles |
|---|---|---|
| Field equations, sourcing, Bianchi structure, continuum limit | GR:12, GR:354 | Open at G3; the descriptive distinction is established and the dissolution of the 10¹²² problem is conditional on G3 |
| Conditional field equation with explicit reference | `drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md` (G3-CF) | A common offset cancels in a difference of complete conserved tensors at fixed reference; the first missing input is a native local stress or flux map for a complete pair of matter configurations from one (S, φ); T^ref and Λ_* are inputs |
| Offset decoupling | `drafts/g3-offset-coupling-20261113/` (units 1, 2(a), 2(b); preservation branch, head `54a5add3`) | Decoupling of a convention-fixed offset is excluded only on Reading G and given the bridge premise B_G, which is open; F4 and F5 are both admissible |
| Real conserved energy (W1-0) | `energy-inv-873-20261130/VERDICT-S5.md`; `drafts/g3-w1-20261120/RESULT.md`; `drafts/g3-hom-20261119/RESULT.md` Node 1 | MOD-Q-ONLY for the exact linear rule in class P (d = 3, nearest-neighbour, α a unit): no real additive conserved quantity beyond N at any finite range; none in the 47 rounded classes tested. Marker AW-EI-1: an argument needing a real conserved energy must leave the tested class |
| Energy reference λ | `grav-phys-873-20261130/VERDICT-S5.md` §1 | G-REF OPEN-STEP; the value of λ: NO-SELECTION for LAT-EXP (i)–(iii); H-EQ negative in every Q-P3 branch |
| Lattice–expansion relation | `lat-exp-873-20261130/VERDICT-S5.md` §§1–3 | LE-C and LE-F are physically distinct; Q-L1 UNDECIDED{C-DRIFT; Q-L3; metric functional; turnaround}; the gravitational leg (Gm²/(ħc) ∝ a² under LE-C with per-epoch calibration) was SCOPE-BLOCKED for that unit |
| Homogeneous sector off de Sitter | G3-HOM RESULT (Result; §3.4) | Scoped obstruction: completions R1–R3 agree on exact de Sitter and differ off it; under the event-horizon or T_A readings a₀ at z = 0 moves by −0.06 to −0.11 dex |
| Off-de-Sitter functional, temperature, exchange law | `drafts/g3-offds-20261122/NOTE.md` §0, §6 (preservation branch) | Selected only conditional on A-KH (not adopted); without it none is selected; the minimal discriminating input is the temperature law on a non-Killing horizon |
| Formulability of the coupling routes R-A to R-F | G3-SCOPE REPORT §6 at `31c181ff` (off `main`; accepted by the owner, #873 c.7282169876) | NOT-FORMULABLE-WITHOUT-IMPORT; earliest imports 𝓘1 (Einstein equation as premise), 𝓘2 (horizon first law), 𝓘3 (supplied background dynamics); 𝓘4 lists the factor 1/6 as an imported factor |
| a₀(z) against high-z BTFR | `btfr-z-20261119/RESULT.md`, `PRESERVATION.md` (sci branch, head `c8122435`) | T2 labels OI "excluded" (4.25σ asymptotic, 3.29σ forward model) under the preregistered budget; the planning statistic U2 points the other way; forward-model exclusion marginal to the gas allowance; one sample, inferred masses; amendment 1 restricts the verdict to the de Sitter temperature on the Hubble horizon; the BTFR zero-point shift is identical to a naive ΛCDM halo scaling. Partial link attribution already present: RESULT's verdict bullet T2 ≡ T1(z~2.3) − T1(z~0.9), in which the anchor-common terms (σ_vdef, IMF, distance, H₀) cancel; amendment 1 §2's table of T2 under the Hubble, Hayward–Kodama and event-horizon readings; RESULT R3's retrodicted epoch exponent, a₀ ∝ H(z)^p with p = −0.62 ± 0.39. The asymptotic prediction is P_asym = −log₁₀[E(z₂)/E(z₁)], so the 1/6 and H₀ cancel in it |

Not repeated: G3 routes R-A to R-F, G3-HOM R1–R3, G3-OFFDS Nodes 1–4, GRAV-PHYS, ENERGY-INV, LAT-EXP,
G3-W1, and the BTFR-z analysis (not re-run; its data files are not on `main`).

## 3. Status of a₀(z) on the face of the records (to be confirmed by Node 1)

The records state a₀(z) = cH(z)/6 as a conditional extension, not a consequence of Main or of a GR
theorem:

- GR:470: the chain rests on T_dS, which requires H-count, H-slope, H-frame, the H-Hawking conditions,
  local boost structure and symmetric rates; Q = M_Bc² is "the same coupling map G3 names as open";
  the factor converting cH to a₀ "is Verlinde's, not derived here".
- GR:478–482, GR:510: Step 2 is "conditional; imported"; a₀ and v⁴ are "the imported factor applied
  to the measured H".
- GR:512: a₀(z) follows only "on extending the conditional radial law to the supplied flat
  cosmological background".
- GR:56: the calibration is stated on exact de Sitter; for FLRW the Hayward–Kodama temperature differs
  by 22% today, and "the two must not be conflated". The extension uses the de Sitter form off de
  Sitter.
- BTFR-z PRESERVATION: "the conditional extension a₀(z) = cH(z)/6 of `papers/GR.md` §7.3".
- G3-SCOPE PLAN 𝓘4 classifies the 1/6 as an import; a supplied H(z) background is 𝓘3.

The BTFR-z tension therefore bears on a conjunction of conditional links and not on Main. Which
links it bears on is not settled by any record; that is Node 2.

## 4. The materially new element

No record maps the BTFR-z outcome onto the individual links of the a₀(z) chain, and none maps the
open gravitational inputs to raw observables that would eliminate them. Three items are new:

1. **Link attribution, the remainder.** Part of the attribution is already in the BTFR-z record (§2):
   T2 ≡ T1 difference with anchor-common terms cancelling, T2 under three horizon readings
   (amendment 1 §2), the retrodicted exponent p (R3), and the evident form of P_asym, in which the 1/6
   and H₀ cancel. What is left: (i) how the forward-model prediction P_vmax depends on the absolute a₀
   (the 1/6, H₀), since the baryon-dominance correction depends on g_B/a₀ and not on a ratio of
   epochs; (ii) whether the heat fraction Q/(M_Bc²) is epoch-independent, which GR:470 does not state;
   (iii) the DATA-CHAIN links. If the epoch scaling is what T2 bears on, T2 tests the off-de-Sitter
   temperature law, G3-OFFDS's minimal discriminating input, which joins a measured statistic to a
   named missing input of the coupling gap.
2. **A hidden-assumption check.** GR:512 lets a₀ track the instantaneous H(z); GR:530 and GR:536 give
   the boundary displacement a relaxation time of order 1/H. Whether the displacement felt by a galaxy
   follows the instantaneous horizon temperature or a lagged one is not stated.
3. **The LE-C gravitational leg.** LAT-EXP recorded Gm²/(ħc) ∝ a² under LE-C with per-epoch
   calibration and did not examine it (SCOPE-BLOCKED). A dimensionless rate tied to H, if definite, is
   a raw/direct discriminator for one branch of the lattice–expansion relation.

## 5. Productivity test (§A.31; fixed now)

The execution is a gem iff it yields at least one of:

- (a) a link-level attribution of the BTFR-z T2 outcome, each link labelled CANCELS, BEARS or
  DATA-CHAIN by checked algebra, that goes beyond amendment 1 §2's table and the evident form of
  P_asym: it must decide at least one of the remainder items of §4 item 1 (P_vmax's dependence on the
  absolute a₀, the epoch-independence of Q/(M_Bc²), a DATA-CHAIN link);
- (b) a hidden assumption in a statement on `main` exposed by Node 3 (classified HIDDEN or CONFLICTS);
- (c) for a₀(z), either a raw/direct observable labelled DECIDING under Node 4's rule, or a
  demonstration that no corpus-cited observable meets that rule; the negative branch counts only if
  each failing clause is shown by a stated check and the result adds something GR §7.3 and §7.4 do
  not already state, and is otherwise a non-gem;
- (d) a decided Node 6 label: DEFINITE after both σ(a) and the split s have been examined, or
  PARAMETER-DEPENDENT with the parameter (σ, s or both) named.

A restatement of the conditional status of a₀(z) (Node 1 alone) or a classification table without a
decided label is a non-gem.

## 6. Sub-questions (depth-first; each closed by the stated check, verdict recorded at the node)

Order: N1 → N2 → N3 → N4, then N5 → N6. If N1 returns NECESSARY, N2 is replaced by an immediate
report to the owner, since the tension would then bear on stated OI results, and N4 takes priority.

**N1. A0-STATUS.** Is a₀(z) = cH(z)/6 necessary given the results on `main`?
- *Check.* A link table for GR:470–512: each link with its support layer (kernel, exact algebra,
  paper derivation, named hypothesis, import 𝓘1–𝓘5 as G3-SCOPE defines them) and its source line.
- *Rule.* NECESSARY iff every link is derived from Main's foundation or a stated OI result without
  a named hypothesis or import. CONDITIONAL{list} iff at least one link is a named hypothesis or
  import, all listed. SCOPE-CONFLICT{pair} is added where a link uses a statement outside the scope
  another statement on `main` gives it (for example the de Sitter temperature off de Sitter against
  GR:56).

**N2. BTFR-z ATTRIBUTION.** Which links does the T2 outcome bear on?
- *Check.* Paper algebra on the T2 definition recorded in BTFR-z PREREG §7 and RESULT (difference of
  anchored offsets, common slope, asymptotic and forward-model predictions), varying one link at a
  time within the alternatives already on `main` or in the preserved records.
- *Rule.* A link is CANCELS if P_T2 is independent of it; BEARS if P_T2 changes with it; DATA-CHAIN
  if it sits in the inferred-mass or velocity chain (§A.24). The node's verdict states the BEARS set
  and the CANCELS set. It does not re-score the data and changes no BTFR-z label.

**N3. HIDDEN ASSUMPTIONS IN THE EPOCH EXTENSION.**
- *Check.* For instantaneous tracking of H(z), the temperature reading on a non-Killing horizon, and
  the epoch-independence of Q = M_Bc² and of the 1/6, find where each is stated or used (GR:56,
  GR:470, GR:512, GR:530, GR:536; G3-HOM §3.4; G3-OFFDS §6), and in the off-`main` BTFR-z records:
  PREREG §1 (:78, "the instantaneous Hubble horizon c/H(z)") and amendment 1 §1 ("evaluated with the
  instantaneous H(z)"). The instantaneous-tracking statement is therefore made only off `main`.
- *Rule.* Each is STATED, HIDDEN (used, not stated) or CONFLICTS (contradicted by another statement on
  `main`). Each alternative completion already present in the records (Hubble/de Sitter, Hayward–Kodama
  T_A, event horizon, a lagged response) is labelled ADMISSIBLE-FOR-TEST only if (i) a criterion
  stated on `main` or derived from it without the BTFR-z data fixes it, (ii) it carries a prediction
  beyond T2 (for example its a₀ at z = 0, or a w(z)), and (iii) it has no free parameter. Otherwise
  REJECTED-ADJUSTABLE (§A.29; BTFR-z amendment 1 already bars choosing a reading for its fit to T2).
  An admissible label adopts nothing (§A.50 item 6).

**N4. RAW DISCRIMINATOR FOR a₀(z).** Which observable would decide it? Candidates are in §7.
- *Rule.* DECIDING iff (i) it is raw/direct under §A.24, or its inference chain avoids both a
  ΛCDM-style pipeline and a gas scaling relation; (ii) OI as written differs from each member of
  that row's competitor set (fixed in advance in §7's "Competitors" column) by at least 2σ_O at the
  published precision of the cited data (the sensitivity rule of BTFR-z PREREG §7, reused, not
  redefined); (iii) the OI prediction follows from the radial
  law of GR §7.3 without a new premise. CONDITIONAL{missing map} if (iii) fails for want of a derived
  map (for example lensing, GR:530). NON-DECIDING if (ii) fails. NOT-SCORABLE-IN-CORPUS{source} if the
  needed measurement is not cited in the corpus (owner question OQ-1). The KMOS³D T2 sample is spent
  for selecting a reading; a deciding test needs an independent sample.
- *Closing check.* A per-candidate table, one row for each N4 candidate of §7, scored against clauses
  (i), (ii) and (iii) separately, with the check that decides each clause named in the row.

**N5. SHARED INPUTS WITH THE COUPLING GAP.**
- *Check.* List the open coupling inputs: the native stress/flux map (G3-CF), W1-0 under AW-EI-1, the
  reference data λ, T^ref, Λ_* (GRAV-PHYS G-REF; G3-CF), B_G (unit 2(b)), the response law 𝓘1
  (G3-SCOPE), and the off-de-Sitter functional, temperature and exchange law (G3-OFFDS §6).
- *Rule.* Each is SHARED with the a₀(z) chain (the same named input appears in both) or NOT-SHARED.
  An observational verdict on a₀(z) constrains a SHARED input only jointly with the other BEARS links
  of N2 and is recorded as an assumption-watch marker; it yields no standalone G3 verdict.

**N6. LE-C GRAVITATIONAL LEG.**
- *Check.* From LAT-EXP §1 item 3, §3 (the k = 1 + s split of C-DRIFT) and CHECKPOINT-S4:121 (keeping
  Gm²/(ħc) fixed under LE-C needs σ ∝ a², bounded by σ ≤ ln q, GR:98), determine whether "Gm²/(ħc) ∝ a²
  if the calibration applies at each epoch" fixes d ln(Gm²/ħc)/dt in terms of H with no free
  parameter. Both candidate free parameters are examined: an epoch-dependent σ(a) and the split s.
- *Rule.* DEFINITE{rate} only after both σ(a) and s are examined; otherwise PARAMETER-DEPENDENT{σ, s or
  both}. If DEFINITE, the comparison rule is fixed before any bound is read: EXCLUDED if the implied
  rate exceeds a published raw/direct bound on the variation by more than 2σ of that bound;
  CONSISTENT otherwise; inferred bounds (BBN, CMB) are reported separately and not used for the
  label. The bound needs a literature step (OQ-1), and the comparison needs a gravitational response
  (OQ-2). A verdict bears on the LE-C branch with per-epoch calibration only, not on OI's
  lattice–expansion relation in general.

**Axes (§A.23).** N1–N3 and N5 are consistency-axis work. An N6 label, or an N4 test on an
independent sample, is correctness-axis. The N2 attribution moves no axis and is not used to soften
the T2 exclusion of GR §7.3 as written.

## 7. Candidate observational discriminators (§A.24 class; OI-side status from the records)

| Observable | §A.24 class | Bears on | OI-side status | Competitors (fixed for N4 (ii)) | Node |
|---|---|---|---|---|---|
| High-z BTFR evolution (v_flat, M_B) | Inferred: model peak circular velocities with pressure-support correction; SED stellar masses; gas from a scaling relation (BTFR-z RESULT findings) | a₀(z) epoch scaling | Confronted; zero-point shift identical to naive ΛCDM halo scaling, so it separates OI from constant a₀ only | Constant a₀; naive ΛCDM halo scaling | N2, N4 |
| Resolved high-z rotation-curve shape and outer slope at fixed baryon profile (GR §7.3 test (i); Genzel et al.) | Line-of-sight velocities raw; the comparison needs baryon profiles and pressure support, so inferred at the circular-velocity level | Radial law and a₀(z) | Reported tension (GR:26, GR table §7.4) | Constant a₀; Newtonian baryons only | N4 |
| High-z radial-acceleration relation (transition acceleration, scatter) | Inferred (mass-to-light, gas) | a₀(z); one-parameter form against halo diversity | Not confronted | Constant a₀; naive ΛCDM halo scaling | N4 |
| Local RAR, g† at z = 0 | Inferred (mass-to-light); a₀ = cH₀/6 is a retrodiction | a₀(0) and the horizon reading (G3-HOM §3.4) | Within systematic under the Hubble reading | The T_A and event-horizon readings' a₀(0) | N3, N4 |
| Milky Way outer curve (Jiao et al.) | Inferred (Jeans modelling) | Radial law at z = 0 | In tension (GR §7.4) | Newtonian baryons only | N4 |
| Galaxy–galaxy lensing profiles against baryonic mass, by lens redshift | Deflection raw/direct; OI comparison needs a lensing map for the displacement, not derived (GR:530) | a₀(z) and the radial law | Not in corpus | GR with baryons only; constant a₀ | N4 |
| Wide-binary relative velocities at Newtonian accelerations below a₀ | Raw velocities and separations; the acceleration comparison is inferred (orbit and projection modelling); no ΛCDM pipeline | Radial law form; whether g_B includes an external field | Not in corpus; GR §7.3 states the law in g_B only | Newtonian gravity | N4 |
| Bullet Cluster lensing–gas offset | Inferred at the level of lensing peaks (mass reconstruction), with raw shear beneath; X-ray gas inferred | Displacement relaxation | Proposed account only; native map open (GR:530) | — | N3 |
| Cluster dynamics residual | Inferred (hydrostatic masses) | Radial law at cluster scale | Residual open (GR:528) | — | — |
| Dark-energy w(z), running ν | Inferred through a ΛCDM-style pipeline; raw beneath it: SN distance moduli, BAO angular scales | Type II reading; G3 reference data | Compatible with near-null and with ΛCDM (GR §7.4) | — | N5 |
| Variation of Gm_p²/(ħc) | Raw/direct for laboratory and solar-system timing bounds; inferred for BBN and CMB | LE-C with per-epoch calibration | Not examined (LAT-EXP gravitational leg) | No variation (LE-F) | N6 |
| Gravitational mass of Casimir and binding energy (F07; mass defect) | Casimir: not in corpus / unmeasured; mass defect measured inertially | C-REL; the difference clause of G3-a | A control shared with standard GR, not a discriminator | — | N5 |
| Gravitationally mediated entanglement; gravitational decoherence | Raw/direct (laboratory) | GR §6.2 completions (a)–(c) | OI selects no completion (GR:352), so no OI prediction | — | N5 |
| Cutoff-scale effects (LAT-EXP D2, D7) | Raw/direct | LE-C against LE-F | Magnitudes NOT-DETERMINED; Planck-suppressed | — | — |
| Horizon area theorem (GW250114) | Raw/direct | Classical area theorem | Shared with GR; the 1/4 coefficient needs an entropy measurement (GR:12) | — | — |

Rows marked "—" are recorded for completeness and get no node: their OI-side statement is either
undetermined or shared with standard gravity.

## 8. Evidence layers expected

Paper derivation and hand algebra [EA-here] for N1–N3, N5 and N6's first step; readings of records on
`main` and in the two preservation packages [P-rec]; literature already cited in the corpus [O]; published
measurements [E], each labelled raw/direct or inferred. No kernel check, enumeration or numerical forward
model is planned. Any numerical work (for example a forward model for an N4 candidate) needs its own
preregistration and owner approval.

## 9. Controls for any later computation (§A.21)

- N2, P_asym: constant a₀ gives P_T2 = 0; an epoch-independent multiplicative factor on a₀ cancels;
  P_asym for a₀ ∝ H(z) has the sign and value recorded in BTFR-z `results.json` (read, not recomputed
  from data).
- N2, P_vmax: no cancellation of a multiplicative factor is assumed. Controls are the C6 deep-MOND
  limit (P_vmax → P_asym) and the constant-a₀ null (P_vmax = 0 at equal a₀ in both bins).
- Any N4 forward model: BTFR-z controls C5 (E(z) values) and C6 (deep-MOND, Newtonian and Bessel
  limits), and a constant-a₀ injection that must return no shift.
- N6: the rate must vanish for LE-F and for a calibration not applied per epoch, and be invariant under
  unit rescaling (C-UNIT of LAT-EXP).

A verdict over a failed or vacuous control is void.

## 10. Stop rule and size

A single depth-first pass through N1–N6, a single writer, paper-only, one record of at most about 600
lines. No fixed point is claimed. Stop at the first of: every node closed; a node needs a new premise,
new data analysis or a numerical computation (SCOPE-STOP, reported with the node); N1–N4 all close as
non-gem. Then one independent non-author result review.

## 11. Exclusions

- Other lanes: H-ARCH, PUR, BORN-SEL and C-MENU (#914, #1059, #1216); no measurement, purity,
  probability or effect-family question.
- The owner's inactive list: finite-precision threshold calculations, restricted-access contextuality,
  uncalibrated quantum-dot candidates, suspended Bell mechanisms, general premise audits and
  verification-tool development.
- Re-running, re-scoring or extending the BTFR-z analysis, or selecting a horizon reading for its fit
  to T2.
- Adopting A-KH, the event-horizon or T_A readings, a lagged response, B_G or any coupling (§A.50
  item 6); new derivation attempts of the native coupling along routes already closed (§2); Q-P3 (its
  own planning-only lane); the Mannheim comparison of #873's body.
- Manuscript corrections. GR:516 still states the BTFR-evolution tension "is not yet statistically
  quantified"; that correction is the owner's decision on the BTFR-z record (§A.25, §A.27). The book
  status surface the BTFR-z RESULT flagged (`book/ch09-universality.md`:150) reads "normalization
  comparison open" at D (line 151), so it agrees with GR:547.

## 12. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| BTFR-z record, `prep/sci-preservation-20261205` at `c81224353450e9af6db9636a54712723e0ecddeb` | §2, §3, N2, N4, controls | Support off `main` until its preservation lands; the plan uses its stated results only |
| G3-OFFDS and G3 units 1, 2(a), 2(b), `prep/gravity-preservation-20261205` at `54a5add3e134cf70d087b7783132a5494816a408` | §2, N3, N5 | As above |
| G3-SCOPE REPORT and PLAN at `31c181ff` (`research/g3-scope-873-20261130`) | §2, §3 (𝓘 classes), N1 | Support off `main`; accepted by the owner at #873 c.7282169876 |
| Owner decisions #914 c.7434606745, #873 c.7282169876 | Authority; accepted results | Provenance |

Execution needs records that cite these to land first, or to cite them as provenance only.

## 13. Owner questions

- **OQ-1.** N4 and N6 need published measurements not cited in the corpus (wide binaries,
  galaxy–galaxy lensing, bounds on the variation of G). Is a literature step authorized for them, or do
  those rows stay NOT-SCORABLE-IN-CORPUS?
- **OQ-2.** LAT-EXP blocked its gravitational leg because testing the epoch dependence of Gm²/(ħc)
  compares a gravitational timescale with a non-gravitational one and so needs a gravitational response
  law (CHECKPOINT-S4:122; #873 c.7288015351, OQ-1 (a)). N6 needs the same response. Is N6 within this
  lane on that basis?
- **OQ-3.** Should execution wait for the two preservation packages to land?

Execution needs a separate owner approval.
