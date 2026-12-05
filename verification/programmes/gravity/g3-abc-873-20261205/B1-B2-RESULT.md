# G3-B unit 1: B1 in every class, B2 on C-Q2R (#873)

**Status.** WIP / UNVERIFIED, for independent review. Paper-only: source reading and derivation on paper [EA-here]. No computation, no Lean, no manuscript change, no premise adopted. Nothing here is established (§A.46 item 1).

**Goal link (§A.47).** #873, G3-B: decides which geometric quantities OI defines natively in each class, and whether the C-Q2R candidate of G3-A yields G3-CF's local stress/flux map. It does not decide B3, a coupling law, G3-C or any observable.

**Records.** `PLAN.md` rev4, `STAGE0.md`, `A1-RESULT.md`, `A2-i-iv-RESULT.md`, `A2-ii-iii-RESULT.md`, `A2v-A3-RESULT.md` and `CRITERIA-REV1.md` in `verification/programmes/gravity/g3-abc-873-20261205/` at `2007bf651792f3be26411b7cef6a2e40671e39b8` (research branch, all accepted). Sources are read on `main` at `63a7fc6320259a74d290446ee329805c30d468a2` (= D); line numbers are at D. Short names: NE = `verification/programmes/substratum/nl-energy-1049-20261201/NE-PAPER-RESULT.md`; LX = `verification/programmes/gravity/lat-exp-873-20261130/VERDICT-S5.md`; G3-CF = `verification/programmes/gravity/drafts/g3-coupling-feasibility-20261118/G3-COUPLING-FEASIBILITY.md`; U1B = `verification/audits/foundations/unify-1b-20261126/UNIFY-1B.md`.

**Scope.** C-Q2R is a comparative model, not OI's selected update (PLAN §2). Every C-Q2R statement below is a result for that model only.

***

## 1. B1: geometric quantities defined on `main`

