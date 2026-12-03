# Finite-precision operational equivalence: result (execution of PLAN rev3)

**Records**

- **Plan.** `PLAN.md` rev3, accepted at `f6ffd117a385818427485d72ba74c5ac2eef906d`, SHA-256
  `370539dcf1b03f56bc3543af7671ab1ba10ccbd2e84f712ff822997c1b6602b3`, re-hashed at the execution base
  `c9ff561d` and found identical. `PLAN-REVIEWS.md` records its independent acceptance. The plan is not
  changed by this execution.
- **Execution authorization.** Owner `amaybaum`, 2026-12-03, recorded at #914 comment 7366688339:
  "Execute #1738, excluding time-drifting deviations." The same record: "Retain independent result
  reviews while minimizing verification and procedural complexity. No new premises, manuscript changes,
  scope expansions or merges are authorized." The comment's time of day was not available to this
  execution, which had no access to GitHub; the comment is the record and its timestamp is to be quoted
  from it. OQ2 (PLAN §13) is thereby decided as its default: deviations that drift in time
  or depend on history are excluded, and every negative below is scoped to non-drifting,
  history-independent deviations.
- **Base.** `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94`. `origin/main` equals `D` at execution.
  `Main:n` is line n of `papers/Main.md` at `D`.
- **What was done.** Reading of the corpus and of kernel statements at `D`, exact algebra and paper
  derivation. No script, computation, enumeration, simulation or Lean build was run (PLAN §11). Decimal
  values are displayed for reading only; every inequality used is certified by exact algebra or by
  rational bounds stated beside it.
- **Physical measurement sourcing remains NOT PASSED.** No resolution value is sourced or chosen.
- **Classification line:** consistency; bands unchanged (§A.23).

Labels are those of PLAN (header): [K], [P-main], [P-rec], [EA], [L], [O]; in addition [PD] marks a
paper derivation written here and not independently verified.

***

## 1. Q0: reconciliation re-derived at `D`

**§1 statements re-read at `D`.** Main:48, :139–:145, :494, :500, :530, :560–:568, :570, :572, :576,
:578, :586, :594, :608, :610, :614 and the ledger item (xv) at Main:740 state what PLAN §1.2 attributes
to them. The δ-record (`delta-sourcing-o5-20261130/REPORT.md`) states N-ceil at lines 216–239 with the
Hadamard on span{b₀, b₁} as the 𝒞_diag witness, N3 at 290–300 and N-ceil-dyn at 486–496. Unit 2
Theorem 8 is at `unit2/REPORT-r3.md:240`. Lemma E2 is at `intervene-substate-results-20261113/
NEW-RESULTS.md:347–404` with the hypotheses PLAN §1.2 lists. APPROX-2's CK-4 verdict states
ONE-DIRECTION (A), M_C ≥ 1/368 and F-NOISE-B as PLAN §1.1 records. AOP-INTERFACE-2's report and
preservation record carry the standings consumed in §3.3 below. No difference was found in these.

**Kernel statements read.** `finite_horizon_equivalence` and `D_imp_Qfb` (`OIBridge/Equivalence.lean`
:462, :294), the structures `RevReal` and `QfbReal` (:157, :190), and `isDiag_Phi`
(`OIBridge/EquivalenceChain.lean`:253).

**§A.19 search repeated** over `papers/`, `book/` and `verification/` at `D` for the plan's terms and for
"parity register", "Nisan", "pseudorandom", "entropy rate", "(3 − √5)" and "max(q, 1 − q)". Differences
from PLAN §1.2, recorded:

- **Entropy horizon bound: a prior statement exists.** `papers/Structure.md:1214` states that the visible
  factor of a finite reversible substratum has zero entropy rate under every invariant prior, so the
  randomness an embedded observer records "is bounded by log|𝒞_V × 𝒞_H| and is exhausted at recurrence
  scale". The OI-PE-1 thread (`reconstruction/oi-pseudoentropy-20261025/README.md`) states the
  unrestricted-distinguisher bound TV ≥ 1 − |supp μ|/|A|^n, which is K-ENT's form at q = 1/2, and the
  Fine–Wilf periodicity of passive records at length 2L for observers that know φ and μ. K-ENT is
  therefore a restatement in this plan's metric of an existing bound, not a new statement.
- **Bounded observers on a fixed generator: prior work exists.** OI-PE-1's PE-01 report
  (`pe01_bounded_tests_v1/REPORT.md`) exhibits an embedded observer with two memory bits that predicts one
  fixed finite generator with positive advantage. It bears on D^w as an existence result for one generator
  and observer class; it does not bracket K_max(ε, c, w).
- **Recurrence parity test.** No prior statement of K-PAR's test was found.
- **Obstruction margins under bounded resolution.** No record classifies an exact obstruction by removal
  or deferral under bounded resolution, as PLAN §1.2 states.

None of these differences reverses a deciding input; PLAN §1.2 omitted the first two.

**ι-DIM against the δ-record's level convention.** In the δ-record a level n is realized on O ∪ G_n,
its carrier is indexed by the configurations of O ∪ G_n, and N-ceil compares Φ with conj U on the carrier
of one level. ι-DIM compares families on the carrier of one level of dimension d; the conventions agree,
and N-ceil's witness is the Hadamard. **No mismatch: Q1-C proceeds.** A scope note follows from the level
sizes: a level of carrier dimension 2 is realized directly only when |C_V|·n = 2, that is for the native
update at q = 2 read first-order with one observer site and n = 1. For the selected second-order update a
site has c = q² ≥ 4 configurations, so no realized level has dimension 2, and 𝒜_a^DIM at d = 2 is empty
for that reading unless a restriction under H-acc is supplied. The OB-1 cells for 𝒜_a^DIM below are
statements about every member of 𝒦_1; for the second-order reading they are vacuous rather than false.

***

## 2. CK-2a: controls and plan-time readings

Conventions fixed for this section, from PLAN §3.2. The diamond distance of an instrument is that of
the channel into the classical outcome register, so for a binary outcome-only read with effect difference
ΔE₊ = −ΔE₋ it equals 2‖ΔE₊‖_op. In Main:608 the index a labels the adaptive branch, and the summand is
the diamond distance of the whole instrument; read so, a swap moves the record law in total variation by
at most half of it, and the bound Σ_t max_a ‖I_t^a − I′_t^a‖_⋄ holds with room. PLAN §3.2's per-probability
tolerance s = r_P + r_I + ε, and its extension r_P + k·r_I + ε for a protocol with k instruments, are
therefore valid and conservative.

