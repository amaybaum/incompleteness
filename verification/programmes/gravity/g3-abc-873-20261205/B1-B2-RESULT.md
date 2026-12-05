# G3-B unit 1: B1 in every class, B2 on C-Q2R (#873)

**Status.** rev3, WIP / UNVERIFIED, for independent review. rev1 answered the independent review of rev0 at `58879bcb` (REVISE: blocking findings 1–2, nits 3–9). rev2 answered the confirmation review of rev1 at `5c287379` (REVISE: blocking N1, nits N2–N3). rev3 answers the confirmation review of rev2 at `493db2f6` (REVISE: blocking N4). Paper-only: source reading and derivation on paper [EA-here]. No computation, no Lean, no manuscript change, no premise adopted. Nothing here is established (§A.46 item 1).

**Goal link (§A.47).** #873, G3-B: decides which geometric quantities OI defines natively in each class, and whether the C-Q2R candidate of G3-A yields G3-CF's local stress/flux map. It does not decide B3, a coupling law, G3-C or any observable.

**Records.** `PLAN.md` rev4, `STAGE0.md`, `A1-RESULT.md`, `A2-i-iv-RESULT.md`, `A2-ii-iii-RESULT.md`, `A2v-A3-RESULT.md` and `CRITERIA-REV1.md` in `verification/programmes/gravity/g3-abc-873-20261205/` at `2007bf651792f3be26411b7cef6a2e40671e39b8` (research branch, all accepted). Sources are read on `main` at `63a7fc6320259a74d290446ee329805c30d468a2` (= D); line numbers are at D. Short names: NE = `verification/programmes/substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md`; LX = `verification/programmes/gravity/lat-exp-873-20261130/VERDICT-S5.md`; G3-CF = `verification/programmes/gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md`; U1B = `verification/audits/foundations/unify-1b-20261126/UNIFY-1B.md`.

**Scope.** C-Q2R is a comparative model, not OI's selected update (PLAN §2). Every C-Q2R statement below is a result for that model only.

***

## 1. B1: geometric quantities defined on `main`

