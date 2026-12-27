# No-cloning and state discrimination: what the corpus already has (prior-art map for COPY-1 and DIST-1)

Read at `main` `2f8544bbd`. Search (§A.19): `git grep` over `papers/`, `book/` and `verification/` for clon, broadcast, Helstrom, trace distance, Holevo, discriminat and distinguish (the last two filtered by hand, since they occur in 1,100 files in unrelated senses), then the records below read at their result sections; #1210 and its comments; the frozen QPHEN Phase 1 files (#1219, `4c7f3f86`, off `main`, provenance only); the cycle's lane plans. Planning only; nothing here is new evidence, and every reading marked "reading" is to be checked in the unit that uses it.

Layers: **K** kernel-checked; **E** exact algebra or exhaustive finite computation; **P** paper derivation (review status stated); **F** frozen off-`main` record; **L** external literature (abstract-level until read in full before freeze).

## 1. Framework statements

| Statement | Where | Layer |
|-|-|-|
| No statement of no-cloning, no-broadcasting, Helstrom's bound or a discrimination limit for OI exists in `papers/` or `book/`. | search above | — |
| Distinguishability enters only as a non-Markovianity witness: ancilla-assisted distinguishability for CP-indivisibility; trace-distance increase certifies failure of P-divisibility. | Main §3.2 (line 354); Complexity §8.7 (line 500); glossary "Information backflow" | P |
| Holevo bound named as a refinement candidate, not derived. | Structure line 985 | statement |
| Spekkens' toy theory is cited as precedent: an epistemic restriction alone reproduces complementarity and no-cloning but not Bell violation; "restricted access does not by itself single out quantum theory". | `book/appendix-c-objections.md` line 214 | statement |

## 2. Copying mechanisms (established, finite carriers)

All in SM §4.1.2–§4.1.3, conditional on ledger items (viii), (x), (xiii); compiled by the records' recipe, not by CI.