### 2.1 Plan-time [EA] readings

**K-R1, r*₁ ≥ (3 − √5)/4 under ι-DIM. Re-derived: green.** A diagonal theory on a two-dimensional
carrier assigns to each preparation i a state q_i ∈ [0, 1] and to each binary read y effect values
e_y(0), e_y(1). Then P(+ | i, y) = e_y(1) + q_i·Δ_y with Δ_y = e_y(0) − e_y(1). With every K = 1
probability within s of its target: (q_{Z+} − q_{Z−})Δ_Z ≥ 1 − 2s, so |Δ_Z| ≥ 1 − 2s; fair Z statistics on
X± give |q_{X+} − q_{X−}|·|Δ_Z| ≤ 2s, so |q_{X+} − q_{X−}| ≤ 2s/(1 − 2s); the X read needs
|q_{X+} − q_{X−}|·|Δ_X| ≥ 1 − 2s with |Δ_X| ≤ 1. Feasibility requires (1 − 2s)² ≤ 2s, that is
4s² − 6s + 1 ≤ 0, so s ≥ (3 − √5)/4 ≈ 0.191. The reading holds. (It uses five of the eight K = 1
constraints; §3.1 gives the exact K = 1 value.)

**K-ENT. Re-derived: green.** A deterministic R with |C| states and a fixed prior, run on the
non-adaptive W₂ protocol, has a record that is a function of the initial state, so its law has at most
|C| support points. Under one envelope member the K outcomes are independent with probability q each, so
every string has probability at most m^K, m = max(q, 1 − q). Hence D_K ≥ 1 − |C|·m^K. Within E_r,
|q − 1/2| ≤ r_P + r_I, so m ≤ 1/2 + r_P + r_I < 1 when r_P + r_I < 1/2. D_K ≤ ε then needs
K ≤ (log|C| + log(1/(1 − ε)))/log(1/m). The reading holds.

**K-PAR at K = 2·ord(φ). Re-derived: green.** With ψ(x, b) = (φx, b ⊕ f(x)) and b₀ = 0,
b_K = ⊕_{t<K} f(φ^t x₀). If x₀ lies on a cycle of length ℓ, then ℓ divides L = ord(φ), and K = 2L
traverses the cycle 2L/ℓ times, an even number, so b_K = 0 for every x₀ and every prior. Under an
envelope member with outcome probability q, the parity of K independent outcomes is even with probability
(1 + (1 − 2q)^K)/2. Hence D_K^2 ≥ (1 − |1 − 2q|^K)/2, which is 1/2 at nominal q = 1/2 and at least
(1 − ρ^K)/2 with ρ = 2(r_P + r_I) < 1 across the envelope. Any observer with w ≥ 2 states can run the
parity test. At K = ord(φ) the parity is the orbit sum of f over L/ℓ traversals, which need not vanish.
The reading holds.

**CC-COH. Re-derived: green for its known values.** With R(θ) = exp(−iθσ_y), R(θ)|0⟩ = cos θ|0⟩ +
sin θ|1⟩ and R(θ)|1⟩ = −sin θ|0⟩ + cos θ|1⟩, so with a read after every tick the quantum record is the
Markov chain with flip probability sin²θ, equal to the classical chain at every K. With intermediate reads
omitted the quantum probability of outcome 1 is sin²(Kθ), and the classical one is the probability of an
odd number of flips, (1 − (1 − 2 sin²θ)^K)/2 = (1 − cos^K 2θ)/2. At K = 1 they agree. At Kθ = π/2 with
K ≥ 2, cos(π/K) ≥ 0, so the classical value is at most 1/2 against the quantum value 1. For Kθ ≤ π/2 the
difference d(K) satisfies (4/π²)K²θ² − Kθ² ≤ d(K) ≤ K²θ², using sin x ≥ 2x/π, sin x ≤ x and
(1 − cos^K 2θ)/2 ≤ K sin²θ. So ε is met only for K of order √ε/θ.

**K-COH. Re-derived: green.** ⟨0|R(−Kθ)R(K(θ + η))|0⟩ = ⟨0|R(Kη)|0⟩ = cos Kη, so the final pure states
have trace distance |sin Kη|, and the optimal read gives D_K ≥ |sin Kη|. Each step's unitary-channel
diamond distance is 2 sin η, so Main:608 gives D_K ≤ 2K sin η; the ratio is 2 + O(K²η²) at small Kη.

**K-TOY. Re-derived: green.** Map Z± to the epistemic state {z = ±, x uniform} and X± to
{x = ±, z uniform}. A Z read on {z = a, x uniform} returns a and leaves {z = a, x uniform}; on
{x = b, z uniform} it returns a fair outcome a and leaves {z = a, x uniform}. The X read is symmetric. These
are exactly the Lüders transition laws of Z and X between the four qubit eigenstates, and every reachable
state is one of the four. So every Z/X sequence, of any length and with adaptive choices, has the qubit law.
The carrier has four states and is diagonal; ι-DIM excludes it.

**K-CAL certificate, CHSH ≥ 2√2 − 4√2·r_I − 4r_I² for outcome-only reads. Re-derived: green.** For a
final outcome-only binary read, A′ = A + a with ‖a‖_op = ‖I′ − I‖_⋄ ≤ r_I (convention above). Expanding
⟨A′_iB′_j⟩ = ⟨A_iB_j⟩ + ⟨a_iB_j⟩ + ⟨A_ib_j⟩ + ⟨a_ib_j⟩ in the CHSH combination, the terms linear in a_i
group as ⟨a_i ⊗ (B₀ ± B₁)⟩ with ‖B₀ ± B₁‖_op = √2 (the CHSH B-settings are orthogonal on the Bloch sphere),
and likewise for b_j: four linear terms, each at most √2·r_I. The four quadratic terms are each at most r_I².
The state is the exact singlet (r_P = 0), so CHSH′ ≥ 2√2 − 4√2·r_I − 4r_I². At r_I = 2 sin(π/48):
since sin x < x, r_I < π/24 < 0.13090, so 4√2·r_I + 4r_I² < 4(1.41422)(0.13090) + 4(0.13090)² < 0.7405 +
0.0686 = 0.8091, while 2√2 − 2 > 0.8284. Hence CHSH′ > 2 + 0.0193 = 2.0193 over the whole consistent envelope (value
≈ 2.020 at r_I = 0.1308). The shrink deviation A → (1 − r_I)A gives 2√2(1 − r_I)² ≈ 2.137, so the envelope
minimum lies in [2.0193, 2.137].