| Quantity | Source | Class | Per class |
| --- | --- | --- | --- |
| Coupling graph G_φ and its causal cone: influence advances at most one graph edge per update | Main:370; Main:786 | Native, relative to site factorization (viii). Criteria built only from the shape, the dynamics in coordinates and an invariant law cannot single out an identification; selection by other data is open (Main:372) | Nearest-neighbour graph in C-LIN, C-RND and C-Q2R (§1.1). C-EMG inherits the dynamical causal separation of visible regions (Main:666) |
| State-class graph G_φ^K: one-step dependences occurring at states of K | Main:370 | Native | C-LIN: G_φ^K = G_φ for every non-empty K (linear update, Main:370). C-Q2R: depends on K (§1.2). C-RND: outside (vii); not examined |
| Graph distance; Euclidean reach of 1/‖n̂‖₁ lattice spacings per update | Main:370, :428 | Native in sites and updates, given (viii) and the simple-cubic reference graph (x) | All lattice classes |
| Site count to physical distance or volume | LX:74 (Q-L1 UNDECIDED), LX:127 (C-DRIFT), LX:130 (metric functional) | Dependent on unowned LAT-EXP inputs | All classes |
| Clock rate set by the update | U1B:7; Main:760 (Δt as the update step); Main:428; LX:127; `verification/audits/foundations/gr-projection-1602-20261202/RESULT.md:51`; `verification/audits/foundations/unify-capacity-20261128/PRESERVATION.md:9` | Update count and ordering: native. Duration per update and which speed is the physical c: not derived (Main:428); C-DRIFT's split between lengths and times is unowned. Lapse and calibrated clocks: supplied. Native state-to-lapse map: none on `main` | All classes. A source-conditioned clock-rate map is B3's target |
| Partition boundary | Main:50, :86-92; Main:302, :306; Main:762 | The partition is supplied with the observer's specification (Main:92), its selection conditional on (EM) (Main:762). Given a partition, ∂±R and the factorization of cross-blocks through them are native | Main:302's rank bound is for the linear q = 2 update; Main:306's support form covers every nearest-neighbour bijection, so C-LIN, C-RND and C-Q2R |
| Bare dispersion and long-wavelength wave speed (1/√3 per update for SM §4.1's isotropic lift) | Main:428; LX:162 (M3); NE:102 | Native given the real lift; which cone is physical is not derived (Main:428) | C-LIN: state-independent (M3). C-RND: no M3. C-Q2R: no linear (tangent) dispersion relation is defined natively; the binary alphabet supplies no tangent dynamics (NE:102) |
| Emergent geometry G(x), metric, rest frame | SM:144 (curvature step open); SM:681; Main:680 (conditional lemma) | Metric: dependent on the unowned metric functional (LX:130). Rest frame: conditional | Chiefly C-EMG |

**M3 for C-LIN (PLAN §5).** Under A5 the dispersion of free excitations does not depend on the background state, so a state-dependent scale can live only in the emergent interacting sector (LX:162; `lat-exp-873-20261130/CHECKPOINT-S4b.md:43`). With Main:370's G_φ^K = G_φ, neither the bare dispersion nor the one-step graph of C-LIN depends on the state. Its emergent sector belongs to C-EMG.

### 1.1 Equality with the nearest-neighbour graph

Main:426 gives only that every edge of G_φ is a nearest-neighbour edge. Equality needs each neighbour to be read at some state:
- **C-LIN:** x'_i = α Σ_{j∼i} x_j − p_i with α a unit mod q, so changing x_j by 1 changes the output by α ≠ 0.
- **C-RND:** x' = G(S x̂) − p with G(s) = ⌊(s+1)/3⌋ (SM:298; `A2-ii-iii-RESULT.md`, Object). G(s + 3) = G(s) + 1, so at a state with x̂_j = 0 and q ≥ 4, raising x_j to 3 changes the output by 1.
- **C-Q2R:** zero-field states exist for d = 2, 3, L ≥ 3 (§1.2).

### 1.2 The one-step graph of C-Q2R [EA-here]

The output at i is (b_i, a_i f_i(b)), with f_i(b) = 1 − 2[S_i(b) = 0] (NE:45); it reads a neighbour j only through f_i, and changing b_j moves S_i(b) by ±2. As a directed relation, i's output reads j at state s iff S_i(b) = 0 or S_i(b) = 2b_j, so i's output reads no neighbour iff |S_i(b)| ≥ 4. Main:370 symmetrizes this relation for the graph.
- **Local dependence on the density.** Since |a_i| = 1, |S_i(b)| = |ρ_i(a, b)|. At every state, i's output reads a neighbour iff |ρ_i| ≤ 2: the reading set at a site is fixed by the candidate's own density there.
- **Shell dependence.** Energy shells are invariant classes. E = ±2dN forces |ρ_i| = 2d ≥ 4 at every site, so G_φ^K is empty on both extreme shells. A state with some S_i(b) = 0 has |ρ_i| = 0, so it lies on an interior shell, and that shell's graph has every edge at i. So shell ↦ G_φ^K is a nonconstant function of E. The reviewer's exhaustive check (d = 2, L = 3 and 4) found G_φ^K full on every interior shell; that is not proved here in general.
- **Invariance under the flip [EA-here].** Let T(a, b) = (−a, b) and T′(a, b) = (a, −b). T sends E to −E (NE:71), and F∘T = T′∘F, F∘T′ = T∘F (`A2-i-iv-RESULT.md`, K-C1). So F^t(TX) is T F^t X or T′ F^t X.
  - T leaves b unchanged.
  - T′ negates b, and with it every S_i(b) and every b_j jointly. That preserves each condition "S_i(b) = 0 or S_i(b) = 2b_j".
  - So the directed reading relation at each step is unchanged, and the sequence of one-step graphs along the trajectory of TX is that of X.

  A response built from these graphs, at one step or over many, therefore takes the same value at X and at TX, while E changes sign. No such response can satisfy a ΔE-proportional law that holds on both members of each flip pair. T sends a background near one extreme shell to one near the opposite extreme, so a law restricted to one background sector is not excluded.

## 2. Gate: G3-B rule 1 per class

| Class | G3-A label (original and rev1) | G3-B |
| --- | --- | --- |
| C-LIN | OPEN (`A2-i-iv-RESULT.md` §3; `A2v-A3-RESULT.md` §2) | **BLOCKED-BY-A** (rule 1, label 6), with M3 recorded (§1) |
| C-RND | OPEN (`A2-ii-iii-RESULT.md`, A2(ii) and A2(iii) labels; `A2v-A3-RESULT.md` §2) | **BLOCKED-BY-A** (rule 1, label 6) |
| C-EMG | OPEN (`A2v-A3-RESULT.md` §1) | **BLOCKED-BY-A** (rule 1, label 6) |
| C-Q2R | PARTIAL-E; PARTIAL-E rev1 [SEL record: basis {E}, complete for degree ≤ 2 multilinear totals] (`CRITERIA-REV1.md` §2) | Label 4: rule 1 does not match. B2 below |

## 3. B2 on C-Q2R: does the bond total yield G3-CF's map?

**Target.** G3-CF:47-49: a native local stress or flux map for one complete pair of localized configurations from the same (S, φ), giving responses on a common test metric, reproducing the pair's relative energy, and accounting for momentum and energy transfer at interfaces. G3-CF grants continuum geometry and a physically normalized scalar energy; GR:438 and GR:659 place the native map in G3.

| Component | C-Q2R, from the bond total | Support |
| --- | --- | --- |
| Local energy density | Yes: ρ_i = −a_i S_i(b) | NE:49-53 |
| Energy flux across every local cut | Yes, exactly: ρ_i∘F − ρ_i = −Σ_{j∼i} J_ij, J_ij = b_i w_j − w_i b_j, antisymmetric, \|J_ij\| ≤ 2; the flux across ∂V is the sum over crossing edges, with no error term | NE:55; A2(iv) E-c. G3-CF:11's scalar energy fixes no flux across arbitrary cuts |
| Relative energy of a pair | Differences E(X) − E(X₀), with λN constant and μ, including its sign, unfixed (K-C1) | `A2-i-iv-RESULT.md` §2 |
| Momentum density; stress as the flux of a conserved momentum | Not supplied at degree ≤ 2 (Lemma B2-P). The total energy current Σ_i J_{i,i+e_k} is the natural reflection-odd candidate of higher degree; its conservation is not examined | NE:104. GR:438's boundary-deformation stress is a different notion |
| Uniqueness of the local pair (ρ, J) | Not fixed by E: site- and bond-based densities (NE:55), spatial coboundaries (ENERGY-INV `PLAN.md:48`) and divergence-free edge fields change the flux across a cut and leave E unchanged | Lattice analogue of G3-CF:49's (∂∂ − η□)f freedom |

The common test metric is granted in G3-CF's comparison; in this plan it cannot be supplied (PLAN §3 item 4), so a metric response is not a B2 step.

**Lemma B2-P [EA-here].** Let R be a reflection of the torus (ℤ/L)^d, d = 2, 3, L ≥ 3, site-centred (x_k ↦ −x_k) or bond-centred (x_k ↦ 1 − x_k), acting by relabelling sites. R preserves the neighbour multiset, so F∘R = R∘F and E∘R = E. If P is a real F-conserved multilinear total of degree ≤ 2 with P∘R = −P, then P = c + μE by NE:82, so P∘R = P and P = 0. NE:104 already excludes distinct nonconstant quadratic conserved totals as charges; B2-P adds that E is reflection-even, so no reflection-odd total, which a momentum component must be, survives at degree ≤ 2. Scope: φ = F only.

**B2 answer.** The bond total yields the energy row natively and exactly from the same rule: a local density and its flux across every cut, by A2(iv)'s exact local conservation. It does not yield G3-CF's map. The shortfalls are momentum and stress as momentum flux (absent at degree ≤ 2, open beyond) and the non-unique local pair (ρ, J). By the carry clause (`CRITERIA-REV1.md` §1), the E-g failure is carried into this conclusion, with the SEL record [basis {E}, complete for degree ≤ 2 multilinear totals], undischarged.

## 4. B3 on C-Q2R: no source of structures or clocks

STAGE0 §5 and §8 attach the dependency on #1597 to C-RND only, and #1597 does not concern Q2R. No track is scheduled to produce Q2R structures or clocks, and PLAN §1.3 forbids building them here. No Q2R structure or clock record is on `main` (§8). B3 on C-Q2R therefore has no input source. Under PLAN §8 this is a stop on that sub-question, reported to the owner as a gap under §A.47 item 4, with #873 as its accountable Issue.

## 5. C-Q2R G3-B label: unresolved, owner questions on reading rules 3–5

§1.2 gives native dependences of B1 quantities on E: the one-step reading set at a site, set by |ρ_i|, and the shell graph, nonconstant in E. Two readings of PLAN §5's rules exist. This unit selects neither, because the text was read after these facts were known (STAGE0 §6). The reading is put to the owner.

- **R1.** Rules 3–5 classify the dependence B3 asks for: "whether the local candidate energy, or a structure carrying it, changes the clock rate or the effective propagation speed in its neighbourhood". Rule 3 refers to B3's check ("The weak-field result is compared … against an attractive sign, a monopole proportional to the total ΔE, and universality"), and rule 4 requires "a derived local law". On this reading §1.2's facts do not engage rules 3–5. The site dependence is on-site, not in the neighbourhood of a localized source. The shell dependence is a property of a whole invariant class. A one-step graph becomes a speed only through a multi-step cone and LAT-EXP's unowned calibration. The walk is then: rules 1, 2 no (G3-A label 4; not every route examined needs a premise or import); 3–5 no; 6 no proof; **7. OPEN**, with B3 lacking an input source (§4).
- **R2.** Any native dependence of a B1 quantity on E engages the rules, with §1.2's graph dependence taken as the response to be checked.
  - No graph-based response can satisfy a ΔE-proportional law that holds on both members of each flip pair.
  - A sector-restricted law is not excluded.
  - The attractive sign relative to E is undefined while μ's sign is unfixed (K-C1).

  - **R2-F (the check covers flip pairs).** Rules 1 and 2 do not match, as under R1. Rule 3 matches: **3. WRONG-FORM** [monopole: no ΔE-proportional law holds on both members of each flip pair].
  - **R2-S (the check does not cover flip pairs).** Rules 1 and 2 do not match. Rule 3 does not match, because no failure is shown within one sector. Rule 4 does not match: there is no derived local law and no weak-field check. Rule 5 is walked below. Rule 6 cannot match, since under R2 a dependence exists.
    - *Rule 5.* It matches when "a dependence exists, but its coefficient or sign needs an unowned input, named". Within one sector, a law relating the graph dependence to ΔE would need at least these inputs; the list is not shown to be complete:
      - the conversion from sites per update to a speed, which is LAT-EXP's unowned calibration (C-DRIFT, the metric functional; LX:127, :130);
      - which cone, graph or wave, is the physical light cone, not derived (Main:428; AW-B5);
      - μ's sign, unfixed by K-C1, which fixes the direction relative to physical energy. Near E = −2dN the graph gains edges as E rises; near +2dN it gains them as E falls.
    - *Against rule 5.* The dependence is a threshold, not a magnitude:
      - per state, an indicator of |ρ_i| ≤ 2 for the site-based density (with another choice of (ρ, J), AW-B3, this restatement changes; the shell dependence below does not depend on that choice);
      - per shell, empty at the two extremes and, on the shells examined by the reviewer's check (not proved here in general), full elsewhere.

      It carries no coefficient for a calibration to fix.
    - *Outcome.* Whether a threshold dependence has a coefficient or sign in rule 5's sense is itself a reading. If it does: **5. FORM-ONLY** [LAT-EXP sites-per-update calibration (C-DRIFT; metric functional); the physical light cone (AW-B5); μ's sign (K-C1); list not shown complete]. If it does not: rules 3–6 do not match, and the outcome is **7. OPEN**.

  A FORM-ONLY entry that relies on a conversion odd under a → −a is not made: such a conversion would have to depend on the state, and none is on `main`.