- **Existence and capacity.** `rec_char`, `rec_char_necessary` (a bijection records f iff Σ_c ⌈|P_V| m_c/|A|⌉ ≤ |V|; sufficiency witness arbitrary, not local). `ready_copy_iff`: a ready reader copies a holder without changing it iff |V| ≤ |W| (some bijection). `unready_reader_no_record`. K.
- **Native copies under the selected rule.** `ring_copy_cur` (holder and rest both determine a current value; ring, L even, q odd); `ring_window_fwd`/`_bwd` (holder determines a full pair over L − 1 consecutive times); `torus_copy_three` (torus, q | 2d − 1, L ≥ 5: with every site other than the holder i and its neighbour j fixed, the holder {i} and the sites other than i each determine j's full initial pair at t = 3). K.
- **Copies need readiness.** `no_copy_unready`: with holder, target and environment free, no nonconstant quantity is determined by both holder and rest after any surjective update. `retained_copies_cost`, `cone_budget`: k retained copies of n bits cost departure kn log 2; readiness in a cone costs |R| log|Q|. K.
- **Reading (to be checked in COPY-1).** `torus_copy_three` is a record-level broadcast of every law on j's pair: two disjoint parts each determine the pair, so any test on the original factors through a decoder of either part. On that reading, the native single-site theory in arm A (substratum plus the fixed rest SM supplies) is universally broadcastable, and no-cloning of operational states does not arise there. The corpus does not state this.
- **Open.** Physical sourcing of the fixed rest (L1, Q-CON, executing under the owner's decision of 2026-12-06); copies of multi-site regions under the selected rule.

## 3. Readiness class and the symplectic structure

- **Fixed rest fixes conflicting pairs.** L2's T1 (plan BORN-W6-SYMP, exact check at q ∈ {3, 5}, rings L ≤ 5; executing): a fixed-rest preparation with a fixed site has a readable pair (c_j at t = 0, p_j at t = P − 1) with nonzero symplectic pairing, so SM's preparations violate classical complementarity. E (plan-level), P.
- **Weyl commutation over F₂.** `W_commute_iff`, `isotropic_iff_commute` (`OIBridge/WeylTwirl.lean`): Weyl operators commute iff the symplectic form vanishes. K, at q = 2 only.
- **QPHEN Phase 1 (frozen r7c, F).** M3 / SA-1(c): "half-known ready cells", a meter's ready law uniform on a line {ℓ = k} of its plane (a Lagrangian coset), posited, carried as a QM-only hypothesis under test. Q4-P20: in the affine-symplectic class, with an SA-1(c) meter every location-preserving coupling that records readably acts on its silent branch (null-result invasiveness, M16); Q4-D8: with a sharp meter the kick is a known displacement. T8: construction B with SA-1(c) is "a macrorealist-per-se, invasive, epistemically restricted model". Q4-O9 (owner, c.6742225689, c.6742554738): can OI derive a null-result disturbance principle independently of QM, without SA-1(c); "predictable, correctable kick" versus "irreducible disturbance". Open.
- **Isotropy of the determined functionals (on `main`, P).** apparatus-1 Lemma 3 (`verification/programmes/oi-qm/reconstruction/apparatus-1-20261107/DESIGN.md` §4.3, "isotropy of the observer's knowledge", over F₂ for SA-1's half-known ready cells), reused in mechanism-1 Corollary S and minacc-1 node 1 (s2); SA-1 itself is stated in the same record. Its proof is C1's argument; C1 extends it to odd q and to disjoint copies. Symplecticity of the native step: AW-MR5 (measurement-record-formation preregistration). MR-star S-L7 (proved, conditional on the declared access): single-time current-slice readouts are isotropic for the symplectic form, while both slices of a site, or one site at consecutive ticks, are conjugate.
- **Reading.** SA-1(c) is the single-site case of an isotropic ready law (fixed functionals spanning an isotropic subspace). No corpus record relates SA-1(c) to broadcasting or cloning.

## 4. Distinguishability and discrimination

| Item | Where | Layer, status |
|-|-|-|
| Node 0: the Beltrametti–Bugajski model, a classical incomplete-access member (Markov kernels on an unrestricted carrier), reproduces every single-system quantum prepare–transform–measure statistic exactly, with non-additive count. Hence no operational single-system condition on the closed list separates quantum from classical incomplete access; separating conditions are model-level and open at justification. Verdict: inconclusive. | `verification/audits/foundations/aop-qdist-1641-20261130/REPORT.md` §1, §5; PRESERVATION | P, independently accepted (#1665 c.7432013078) |
| Holevo bound and accessible information as comparators; z-measurement values on the qubit sets. | `aop-count-1641-20261129/REPORT.md` line 44 | P, comparator only |
| Complementarity benchmark D² + V² = 1 for pure markers (Helstrom), Englert's D² + V² ≤ 1; "an overlap assigned to marker vectors, or a partial overlap of two classical conditional distributions, is not evidence"; "a complementarity match is a consistency requirement, not a witness". | `reconstruction/measurement-record-formation/preregistration.md` lines 229–239 | P, frozen protocol text |
| MR-star amendment, B-T1 marker readout ("This equals Helstrom's value"): a supplied quantum benchmark. | measurement-record-formation amendments | comparator only |
| Englert's bound unevaluated for any OI model; the fixture pair (V, D) = (2√2/3, 1) is classical read discrimination with energy contrast. | `two-path-interference-914-20261202/2-DECOHERENCE-RESULT.md`; DS prior-art map §1.4 | P, open |
| Trace distance and Helstrom gaps as calibration metrics for supplied qubit models (common-interface threshold, composing interface, carrier replacement, spectrality). | `reconstruction/` records of 2026-12-03/04; `physical-state-operation-compatibility/spectrality.md` | P/E; supplied quantum objects, not native |

Nothing in the corpus derives a discrimination limit from the native observer interface.

## 5. Lane results that bear on both targets

- **L5 (PREP-SHAPE-1060, executed, UNDECIDED).** P-1: finite carrier and fixed prior give a polytope even with a continuous procedure parameter; P-4: a curved hull from OI procedure families needs an unbounded carrier. The discrimination analogue (a polygonal versus curved error region) is not treated.
- **L2 (DQ, executing).** Whether every HM-consistent Hilbert model of the fixed-rest counting laws has commuting readouts on its support. A `classical-only` outcome would imply that those Hilbert models broadcast every family; COPY-1 and DIST-1 do not need a Hilbert model and do not target DQ.
- **L1 (Q-CON, executing).** Pair readiness under periodic constraint laws; its linear recording criterion (rank form) is reused below. Its readiness notion is pair readiness, which is non-isotropic by construction.
- **L3, L4, DS-1.** L3 supplies the only non-additive candidate rule (R_q, MS3 flag); DS-1's torsion argument and DIST-1's lemma both use additivity, so both lapse together outside the additive fragment.

## 6. Epistemically restricted classical models and quantitative separators (L)

- Classical no-cloning of distributions holds (Daffertshofer, Plastino and Plastino 2002) while copying of configurations broadcasts every law. Only no-broadcasting is a nonclassicality marker (Barnum, Caves, Fuchs, Jozsa and Schumacher 1996: a family of quantum states is broadcastable iff it commutes; Barnum, Barrett, Leifer and Wilce 2007: universal broadcasting iff the state space is a simplex).
- Spekkens 2007 toy theory: no-cloning and no-broadcasting hold; overlaps are discrete. Spekkens 2016 (quasi-quantization) and Catani and Browne 2017: classical complementarity reproduces the odd-dimensional stabilizer subtheory. Bartlett, Rudolph and Spekkens 2012: Liouville mechanics with an epistemic restriction reproduces Gaussian quantum mechanics, continuous overlaps included.
- Quantitative separators that these models do not reach: Helstrom's bound ½(1 + √(1 − s)) for pure states of overlap s, whose optimal test is outside the stabilizer or Gaussian operations (for coherent states the Gaussian-operation limit is strictly below Helstrom: Takeoka and Sasaki 2008); the curved two-error boundary √(α(1 − β)) + √(β(1 − α)) = √s for a pure pair; continuous information–disturbance trade-offs (Fuchs and Peres 1996); state-dependent optimal cloning fidelity as a continuous function of overlap (Bruss et al. 1998). Incompatibility is equivalent to a discrimination advantage with post-measurement information (Skrzypczyk, Šupić and Cavalcanti 2019; Carmeli, Heinosaari and Toigo 2019).
- Exact check (sanity arithmetic): two stabilizer-type epistemic states at q = 3 with one common ontic point out of three have optimal equal-prior success 1 − 1/6 ≈ 0.833 in the toy model, against Helstrom ½(1 + √(2/3)) ≈ 0.908 for the quantum pair of overlap 1/3.

## 7. Status by target, and QPHEN placement

| Target | Established | Blocked or open | QPHEN home (#1210) |
|-|-|-|-|
| Copy distinguishable classical records | Yes, natively, from supplied pair readiness (§2), K | Sourcing of readiness (L1) | QX-4 apparatus layer |
| No-broadcasting of arbitrary operational states | No; on the §2 reading arm A broadcasts every single-site law | Whether any native readiness class obstructs broadcasting; SA-1(c)'s consequence for copying | QX-4 (M3, M16, Q4-O9) |
| Quantitative distinguishability structure | No | Native limit formula; whether any native class leaves the polygonal (classical-overlap) shape | QX-0 (D in Englert), QX-2, QX-4 (incompatibility) |
| Helstrom with continuous overlap | No; Node 0 shows a value match is not evidence | Needs non-uniform native laws (outside the additive coset class) | none; owner question below |

QPHEN has no row for cloning or discrimination. Both are proposed as witnesses inside QX-4 (disturbance and incompatibility) and QX-0/QX-2 (the D of complementarity), sharing QPHEN's construction, not as new rows. Whether to record them as sub-rows of QX-4 is an owner decision.