**K-CAL per-protocol reading g^pp = 0. Re-derived: green.** The singlet has E(a, b) = −cos ∠(a, b) and
uniform marginals. Rotating each side's read by 7.5° on the Bloch sphere away from its partner takes a 45°
pair to 60° and a 135° pair to 120°, so |E| = 1/2 with the singlet's sign. The fixed local model (the equal
mixture of the four deterministic strategies that each violate one CHSH term, with their global sign flips)
has uniform marginals and each sign-adjusted correlator 1/2. A binary joint law with uniform marginals is
fixed by E, so each protocol's law equals the model's, and g^pp = 0. Each such rotation has diamond distance
2 sin 3.75° = r_I.

**Consequence for g in K-CAL.** For each pair, |ΔE| ≤ 2·TV, so CHSH_Q − CHSH_R ≤ 8·max TV. With
CHSH_R = 2 and CHSH_Q > 2.0193 over the envelope, g > 0.0193/8 > 0.0024 at this r_I.

### 2.2 Controls under Q-DEF

| Control | Substantive known answer | First-match label under §5.2 | Status |
|---|---|---|---|
| K-QM | D_∞ = 0 against its own envelope | 𝒦_O = ∅, r*_O = +∞. PERSISTS fails (g = 0); TARGET-CLASSICALIZED fails (removal holds at every finite r, not only at r ≥ +∞); REMOVED (uniform) holds. "Finite c" is read as a K-independent capacity, which a fixed d-dimensional quantum theory has | green |
| K-COH | D_K ≥ \|sin Kη\|; Main:608 attained within factor 2 | — | green |
| CC-COH | equal laws with every read; divergence ≥ 1/2 at Kθ = π/2; K_max of order √ε/θ | For ε ≥ d(2) = sin²(2θ)/2: PERSISTS fails, TARGET-CLASSICALIZED fails at r = 0 (the exact rotation's laws are not a two-state chain's: with every read the chain must flip with sin²θ, and then d(2) > 0), no removal holds for ε < 1/2, and HIDDEN-BY-HORIZON matches. **For ε < sin²(2θ)/2: PERSISTS matches first**, since g(0, K_O = 2) = sin²(2θ)/2 > ε | **fails as stated for ε < sin²(2θ)/2**; green above |
| K-CAL | certificate > 2 obtained; g^pp = 0 ≤ ε < g for ε < 0.0024 | **PERSISTS matches first**: g(r, K_O = 1) > ε at the base horizon. HIDDEN-BY-CALIBRATION's condition holds but is listed after PERSISTS, and with K_O = 1 every protocol of the control has the base horizon, so it can never be the first match | **fails at Q-DEF**: the definitions do not give the known label |
| K-TOY | exact on W₁'s Z/X part; four-state diagonal | — | green |
| K-R1 | r*₁ ≥ (3 − √5)/4 in s | — | green |
| K-REM | finite net: exact N(r_S)-state model; continuum at ε > 0: REMOVED-AT-FIXED-HORIZON (Main:610); continuum at ε = 0: PERSISTS (Main:572, [55] imported) | Depends on how 𝒦_3 ("N-state nonnegative factorizations") fixes N. (A) N unrestricted: every r > 0 envelope contains a member that rounds the continuum onto a finite net, so r*_3 = 0, REMOVED-AT-FIXED-HORIZON (which needs r < r*_3) is unreachable, and TARGET-CLASSICALIZED matches. (B) N tied to the realization's capacity c: r*_3(N) > 0 for each finite N, removal at r = 0 holds with c(K, ε) growing (Main:610), uniformity fails over horizon-K protocols (K-ENT form), and REMOVED-AT-FIXED-HORIZON matches; at ε = 0 PERSISTS matches | green under reading (B), which §5.1's free parameter N supports; fails under (A). Recorded, not resolved |
| K-ENT | D_K ≥ 1 − \|C\|m^K; HIDDEN-BY-HORIZON under D | PERSISTS inapplicable (no finite K_O); HIDDEN-BY-HORIZON matches for r_P + r_I < 1/2 | green |
| K-PAR | D^2 ≥ 1/2 at K = 2·ord(φ) | not uniform under D^w, w ≥ 2 | green |
| K-DIAG | T_R ⊂ 𝒞_diag; U_δ fails for δ < 1/2 | citation: δ-record N-ceil-dyn (lines 486–496) and N-ceil | green |

### 2.3 Findings on the definitions (disclosed plan defects)

- **D1, precedence of PERSISTS over the HIDDEN-BY labels.** §5.2 assigns the first matching label, and
  PERSISTS precedes HIDDEN-BY-HORIZON and HIDDEN-BY-CALIBRATION. Whenever the base-horizon gap exceeds ε,
  PERSISTS pre-empts both. For K-CAL, whose every protocol has the base horizon K_O = 1,
  HIDDEN-BY-CALIBRATION is unreachable as a first match, although its defining condition g^pp ≤ ε < g holds.
  For CC-COH the same pre-emption occurs for ε < sin²(2θ)/2. Both controls name these labels as known
  answers, so both fail at Q-DEF (K-CAL wholly; CC-COH in the stated range of ε). The substantive content
  of both controls (the certificate, g^pp = 0, the divergence and its horizon scaling) is green; the
  failure is in the label rule.
- **D2, "no removal below r*_O" holds only at ε = 0.** §5.2 states: "For a realization class contained
  in 𝒦_O, no removal occurs below r*_O." With ε > 0 a member of 𝒦_O can lie within ε of an envelope member
  outside 𝒦_O. K-REM under reading (B) is an instance: 𝒜_G ⊂ 𝒦_3, and Main:610 gives removal at r = 0 <
  r*_3(N). The sentence is used below only at ε = 0; for ε > 0 the cells use the s-form bounds of §3.