**Owner questions.**
- (i) R1 or R2.
- (ii) Under R2, whether the check covers flip pairs.
- (iii) Under R2-S, whether a threshold dependence has a coefficient or sign in rule 5's sense.

Consequence: PLAN §5 runs G3-C only if some class reaches G3-B label 4 or 5. Among the outcomes above, only R2-S with (iii) answered yes (FORM-ONLY) would let G3-C open on C-Q2R. With every other class BLOCKED-BY-A, it is the only route to G3-C in this unit.

Owner context, quoted as context and not as support (`amaybaum`, instruction to the coordinating session, 2026-12-05): "This rules out a signed gravitational response constructed solely from that pattern across both sectors. It does not rule out gravitational coupling through other physical quantities or within an independently justified physical sector."

**Recorded label, C-Q2R: unresolved pending the owner's answers to (i)–(iii).** It is not OPEN by default, and no G3-C gating decision is taken on it until then. The complete outcomes are:

| Reading | Outcome |
| --- | --- |
| R1 | 7. OPEN |
| R2-F | 3. WRONG-FORM |
| R2-S, (iii) yes | 5. FORM-ONLY |
| R2-S, (iii) no | 7. OPEN |

Every outcome carries the E-g failure and the SEL record [basis {E}, complete for degree ≤ 2 multilinear totals], undischarged. On R1 and on R2-S with (iii) no, OPEN also has B3 lacking an input source (§4). Each is a result for the comparative model only.