| Quantity | Source | Class | Per class |
| --- | --- | --- | --- |
| Coupling graph G_φ and its causal cone: influence advances at most one graph edge per update | Main:370; Main:786 | Native, relative to site factorization (viii), which no stated criterion selects (Main:740) | C-LIN, C-RND, C-Q2R: nearest-neighbour graph (Main:426 for the second-order form; NE:45; SM:294, :298). C-EMG: inherits the dynamical causal separation of visible regions (Main:666) |
| State-class graph G_φ^K: one-step dependences occurring at states of K | Main:370 | Native | C-LIN: G_φ^K = G_φ for every non-empty K (linear update, Main:370). C-Q2R: depends on K (§1.1). C-RND: outside (vii); not examined here |
| Graph distance; Euclidean reach of 1/‖n̂‖₁ lattice spacings per update | Main:370, :428 | Native in sites and updates, given (viii) and the simple-cubic reference graph (x) | All lattice classes |
| Site count to physical distance or volume | LX:74 (Q-L1 UNDECIDED), LX:127 (C-DRIFT), LX:130 (metric functional) | Dependent on unowned LAT-EXP inputs | All classes. Comoving and fixed-spacing readings differ physically and none is selected |
| Clock rate set by the update | U1B:7 (dependency graph and update-time ordering); Main:760 (Δt as the update step); Main:428; LX:127; `verification/audits/foundations/gr-projection-1602-20261202/RESULT.md:51`; `verification/audits/foundations/unify-capacity-20261128/PRESERVATION.md:9` | Update count and ordering: native. Duration per update and which speed is the physical c: not derived (Main:428), with C-DRIFT's split between lengths and times unowned. Lapse and calibrated clocks: supplied (UNIFY-1B). Native state-to-lapse map: none on `main` | All classes. A source-conditioned clock-rate map is B3's target |
| Partition boundary | Main:50, :86-92; Main:302, :306; Main:762 | The partition is supplied with the observer's specification (Main:92); its selection is conditional on (EM) (Main:762). Given a partition, the boundary sets ∂±R and the factorization of cross-blocks through them are native | Main:302's rank bound is stated for the linear q = 2 update; Main:306's support form covers every nearest-neighbour bijection, so C-LIN, C-RND and C-Q2R |
| Bare dispersion and long-wavelength wave speed (1/√3 per update for SM §4.1's isotropic lift) | Main:428; LX:162 (M3); NE:102 | Native given the real lift; which cone is physical is not derived (Main:428) | C-LIN: state-independent (M3, below). C-RND: no M3. C-Q2R: the binary alphabet supplies no tangent dynamics (NE:102), so no dispersion is defined |
| Emergent geometry G(x), metric, rest frame | SM:144 (curvature step open); SM:681; Main:680 (rest-frame lemma, conditional on its stated hypotheses) | Metric: dependent on the unowned metric functional (LX:130). Rest frame: conditional | Chiefly C-EMG |

**M3 for C-LIN (recorded as PLAN §5 requires).** Under A5 the dispersion of free excitations does not depend on the background state, so a state-dependent scale can live only in the emergent interacting sector (LX:162; `lat-exp-873-20261130/CHECKPOINT-S4b.md:43`). With Main:370's G_φ^K = G_φ, neither the bare dispersion nor the one-step graph of C-LIN depends on the state. Its emergent sector belongs to C-EMG.

### 1.1 The one-step graph of C-Q2R [EA-here]

The site component is (a_i, b_i) and the output at i is (b_i, a_i f_i(b)), with f_i(b) = 1 − 2[S_i(b) = 0] (NE:45). The output reads a neighbour j only through f_i, and changing b_j moves S_i(b) by ±2.
- *Edges.* At a state s, i ∼ j is an edge iff S_i(b) = 0 or S_i(b) = 2b_j. Site i has no neighbour edge at s iff |S_i(b)| ≥ 4. Zero-field states exist for d = 2, 3, L ≥ 3, so G_φ is the nearest-neighbour graph.
- *Not a function of E.* With b all plus, S_i = 2d ≥ 4 at every site, so the state has no neighbour edge. These states realize every shell E_m = −2dN + 4dm, m = 0, …, N (NE:67). The one-step graph of a state is set by the local field |S_i(b)|, not by E.
- *Extreme shells.* E = ±2dN forces |S_i(b)| = 2d at every site, so G_φ^K is edgeless for K either extreme shell. This follows from the field bound.
- *Scope.* The statement is one-step, as Main:370 defines G_φ^K. K is not invariant: on b all plus, F(a, b) = (b, a), whose field S(a) is arbitrary.

So C-Q2R realizes the state-dependent graph that Main:370 admits outside (vii), but no B1 quantity is shown to depend on the candidate energy. This agrees with U1B:21's obstruction to a bridge whose only input is a fixed dependency graph, and leaves the energy dependence to B3.

## 2. Gate: G3-B rule 1 per class

| Class | G3-A label (original and rev1) | G3-B |
| --- | --- | --- |
| C-LIN | OPEN (`A2-i-iv-RESULT.md` §3; `A2v-A3-RESULT.md` §2) | **BLOCKED-BY-A** (rule 1, label 6), with M3 recorded (§1) |
| C-RND | OPEN (`A2-ii-iii-RESULT.md`, A2(ii) and A2(iii) labels; `A2v-A3-RESULT.md` §2) | **BLOCKED-BY-A** (rule 1, label 6) |
| C-EMG | OPEN (`A2v-A3-RESULT.md` §1) | **BLOCKED-BY-A** (rule 1, label 6) |
| C-Q2R | PARTIAL-E; PARTIAL-E rev1 [SEL record: basis {E}, complete for degree ≤ 2 multilinear totals] (`CRITERIA-REV1.md` §2) | Label 4: rule 1 does not match. B2 below |

## 3. B2 on C-Q2R: does the bond total yield G3-CF's map?

**Target.** G3-CF:47-49: a native local stress or flux map for one complete pair of localized configurations from the same (S, φ). It must give responses on a common test metric, reproduce the pair's relative energy, and account for momentum and energy transfer at interfaces. G3-CF grants continuum geometry and a physically normalized scalar energy; GR:438 and GR:659 place this map in G3.

| Component of the map | C-Q2R, from the bond total | Support |
| --- | --- | --- |
| Local energy density | Yes: ρ_i = −a_i S_i(b) | NE:49-53 |
| Energy flux across every local cut | Yes, exactly: ρ_i∘F − ρ_i = −Σ_{j∼i} J_ij, J_ij = b_i w_j − w_i b_j, antisymmetric, |J_ij| ≤ 2; the flux across ∂V is the sum of J over crossing edges, with no error term | NE:55; A2(iv) E-c. This exceeds the scalar energy G3-CF:11 considers, which fixes no flux across arbitrary cuts |
| Relative energy of a pair | Differences E(X) − E(X₀) on one torus, with λN constant and μ, including its sign, unfixed (K-C1). Not physically normalized: E-g is not met | `A2-i-iv-RESULT.md` §2; STAGE0 §5 |
| Momentum density and stress (momentum flux) | Not supplied. No nonzero reflection-odd conserved total of degree ≤ 2 exists (lemma below). Higher degree open | NE:104 records a physical momentum as missing |
| Uniqueness of the local pair (ρ, J) | Not fixed by E: the site-based and bond-based densities (NE:55), spatial coboundaries (ENERGY-INV `PLAN.md:48`) and divergence-free edge fields change the flux across a cut and leave E unchanged | Lattice analogue of G3-CF:49's (∂∂ − η□)f freedom |
| Response on a common test metric | No native metric in C-Q2R (§1). Supplying one is PLAN §3 item 4 (NEEDS-IMPORT) and is not done | — |

**Lemma B2-P [EA-here].** Let R be the reflection x_k ↦ −x_k of the torus (ℤ/L)^d, d = 2, 3, L ≥ 3, acting by relabelling sites. R preserves the symmetric neighbour multiset, so F∘R = R∘F and E∘R = E. Let P be a real conserved multilinear total of degree ≤ 2 in (a, b) with P∘R = −P, as a momentum component along e_k must satisfy. By NE:82, P = c + μE, so P∘R = P, hence P = 0. Scope: φ = F (`A2-i-iv-RESULT.md` §2, the tick); degree ≤ 2 only, the same range over which the SEL basis is complete.

**B2 answer.** The bond total yields the energy row natively and exactly from the same rule: a local density and its flux across every cut, by A2(iv)'s exact local conservation. It does not yield G3-CF's map: momentum and stress are absent at degree ≤ 2 and open beyond, the local pair is not fixed by the total, and no native metric receives a response. By the carry clause (`CRITERIA-REV1.md` §1), this holds for E only on the condition that E does not meet E-g and with the SEL record [basis {E}, complete for degree ≤ 2 multilinear totals]; SEL is not discharged, and the basis has one element.

## 4. B3 on C-Q2R: waiting

B3 needs stable structures and clocks taken from #1597's results on `main` (PLAN §1.3, STAGE0 §2, §7). No #1597 result is on `main` at D, and no Q2R structure or clock record is on `main` (search of `papers/`, `book/`, `verification/` for "Q2R" and "1597"). B3 is recorded as waiting on #1597's landing; no structure is built here.

## 5. C-Q2R G3-B label (first match, applied literally)

1. BLOCKED-BY-A: no (G3-A label 4).
2. NEEDS-PREMISE / NEEDS-IMPORT: no. B1 and B2's energy row need neither; the metric response would need item 4, but not every route examined is premise- or import-bound, and B3 is not examined.
3. WRONG-FORM: no. No native dependence of a B1 quantity on E is established, and no weak-field check was run.
4. NATIVE-COUPLING: no.
5. FORM-ONLY: no dependence is established (§1.1: the one-step graph is not a function of E).
6. NONE-IN-CLASS: no proof; B3 is open.
7. **OPEN**, pending B3 on #1597's results. Carried: E does not meet E-g (STAGE0 §5, a property of the chosen map, `CRITERIA-REV1.md` §3); SEL record [basis {E}, complete for degree ≤ 2 multilinear totals], undischarged. Comparative model only.

## 6. Controls and checks

| Check | Result |
| --- | --- |
| PLAN §3 items 1–9 | None used. Item 4 is named where a metric response would need it; not taken |
| Premises | None adopted. No branch, lift or polarization used |
| K-REL-C, K-BIND, K-LOC | Not engaged: no coupling law is formed |
| K-C1, K-C2 | Inherited from A2(iv): μ and λ free; no transition-data claim |
| STAGE0 §6 independence | No criterion, candidate or G3-A label is revisited |

## 7. Assumption-watch

- **AW-B1.** Every graph quantity is relative to site factorization (viii), which is not selected (Main:740).
- **AW-B2.** G_φ^K is a one-step graph; for non-invariant K it is not a cone over many steps (§1.1).
- **AW-B3.** A local flux map needs a rule fixing (ρ, J) beyond the total; E-c and E-e do not fix it. This applies to any class.
- **AW-B4.** "Momentum" is read as a reflection-odd real conserved total. Quasi-momentum from translations is a phase, not such a total; Lemma B2-P covers degree ≤ 2 and the tick φ = F only.
- **AW-B5.** Which cone, graph or wave, is the physical light cone is not derived (Main:428). B3's "propagation speed" must name its cone.
- **AW-B6.** C-Q2R's physical realization stopped at source admission (`verification/programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:29`).

## 8. Search and trace

- Corpus search (§A.19) on `main` for native stress or flux maps, clock-rate maps, Q2R momentum and #1597 results: GR:342, :354, :438, :659, the book's ch07, ch18 and ch19 mirrors, U1B and G3-CF place the native map in G3; NE:104 records momentum as missing. None supplies a native stress map, a source-conditioned clock-rate map or a Q2R structure. Novelty relative to the cellular-automaton literature is not assessed.
- Off-`main` references (§A.42 item 8): the seven records in this directory at `2007bf65` support the gates and the C-Q2R candidate, and are support off `main` until the directory lands; their landing is the plan's matter.
- Productivity (PLAN §8): Lemma B2-P is stronger than NE:104's statement that momentum is missing, and constrains the candidate's route to a stress map (ELABORATING). §1.1 is BORDERLINE: it applies Main:370's definition to C-Q2R and rules out the one-step graph as an energy-dependent quantity.