- **D3, 𝒦_3's parameter N.** The plan does not fix whether N is free or tied to capacity; K-REM's known
  answer holds only under the latter.

**Consequence fixed now, before any Q1 cell is recorded.** By PLAN §6 ("A wrong expected answer is a
disclosed plan defect and still voids what it names") the K-CAL failure voids **H-CAL and every CR-RH
cell**, and the CC-COH failure voids **every CR-UN and CR-RH cell**. Summary rule 1 (VOID) therefore fires
at CK-4, whatever the open cells give. The remaining questions are still executed, because their
quantitative content (thresholds, brackets, kernel checks) is defined without the label rule; every
CR-RH and CR-UN label printed after this point carries "void (D1)". The expected answers are not amended.

**Disclosure on order.** While re-deriving K-R1 the exact K = 1 value of §3.1 was noticed before this
section was committed. No control status above depends on it.

***

## 3. CK-2b: OB-1 (Q1-C, Q1-E2, Q1-ext)

Notation. W₁'s preparations have Bloch vectors b ∈ {±z, ±x}. s is PLAN §3.2's per-probability tolerance.
The **s-form threshold** s*(𝒦) is the infimum of s such that some W₁-law in 𝒦 has every event probability
of every protocol with k instruments within r_P + k·r_I + ε of nominal, taken at s = r_P + r_I + ε. It
yields a lower bound on g: if r_P + r_I + ε < s*, then g(r, 1) > ε for every realization class whose laws
lie in 𝒦. The **r-form threshold** r*₁ is PLAN §5.2's: the infimum of r such that E_r(M) contains a theory
whose W₁-laws lie in 𝒦_1 (ε = 0).

### 3.1 Q1-C, 𝒦_1 under ι-DIM

**(a) Exact single-shot threshold: s*_{K=1}(𝒦_1) = 1/4 [EA].** Lower bound: with a = q_{Z+} − q_{Z−} and
b = q_{X+} − q_{X−}, the eight K = 1 constraints give aΔ_Z ≥ 1 − 2s, |bΔ_Z| ≤ 2s, bΔ_X ≥ 1 − 2s and
|aΔ_X| ≤ 2s. Multiplying the first and third, and the second and fourth, gives
(1 − 2s)² ≤ abΔ_ZΔ_X ≤ 4s², so s ≥ 1/4 (for s < 1/2). The argument uses only that each probability is
affine in a one-parameter state; it needs neither q_i ∈ [0, 1] nor e_y ∈ [0, 1]. Attainment: q_{Z+} =
q_{X+} = 1, q_{Z−} = q_{X−} = 0 and both reads with P(+ | q) = 1/4 + q/2 give every K = 1 probability in
{1/4, 3/4} against targets in {0, 1/2, 1}, a deviation of exactly 1/4. The plan-time bound (3 − √5)/4 used
five of the eight constraints; the fair X statistics on Z± raise it to 1/4.

**(b) Complete experiments without composition: s*(𝒦_1) = 1/4 over the whole of W₁ [EA].** In the
δ-record T_R is a partial theory: a sequence protocol has its own induced family, which is not shown to be
the composite of the families of its steps (structure rule (c) is not established, finding F3). A 𝒞_diag
theory on a two-dimensional carrier in which sequence families need not compose assigns to each protocol π
an outcome law affine in the prepared state q. The lower bound 1/4 is (a). Upper bound: put Z+, X+ at
q = 1 and Z−, X− at q = 0, and give each protocol π the measure-and-prepare family whose law at q = 1 is
½(P_π(Z+) + P_π(X+)) and at q = 0 is ½(P_π(Z−) + P_π(X−)). It maps diagonal matrices to diagonal matrices.
In W₁ every event probability has the form c_e + d_e·b with d_e along a single axis: the first read's axis,
or, after Hadamards, the axis it maps to, since every post-read state is independent of b. Because
c_e ± |d_e| ∈ [0, 1], |d_e| ≤ 1/2. The deviation at Z+ is ½|d_e·(x − z)| = ½|d_e| ≤ 1/4, and likewise at
the other three preparations. So every protocol's total variation is at most 1/4 ≤ s. The Hadamard and the
sequences of W₁ therefore do not raise the s-form threshold for a class whose sequence families need not
compose.

**(c) Complete experiments with composition [EA], conditional on structure rule (c).** If the theory's
sequence families are composites of its step families, the state after a recorded prefix is again a
normalized diagonal state on the same carrier, and later reads act on it by the fixed step families. Take
the prefix "prepare ρ′ (any member preparation), read Z, read X" and condition on the first outcome o₁ that
has probability at least 1/2 under exact instruments and on either outcome o₂. Under exact instruments the
post-prefix state is exactly X_{o₂}, with prefix probability at least 1/4 whatever ρ′ is. For a realization
within ε of a member with instrument radius r_I, each joint probability of the three-instrument protocol
lies within 3r_I + ε of the exact-instrument value with the same ρ′, and each prefix probability within
2r_I + ε. Each conditional probability of the third read therefore lies within
(5r_I + 2ε)/(1/4 − 2r_I − ε) of its nominal value, with the same bound for the prefix "read X, read Z".
These eight conditional probabilities are the K = 1 problem of (a) on four post-prefix states, so the
deviation must be at least 1/4. Hence **g(r, 3) > ε whenever 22r_I + 9ε < 1/4, for every r_P**, and at
ε = 0 no composing 𝒦_1 envelope member exists for r_I < 1/88, whatever the preparations. Under composition
the preparation radius alone cannot classicalize W₁; the threshold is set by the instrument radius.

**(d) r-form threshold r*₁ [EA, partial].**
- Lower bound: r_P + r_I ≥ 1/4, from (a) (a member's K = 1 laws lie within r_P + r_I of nominal).
- On the preparation axis (r_I = 0), without composition: r*₁ = √2/4 ≈ 0.354 exactly. With exact
  reads the K = 1 laws are ((1 + b′_x)/2, (1 + b′_z)/2), and they are affine in one parameter only if the
  four member Bloch vectors are collinear in the xz-plane. For a line with unit normal n and offset c,
  max over ±z, ±x of |n·v − c| ≥ max(|n_z|, |n_x|) ≥ 1/√2, attained by the line through the origin at 45°;
  trace distance is half the Bloch distance. Collinear preparations suffice for every protocol, since all
  event probabilities are affine in b. With composition the preparation axis carries no member at all, by (c).
- On the instrument axis (r_P = 0), without composition: every event's d_e must be parallel to one common
  xz-direction, so the outcome effects of Z′ and X′ must both be moved onto one line, giving
  r_I ≥ 2·(1/2)·sin 45° = 1/√2. Lüders reads along (x + z)/√2 with the exact Hadamard (which fixes that
  axis) realize a member, so r*₁ on this axis lies between 1/√2 and the diamond distance between the Lüders
  instruments along z and along (x + z)/√2 (at least 0.868, from the input |z+⟩). The exact value needs a
  diamond-norm optimization, a computation PLAN §11 does not authorize.
- The joint frontier in (r_P, r_I) is **OPEN**; first unsupported link: the instrument-axis optimization
  (mathematical; computation named: a semidefinite diamond-norm optimization over instruments).

**Answer to Q1-C's question.** In the s-form the threshold over complete experiments equals the exact
single-shot threshold 1/4, which exceeds the plan-time bound (3 − √5)/4. Sequences and the Hadamard raise
nothing unless the class composes; under composition they change which radius matters (r_I ≥ 1/88 needed,
for every r_P). Unit 2's structure rules are not used. Consistent calibration (H-CAL) is not used in (a)–(c):
each bound holds protocol by protocol, so it holds for the per-protocol envelope as well.

**Assumption-watch AW-FP-1.** Sequence witnesses constrain a native class only through composition of its
families (structure rule (c)), which is open for T_R (δ-record F3). Any obstruction argued from sequences
against a partial theory carries this hypothesis.

### 3.2 Q1-E2, 𝒦_1^E2

**Single shot: (2 − √2)/8 ≤ s*_{K=1}(𝒦_1^E2) ≤ 0.1376 [EA]; exact value OPEN. With the preparations fixed
at the target states, the value is (2 − √2)/4 ≈ 0.146 exactly [EA].** Under E2's hypotheses (one linear L
on every density matrix, shared by all procedures and not chosen per context or per history; P-CONF∞; H4;
H-IND on the encoded carrier; E1 for item 2), two native binary reads have jointly measurable effects
F_Z = f₀ + f·σ and F_X = h₀ + h·σ. PLAN §5.1 defines 𝒦_1^E2 by the reads alone, so the class's preparations
are any density matrices; in Bloch coordinates write α = u₊ − u₋ and β = v₊ − v₋ for the differences of the
Z± and X± preparation vectors, |α|, |β| ≤ 2.
- Necessity of |f + h| + |f − h| ≤ 1 [EA]. With G = M₊₊ = g₀ + g·σ, the joint POVM has M₊₋ = F_Z − G,
  M₋₊ = F_X − G and M₋₋ = 1 − F_Z − F_X + G, and a 2 × 2 Hermitian a₀ + a·σ is positive iff a₀ ≥ |a|. Adding
  the conditions for M₊₊ and M₋₋ gives 1 − f₀ − h₀ + 2g₀ ≥ |f + h|; adding those for M₊₋ and M₋₊ gives
  f₀ + h₀ − 2g₀ ≥ |f − h|; the sum is the claim.
- Sufficiency for unbiased reads (f₀ = h₀ = 1/2) [EA]. G = (|f + h| + (f + h)·σ)/2 gives M₊₊ and
  M₋₋ = (|f + h| − (f + h)·σ)/2 positive, and M₊₋, M₋₊ = (1 − |f + h| ± (f − h)·σ)/2 positive exactly when
  |f + h| + |f − h| ≤ 1.
- General lower bound. The K = 1 constraints give f·α ≥ 1 − 2s, |f·β| ≤ 2s, h·β ≥ 1 − 2s and |h·α| ≤ 2s.
  Hence (f + h)·(α + β) ≥ 2 − 8s and (f − h)·(α − β) ≥ 2 − 8s, so
  |f + h| + |f − h| ≥ (2 − 8s)(1/|α + β| + 1/|α − β|). Since |α + β|² + |α − β|² = 2(|α|² + |β|²) ≤ 16,
  1/a + 1/b ≥ 4/(a + b) ≥ 4/√(2(a² + b²)) ≥ 1/√2. With necessity, (2 − 8s)/√2 ≤ 1, so s ≥ (2 − √2)/8 ≈ 0.0732.
- General upper bound (counterexample to the exact-preparation value, verified by hand arithmetic). In
  coordinates (z, x), γ = −0.1334: Z± at ±(cos γ, sin γ) ≈ ±(0.991115, −0.133004), X± at ±(sin γ, cos γ), pure
  states. Unbiased reads with f = (0.3535, −0.0912) and h = (−0.0912, 0.3535). Then
  |f + h| + |f − h| = (0.2623 + 0.4447)√2 = 0.7070·√2 < 0.99986 ≤ 1, so the reads are jointly measurable
  (sufficiency above). P(+ | Z+, Z) = 1/2 + 0.350359 + 0.012130 ≈ 0.86249 (deviation 0.13751) and
  P(+ | X+, Z) = 1/2 − 0.047017 − 0.090390 ≈ 0.36259 (deviation 0.13741); the Z− and X− entries are their
  mirror images, and the X read follows by the z ↔ x symmetry. The largest K = 1 deviation is ≈ 0.13751, so
  s* ≤ 0.1376 < (2 − √2)/4.
- Restricted class: native preparations equal to the target states under L (u = ±z, v = ±x). Then
  f_z ≥ t and h_x ≥ t with t = (1 − 2s)/2. Projecting f + h on (x + z)/√2 and f − h on (z − x)/√2,
  |f + h| + |f − h| ≥ √2(f_z + h_x) ≥ 2√2·t, so s ≥ (2 − √2)/4. Attainment: the unsharp reads
  (1 ± σ_z/√2)/2, (1 ± σ_x/√2)/2, with joint POVM M_ab = (1 + (aσ_z + bσ_x)/√2)/4 ≥ 0, give deviation
  (1 − 1/√2)/2 on the sharp entries and 0 on the fair ones; the joint POVM defines a linear L on every density
  matrix. This restriction is not part of PLAN §5.1's definition and is reported beside the general cell.

**Comparison.** s*_{K=1}(𝒦_1^E2) ≤ 0.1376 < 1/4 = s*_{K=1}(𝒦_1), and the restricted value (2 − √2)/4 is also
below 1/4. Every K = 1 law of 𝒦_1 is a law of commuting, hence jointly measurable, reads, so the order is as
expected. **𝒦_1^E2 gives a different, lower threshold; its exact general value is OPEN.**

**Sequences: OPEN.** E2 constrains procedure statistics on input states; it states nothing about
post-measurement states, so an E2 analogue of 3.1(c) needs a statement that post-read states are density
matrices on which the same L acts. E2 does not supply it, and no premise is added. First unsupported link:
that statement (mathematical scope of E2).

### 3.3 Q1-ext, extensions (b) and (c) of AOP-INTERFACE-2 at their recorded standing

At its recorded standing (REPORT §1; PRESERVATION): under the stated access every operation is monomial, so
T_R stays in 𝒞_diag and in 𝒦_1 on W₁. Extension (b) is a named control premise (K∞-Trans,
DenseBoundaryOrbit or full reversible control) acting on a ball-shaped state space supplied as an extension
input; K∞-Trans is ABSENT-AT-BOUND and supplied by neither kernel model, and the ball is not adopted.
Extension (c), the MM-4 group, is for Σ_MM only, and its cell I-9 is open at Q-RED R-2 and R-3 and its import
check. AOP-INTERFACE-2 decided FP-4 relations, not W₁-laws. For T_R to leave 𝒦_1 on W₁ through (b), the
available operations would have to include the Hadamard and sharp Z and X reads on the ball; sharp readout
is AOP-INTERFACE-2's C-a(sharp), recorded as undetermined. A ball-shaped state space supplied as input is
the qubit's state space, so a removal reached through it would meet summary rule 2 (quantum structure
entering a hypothesis's statement).

**Cell: OPEN (conditional).** No Q1-C cell changes at recorded standing. First unsupported links:
C-a(sharp) (mathematical, undetermined in AOP-INTERFACE-2) and the extension input itself (physical: not
supplied; IMPORT-flagged as quantum kinematics). REMOVES (summary rule 3) is not reached.

### 3.4 OB-1 cells

| Class, direction | Content | Label |
|---|---|---|
| 𝒜_G, (C) | exact removal at r = 0 by Main:494, :530, :610 from supplied data; r* = 0 attained (four-state diagonal carrier, K-TOY) | TARGET-CLASSICALIZED at r = 0, as a representation; void (D1) |
| 𝒜_a^free, (C) | r*₁ = 0 (K-TOY); coverage not decided, not targeted | void (D1) |
| 𝒜_a^DIM, (C) | g(r, 1) > ε whenever r_P + r_I + ε < 1/4 (exact s-form threshold, also over all of W₁ without composition); with composition also whenever 22r_I + 9ε < 1/4, any r_P; r*₁ ≥ 1/4 in r_P + r_I, = √2/4 on the preparation axis, in [1/√2, ‖L_z − L_{(x+z)/√2}‖_⋄] on the instrument axis; joint frontier OPEN | PERSISTS for s < 1/4; OPEN between the s-form bound and the r-form frontier; void (D1) |
| 𝒜_a^E2 (𝒦_1^E2), (C) | g(r, 1) > ε whenever r_P + r_I + ε < (2 − √2)/8; single-shot threshold in [(2 − √2)/8, 0.1376], exact value OPEN; (2 − √2)/4 exactly with preparations fixed at the target states; sequences OPEN | PERSISTS for s < (2 − √2)/8; OPEN above; void (D1) |
| 𝒜_a, extensions (b), (c), (C) | not decidable at recorded standing | OPEN (conditional) |
| 𝒜_a, (S) | exact per family (δ-record N3); history level at its standing | not targeted |

Inputs and standings: N-ceil and N-ceil-dyn [P-rec], conditional on H-obs for the physical observer; Lemma E2
at its record's status; AOP-INTERFACE-2 at its preserved standing. No input is upgraded.

***

## 4. CK-3: OB-2 (Q2b, Q2-S) and Q-TRANS

### 4.1 Q2a re-stated (plan-time, re-derived in §2.1)

Under D, for every fixed finite carrier with |C| = |C_V|·e^c states and r_P + r_I < 1/2:
K_max ≤ (log|C| + log(1/(1 − ε)))/log(1/m), m ≤ 1/2 + r_P + r_I. This is linear in c and coincides with the
existing bound of `papers/Structure.md:1214` (§1).

### 4.2 Q2b, OB-2 under D^w (H-RES-O)

**Upper bound [EA].** For a carrier with bijection φ, K-PAR fails it at K = 2·ord(φ) whenever
ε < (1 − ρ^{2·ord(φ)})/2, ρ = 2(r_P + r_I) < 1, for every w ≥ 2. ord(φ) is the least common multiple of
the cycle lengths, which is at most the largest product of positive integers summing to |C|, and that
product is at most 3^{|C|/3}. Hence, for ε < (1 − ρ)/2,

  K_max(ε, c, w) < 2·3^{|C_V|·e^c/3}  for every w ≥ 2.

No sharper test was established within the budget.

**Lower bound [EA].** Let the hidden sector hold a string s ∈ {0, 1}^K and a counter i ∈ ℤ_K, with
|C_H| = K·2^K, and let the visible sector be one bit o. Put φ(o, s, i) = (o ⊕ s_i, s, i + 1). This is a
bijection, since it XORs the visible bit with a function of the hidden state and permutes the counter. With
the product prior o = 0, s uniform and i = 0, the visible bits after steps 1, …, K are the prefix XORs of s,
which are independent and fair. So D_K = 0 against the nominal law (q = 1/2, which lies in every E_r), for
every observer, every w and every ε ≥ 0. Hence

  K_max(ε, c, w) ≥ max{K : K ln 2 + ln K ≤ c}  for every w,

which is linear in c, the same order as the D bound.

**Superlinear lower bound: OPEN.** A reversible carrier implementing a space-bounded pseudorandom generator
would give K_max growing faster than linearly in c for fixed w and ε: a single bijection can XOR the visible
bit with G(seed)_i ⊕ G(seed)_{i+1}, as in the construction above, at capacity c = seed length · ln 2 + ln K.
The seed length that such a generator needs is the content of Nisan (1992), which the plan names. Its text
was not accessible first-hand during execution (publisher access requires authentication), so it remains
[L] and supports nothing; secondary descriptions were not used.

**Cell.** Bracket, shown for the passive W₂ protocol (adaptive variants are not covered):
max{K : K ln 2 + ln K ≤ c} ≤ K_max(ε, c, w) < 2·3^{|C_V|e^c/3} (w ≥ 2, ε < (1 − ρ)/2). OPEN between the bounds. First unsupported link: a first-hand source, or a derivation here,
for a generator fooling width-w observers with seed length o(K) (mathematical).

### 4.3 Q2-S, OB-2 soundness for fixed-basis records

`finite_horizon_equivalence` [K] is stated for each K. Its (D ⇒ Q_fb) witness, `D_imp_Qfb`
(`OIBridge/Equivalence.lean`:294), builds Q with `Bas = V × R.Hid`, `U = permMatrix R.step.symm`,
`init = R.init` and `read = Prod.fst`. The structures `RevReal V K` and `QfbReal V K` carry K only as an
index: no field depends on it (:157, :190). A fixed carrier (Hid, step, init) is therefore a `RevReal V K`
for every K, and the witness has the same data at every K. So one quantum system of fixed dimension
d′ = |C_V|·|C_H|, the permutation unitary U_φ with the carrier's initial law in the configuration basis and
a projective configuration-basis read at every step, reproduces the passive record law exactly at every
horizon.

**Cell: (S) is uniform for passive fixed-basis records; as a uniformity-in-K (CR-UN) cell its label is
void (D1), with this content kept.** Support: [K] at each K, with the K-independence of the witness read
from the proof term [PD], not from a kernel statement quantified over K. The initial law may
correlate the visible and hidden coordinates. Interventions (W₂'s adaptive variants) are outside this check.

### 4.4 Q-TRANS (§A.31)

- **(i) Do consistent calibration and complete experiments raise r*_O above its single-shot value for
  OB-1?** The exact single-shot s-form value is 1/4. Complete experiments do not raise it for a class whose
  sequence families need not compose, which is T_R's recorded standing (§3.1(b)). Under composition they
  remove the preparation-only route (r_I ≥ 1/88 needed, any r_P; §3.1(c)). Consistent calibration changes
  none of these bounds (each holds protocol by protocol). **ELABORATING:** sequence witnesses bind a native
  class only through structure rule (c) (AW-FP-1). The corpus already records that history-level results
  need rule (c) (δ-record F3; APPROX-2 PLAN lines 40 and 43); this result supplies the OB-1 instance and its
  thresholds. The favourable reading was
  pressure-tested by constructing the non-composing two-state model that attains 1/4 on all of W₁.
- **(ii) Do the D^w margins of bounded observers differ from the D margins for OB-2?** Under D, K_max is
  at most linear in c (Q2a). Under D^w the established bracket runs from linear to doubly exponential in c,
  and whether K_max is superlinear for fixed w is open (§4.2). **BORDERLINE:** the upper bounds differ; the
  lower bounds do not yet.
- The Lipschitz statement is not counted.

### 4.5 OB-2 and OB-3 cells

| Obstruction, metric, direction | Content | Label |
|---|---|---|
| OB-2, D, (C) | K_max ≤ (log|C| + log(1/(1 − ε)))/log(1/m) for r_P + r_I < 1/2; for 𝒜_G removal at each fixed K with c(K) linear in K (Main:610) | HIDDEN-BY-HORIZON; 𝒜_G: REMOVED-AT-FIXED-HORIZON; both void (D1) |
| OB-2, D^w, w ≥ 2, (C) | not uniform (K-PAR); bracket of §4.2 | HIDDEN-BY-HORIZON, void (D1); K_max bracket OPEN |
| OB-2, (S), fixed-basis passive records | uniform, d′ = |C| (§4.3) | void (D1) |
| OB-3, 𝒜_G, (C) | K-REM content | control; reading (B) of D3 |

***

## 5. CK-4: per-obstruction verdict table and summary

Coverage (C) and soundness (S) are kept apart. TARGET-CLASSICALIZED is never counted as quantum operational
equivalence. Every negative is scoped to: its realization class and carrier constraint; the stated access
or extension; its witness family; its metric (D or D^w); the resolution model of §3 of the plan; and
non-drifting, history-independent deviations. No negative extends to every observer-level extension or to
protective or error-correcting mechanisms outside its hypotheses. "void (D1)" marks a CR-RH or CR-UN label
voided by the K-CAL and CC-COH failures (§2.3); the quantitative content beside it does not use the label rule.

| Obstruction / class / metric | Dir. | Label (§5.2) | r*_O, thresholds, K_max, c(K) | Load-bearing hypotheses (support: math / phys / emp) | Provisional on inputs |
|---|---|---|---|---|---|
| OB-1 / 𝒜_G / D | C | TARGET-CLASSICALIZED at r = 0, representation from supplied data; void (D1) | r* = 0, attained | supplied quantum data (IMP-3) | no |
| OB-1 / 𝒜_a^free / D | C | not decided, not targeted; void (D1) | r*₁ = 0 (K-TOY) | — | no |
| OB-1 / 𝒜_a^DIM / D | C | PERSISTS for r_P + r_I + ε < 1/4; OPEN above; void (D1) | s-form threshold 1/4, exact (single shot and all of W₁ without composition); with rule (c): also 22r_I + 9ε < 1/4 suffices, any r_P; r*₁ ≥ 1/4 (r_P + r_I), √2/4 on the preparation axis, [1/√2, ‖L_z − L_m‖_⋄] on the instrument axis | H-RES-P, H-RES-I, H-RES-M: consistent / PARTIAL / OPEN; H-obs for the physical observer (open); ι-DIM (vacuous for the second-order update) | no (all inputs on `main`) |
| OB-1 / 𝒦_1^E2 / D | C | PERSISTS for r_P + r_I + ε < (2 − √2)/8; OPEN above; sequences OPEN; void (D1) | single-shot threshold in [(2 − √2)/8, 0.1376], exact value OPEN; (2 − √2)/4 exactly with preparations fixed at the target states | E2's hypotheses (one linear L on every density matrix, not per context or history; P-CONF∞; H4; H-IND; E1) at E2's record status | no |
| OB-1 / 𝒜_a + ext. (b), (c) / D | C | OPEN (conditional) | — | extension inputs not supplied; C-a(sharp) undetermined | no |
| OB-1 / 𝒜_a / D | S | exact per family (N3); history level at its standing | — | product prior, ledger items as in N3 | no |
| OB-2 / any fixed finite carrier / D | C | HIDDEN-BY-HORIZON (r_P + r_I < 1/2); void (D1) | K_max ≤ (log|C| + log(1/(1−ε)))/log(1/m) | H-RES-P, H-RES-I (as above) | no |
| OB-2 / 𝒜_G / D | C | REMOVED-AT-FIXED-HORIZON; void (D1) | c(K) linear in K, growing in 1/ε (Main:610; exact-arithmetic hypotheses) | supplied data | no |
| OB-2 / fixed carrier / D^w, w ≥ 2 | C | HIDDEN-BY-HORIZON; void (D1) | passive W₂: max{K : K ln 2 + ln K ≤ c} ≤ K_max < 2·3^{|C_V|e^c/3} (ε < (1−ρ)/2); interior OPEN; adaptive variants not covered | H-RES-O: consistent / ABSENT (rests on (xv)) / OPEN; H-RES-S likewise | no |
| OB-2 / fixed-basis passive records | S | uniform; void (D1) | d′ = |C_V||C_H|; K-independence of the kernel witness read from the proof term [PD] | none beyond the carrier | no |
| OB-3 / 𝒜_G / D | C | control (K-REM) | N(r_S) finite at r_S > 0; continuum: REMOVED-AT-FIXED-HORIZON at ε > 0 under reading (B), PERSISTS at ε = 0 | Main:572's imported unboundedness [55]; Main:610's exact-arithmetic hypotheses | no |

H-CAL: consistent / UNDETERMINED / OPEN; voided as a load-bearing hypothesis by the K-CAL failure (§2.3).
None of the bounds in §3 uses it.

**Capacity scaling.** OB-2 under D: log|C| ≳ K log(1/m) − log(1/(1−ε)) is necessary. OB-2 under D^w: the
established sufficient capacity is K ln 2 + ln K; whether o(K) suffices for fixed w is open. 𝒜_G (Main:610):
net size exp(O(m d⁴ log(2K/ε))) and seeds K log G, G = ⌈2K(m − 1)/ε⌉.

**Summary line (first match of PLAN §7.2).**

1. **VOID** — fires. Controls K-CAL (wholly) and CC-COH (for ε < sin²(2θ)/2) fail at Q-DEF through the
   label rule's precedence (D1). A failed control voids what it names: H-CAL and every CR-RH and CR-UN cell.

For the record of the remaining conditions, not as a verdict: rule 2 (CIRCULAR) was checked and does not
fire (no quantum structure enters a hypothesis of §4; no per-protocol calibration is presented as
consistent; 𝒜_G results are printed as representations). Rule 3 is not reached (no Q1-ext cell is
REMOVED). Rule 4's condition holds: the Q1-C frontier, the E2 single-shot value and sequence cell, Q1-ext and the Q2b interior are
OPEN.

**The table, not the summary line, is the verdict.**

## 6. First unsupported links

- **Verdict level (mathematical, plan definition).** §5.2's first-match order places PERSISTS before
  HIDDEN-BY-HORIZON and HIDDEN-BY-CALIBRATION, so the labels two controls require are unreachable (D1). The
  related defects D2 ("no removal below r*_O" holds only at ε = 0) and D3 (𝒦_3's parameter N unfixed) bear on
  the same section. Repair needs a new plan revision and acceptance; it is not made here.
- **Q1-C (mathematical).** The r-form frontier off the preparation axis: a diamond-norm optimization over
  qubit instruments (a computation, not authorized).
- **Q1-C under composition (mathematical, input).** Structure rule (c) for T_R (δ-record F3, open).
- **Q1-E2 (mathematical).** The exact single-shot value over free preparations, between (2 − √2)/8 and
  0.1376 (an optimization over preparations and jointly measurable reads); and a statement on
  post-measurement states under E2's encoding, for sequences.
- **Q1-ext (mathematical / physical).** C-a(sharp); the extension inputs are not supplied.
- **Q2b (mathematical).** A generator fooling width-w observers with seed length o(K), from a first-hand
  source or derived here.
- **Physical (separate from the above).** H-RES-P, H-RES-I, H-RES-M are PARTIAL physically; H-RES-S and
  H-RES-O have no independent physical justification beyond the stipulated (xv); H-CAL is UNDETERMINED. No
  resolution value is sourced; physical measurement sourcing remains NOT PASSED.

## 7. Input trace (§A.42 item 8)

| Reference | Used for | Class |
|---|---|---|
| #914 comment 7366688339 | execution authorization, OQ2 decision | provenance |
| #914 c.7359862656, #1216 c.7285202890 and the other comments PLAN §12 lists | authority and scope | provenance |
| `papers/Main.md` at `D` (lines in §1) | reused lemmas and obstructions | support on `main` |
| `papers/Structure.md:1214` at `D` | prior entropy bound (Q0) | support on `main` |
| `OIBridge/Equivalence.lean`, `OIBridge/EquivalenceChain.lean` at `D` | Q2-S | support on `main` [K] |
| δ-record, unit 2, APPROX-2, Lemma E2, AOP-INTERFACE-2, OI-PE-1 records at `D` | inputs at their standing | support on `main` |
| Nisan (1992) | named for Q2b; not read first-hand | supports nothing |
| PR #1738 | landing route | provenance |

No input is upgraded. No off-`main` content supports any statement here.

## 8. What this result does not establish

- It sources no physical resolution and does not decide on which side of any threshold physical apparatus
  lies.
- It derives no quantum structure; 𝒜_G results are representations from supplied data.
- It adopts no hypothesis, posit or extension input, and changes no manuscript.
- It does not amend the plan. The defects D1–D3 are disclosed for a future revision, which would need its own
  acceptance and approval.
- It is a model-written paper result pending the independent result review the plan requires.