## 6. Controls and checks

| Check | Result |
| --- | --- |
| PLAN §3 items 1–9 | None used; item 4 is named where a metric response would need it |
| Premises | None adopted. No branch, lift or polarization used |
| K-REL-C, K-BIND, K-LOC | Not engaged: no coupling law is formed |
| K-C1, K-C2 | Inherited from A2(iv); the flip T of K-C1 drives §1.2's flip invariance |
| STAGE0 §6 | No criterion, candidate or G3-A label is revisited; the rule reading goes to the owner |

## 7. Assumption-watch

- **AW-B1.** Every graph quantity is relative to site factorization (viii), which the stated criteria cannot select (Main:372).
- **AW-B2.** G_φ^K is a one-step graph; for non-invariant K it is not a cone over many steps.
- **AW-B3.** A local flux map needs a rule fixing (ρ, J) beyond the total; E-c and E-e do not fix it. This applies to any class.
- **AW-B4.** Reflection-oddness is necessary for a momentum, not sufficient. On even tori E₁ − E₂ is conserved by F² and odd under the bond-centred reflection, yet it is not a momentum. Quasi-momentum from translations is a phase, not a real total. B2-P covers degree ≤ 2 and φ = F only.
- **AW-B5.** Which cone, graph or wave, is the physical light cone is not derived (Main:428). B3's "propagation speed" must name its cone.
- **AW-B6.** On C-Q2R, a response built from dependence graphs takes the same value at X and TX while E changes sign (§1.2). No such response satisfies a ΔE-proportional law on both members of each flip pair. A law restricted to one background sector, or coupling through other quantities, is not excluded, and the sign relative to E is undefined while μ's sign is unfixed (K-C1).
- **AW-B7.** C-Q2R's physical realization stopped at source admission (`verification/programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:29`).

## 8. Search and trace

- **Corpus search (§A.19)** on `main` for native stress or flux maps, clock-rate maps and #1597 results. GR:342, :354, :438 and :659, the book's ch07, ch18 and ch19 mirrors, U1B and G3-CF place the native map in G3. No #1597 result is on `main`.
- **Q2R hits on `main`, with dispositions.**
  - NL-ENERGY (NE and its plan, audit, controls and reviews): the rule, the invariant and the balance law. No structures or clocks.
  - Q2R-ENERGY-TRANSFER: its two launches are nominal configurations stopped at source admission.
  - MAINTAINED-LINEARITY `RESULT.md:21`: the current supplies no carrier that stores and moves a label.
  - EMERGENT-LIN `EL-RESULT.md:6`, `:223`: Q2R is not added.
  - BS-NL `BS-REVIEW.md:220`, OBSERVER-DOMAIN-PRESERVATION `PRESERVATION.md:27` and its review evidence, and the sourcing-criteria audit (`RESULT.md:748`, `STAGE2-RESULT.md:516`, `STAGE2-INVENTORY.md:413`): citations and status only.
  - The portfolio review's cantilever records: external apparatus, not Q2R structures.
  - None supplies a Q2R structure, clock, native stress map or source-conditioned clock-rate map. Novelty relative to the cellular-automaton literature is not assessed.
- **Off-`main` references (§A.42 item 8).** The seven records at `2007bf65` support the gates and the C-Q2R candidate. They are support off `main` until the directory lands. The review at `58879bcb` is provenance.
- **Productivity (PLAN §8).**
  - §1.2's invariance under the flip is a fact beyond restatement. It excludes, for graph-based B3 candidates on C-Q2R, any ΔE-proportional law holding on both members of each flip pair, and no more: NEW at that strength, subject to review.
  - §1.2's shell dependence: ELABORATING (Main:370 applied to C-Q2R).
  - Lemma B2-P: ELABORATING (adds E's reflection-evenness to NE:82 and NE:104).
