# G3-A/B/C Stage 0: duplicate-scope check and class fixing (#873)

**Status.** Stage 0 result, for one independent non-author review. Paper-only.

**Plan.** `PLAN.md` in this directory, accepted by the owner at `314b4e3c` with the A5 correction at `295e35b7` (#873 c.7441359325). Execution base: `main` at `63a7fc6320259a74d290446ee329805c30d468a2`. No record has landed on `main` since D (`git log 63a7fc63..origin/main` is empty).

**Goal link (§A.47).** #873: fixes, before G3-A starts, which questions remain open, the classes and criteria they are asked in, and the dependencies on other tracks.

Paths are under `verification/` unless they start with `papers/`.

***

## 1. Sources checked

- Every record cited in PLAN §1.1 exists on `main` at the base.
- Open pull requests on energy, conservation, geometry, clocks, structure formation, thermodynamic work, nonlinear rules, Ω_eff, vacuum energy and relativity. That is #1410, #1489, #1499, #1515, #1523, #1549, #1768, #1770, #1772–#1774, #1776–#1778 and #1780–#1782.
- Issues #873, #1245, #914, #1169, #1597, #1461 and #1112: bodies and recent comments.

## 2. Disposition of each sub-question

| Sub-question | Overlap found | Status | Disposition |
| --- | --- | --- | --- |
| A1(i) fundamental | None | — | KEEP |
| A1(ii) measured | Q2R-ENERGY-TRANSFER (#1709): "STOPPED AT SOURCE ADMISSION"; physical energy identification open | On `main`: `programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:23`, `:29` | CITE. Added to the plan's starting point (§4) |
|  | #1781 and #1778 (#1112): work in an annealer register; ideal thermal reset | Reviewed, open, **not on `main`**; queued for preservation (#1774 → #1778) | DEPENDS. A1(ii) uses only records on `main`. Where its answer needs these results, it stops and records the dependency (PLAN §8) |
| A1(iii) conserved | #1768 (reassessment, ROUTE-B.md) discusses uses of conservation | Writer's assessment, open, not for merge | KEEP. Not a result |
| A1(iv) zero point | #1778's sentence on an offset added equally to all logical states cancelling at switch-off | Model-level, not on `main` | KEEP. K-C2 already covers the transition-data statement |
| A2(i) phase structure | Q2R-ENERGY-TRANSFER: phase or complex-structure selection "Unevaluated" | On `main` (`RESULT.md:27`) | KEEP |
| A2(ii) approximate balance | None | — | KEEP (C-RND only, per PLAN rev3) |
| A2(iii) rounded rule | Q-P3 lane (#873 c.7123396974): planning only, no writer named, no work started. Its status note (G3-HCOUNT `NOTE.md` at `95a02691`) is not on `main` | Planning lane | KEEP, and A2(iii) takes over Q-P3's primary question (§3) |
| A2(iv) Q2R beyond the count | NL-ENERGY (in PLAN §1.1); Q2R-ENERGY-TRANSFER | On `main` | CITE both. E-g remains the open gap |
| A2(v) interface energy | None | — | KEEP |
| A3 | None | — | KEEP |
| B1 native geometry | #1772 (#1597): moving laboratory, timelike line and common cone | Reviewed, open, not on `main` | KEEP. #1772 is cited only once it lands. B1 asks how a candidate energy enters the causal cone and clock rate, which is G3's question; #1772 asks what a moving laboratory can read, without an energy |
| B2 stress and flux | None | — | KEEP |
| B3 rates and propagation | GR-PROJECTION (#1602): "The first unsupported GR link in this comparison is a calibrated assignment from the native state to the lapse" | On `main`: `audits/foundations/gr-projection-1602-20261202/RESULT.md:5`, `:51` | CITE. Added to the starting point (§4). It states B3's target from the GR side |
|  | UNIV-1: signals on pre-laid lines at speed 1/3, period-4 memory, every verified block non-interacting. MEAS-Q: the weight-1 delivery's two branches have periods 4 and 6, and its record is erased at t = 12, so these are a measurement transient, not standing objects. Both are obtained on ℤ³ at q = 2^16 on a uniform background | On `main`: `programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md:76-82`; `meas-q-20261120/RESULT.md:329-337` | CITE, for the class they were obtained in. Use on C-RND's tori needs that class to contain them |
|  | #1782 (#1597): prelaunch cycle fails within ticks 0–8; launch, motion and phase readback unreached. #1776, #1780. #1523, #1549 (NU9, unreviewed) | Open, not on `main` | DEPENDS. B3 on C-RND needs a structure whose rate can be read. That is #1597's question, and B3 waits for its result on `main` |
|  | #1773 (#1461, nonlinear feasibility for the fixed native rule); #1410 (rounded rule, neighbouring response); #1489, #1499, #1515 (NATIVE-UNIV structures on the rounded rule) | Open, not on `main` | No overlap: none states a conserved quantity, a balance law or a rate assignment. A2(ii), A2(iii) and B3 do not depend on them |
|  | #1774, #1777 | Open, not on `main` | No overlap with any sub-question |
| C1 | #1770 (lensing and Mannheim plan) | Open plan; lensing out of scope and blocked | KEEP |

No sub-question is answered on `main` in full, so none is removed. None is owned elsewhere as active work.

## 3. Q-P3

Q-P3 asks whether the rounded rule carries a real additive conserved E (#873 c.7123396974). Its outcomes are (E) an explicit conserved additive real energy, with proof; (X) a non-existence theorem for a stated class; (M) a precisely named missing native mechanism. The lane is planning only, with no writer and no work.

- **Primary question.** A2(iii) asks it on C-RND under PLAN §4.1's criteria and labels, which are stricter than Q-P3's (uniqueness, correspondence and K-TRIV). Under §5's finding, NATIVE-E is unreachable on C-RND, so PARTIAL-E is its highest label there. A2(iii)'s label is translated into Q-P3's outcomes by the fixed map below and recorded on #873 as Q-P3's answer **on C-RND only**.

  | A2(iii) label on C-RND | Q-P3 outcome |
  | --- | --- |
  | PARTIAL-E, whose candidate is exactly conserved on the torus and exactly additive (boundary terms of E-c and E-e equal to zero) | (E) |
  | PARTIAL-E whose candidate needs a nonzero boundary term | None. Q-P3 stays open; the candidate is reported with its boundary terms |
  | NONE-IN-CLASS | (X) for C-RND, for the quantities E-a to E-e describe: native, real, nontrivial, with a local density and current. A conserved additive quantity is covered only if A2(iii) proves on paper that it has a local current. That result is not imported from outside; without the proof, the (X) is stated for the narrower class |
  | NEEDS-PREMISE or NEEDS-IMPORT | (M), naming the premise or the §3 item |
  | OPEN | None. Q-P3 stays open |

- **Class.** C-RND is the rounded rule on the tori the G3-W1 classes use (`programmes/gravity/drafts/g3-w1-20261120/`). Q-P3's class is ℤ³ and its checkerboard-compatible periodic quotients. A2(iii)'s answer covers Q-P3 only on C-RND, and Q-P3 stays open on ℤ³ and on every other quotient. Q-P3 also requires a class strictly larger than those already excluded or reduced (G3-W1's 47 classes and G3-HCOUNT §2.2). The G3-HCOUNT record (`NOTE.md` at `95a02691`) is not on `main`, so that comparison cannot be checked from `main` (§A.42 item 8). A2(iii) states its candidate class explicitly and compares it with G3-W1's classes on `main`. It makes no claim about G3-HCOUNT §2.2.
- **What A2(iii) does not take over.** Q-P3's secondary question, whether a weaker object suffices for GR:58's counting step, is not a G3-A question. It stays with the Q-P3 lane, unexecuted.
- **Downstream consumers.** GRAV-PHYS's labels that depend on Q-P3 are noted as consumers of the translated outcome. They are listed in `programmes/gravity/grav-phys-873-20261130/VERDICT-S5.md:50-60`; the conditional labels are at `CHECKPOINT-S4.md:84-124`, including R4.2. They are not re-evaluated here.

## 4. Additions to the starting point

These records on `main` are added to PLAN §1.1's inputs for the stages, with the same use rules:
- **A1(ii) and A2(iv):** Q2R-ENERGY-TRANSFER, `programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md:3`, `:23`, `:29`. Q2R's conservation and local balance stand at their mathematical scope. Physical energy identification and measurement sourcing are open, with sourcing NOT PASSED.
- **B1 and B3:** GR-PROJECTION, `audits/foundations/gr-projection-1602-20261202/RESULT.md:51`. The first unsupported link is a calibrated assignment from the native state to the lapse.
- **B3:** UNIV-1 `RESULT.md:76-82` and MEAS-Q `RESULT.md:329-337`, structures verified on ℤ³ at q = 2^16 and on `main`. MEAS-Q's periods are the delivery's branch periods, a transient.

## 5. Criterion parameters fixed before G3-A

- **E-f, admitted symmetry charges.** The set is empty in every class. In particular:
  - SM:292–296's mod-q E, Q_B and P_C are not real (K-TRIV) and are not admitted as charges.
  - In C-Q2R, NL-ENERGY's degree-≤2 result admits no second charge.

  Any further independent quantity found that meets E-a to E-e is the generalized-Gibbs ambiguity: E-f fails, and the candidate is at best PARTIAL-E. A charge can be added only by an owner decision made before G3-A starts.
- **E-g, the state-to-eigenphase map.** In C-LIN, C-RND and C-Q2R, the evolution on a finite torus is a permutation of configurations. A configuration is not an eigenstate. It spreads over the eigenphases 2πk/p of its cycle of period p, so it has no eigenphase of its own. Stage 0 takes the eigenvectors of U_φ as the states. On a cycle of period p these are the Fourier modes |c, k⟩ = p^(−1/2) Σ_j e^(−2πijk/p) |φ^j c⟩, with eigenphase 2πk/p, k = 0, …, p − 1. A candidate is evaluated on a mode by its expectation value. This is one choice of spectral functional. Stage 0 does not show that it is the only native one. The basis is part of the choice too: an eigenphase 2πk/p recurs on every cycle whose period is a multiple of p, so U_φ's eigenspaces are degenerate across cycles. Taking each cycle's own Fourier modes, rather than superpositions across cycles, fixes the supports.
- **E-g, the state set S_g.** On a torus of side L, S_g is the set of pairs of such eigenvectors satisfying:
  - their eigenphase difference, taken as its principal representative, has 0 < |Δθ| ≤ π/4, and δ = |Δθ|/π. Pairs with Δθ = 0 are excluded, since the relative error is undefined there;
  - in C-LIN and C-RND, every configuration in their support crosses no alphabet boundary (the T4d condition, `programmes/gravity/energy-inv-873-20261130/PLAN.md:77`). The support's gradient parameter η is the largest circular distance mod q between neighbouring site values, divided by q/2.

  In C-Q2R the spins are ±1. Neither the alphabet condition nor η applies there, and only the first condition defines S_g.
- **E-g, the comparison.** E-g holds when one constant `a_*` > 0, the same for every state pair and every torus, satisfies ΔE = `a_*` Δθ (1 + ε) on S_g. Write S_g(L; η₀, δ₀) for the pairs of S_g on the torus of side L with η ≤ η₀ and δ ≤ δ₀; in C-Q2R only δ ≤ δ₀ applies. E-g requires that, for every κ > 0, there are η₀, δ₀ > 0 and L₀ such that |ε| < κ on S_g(L; η₀, δ₀) for every torus of the class with L ≥ L₀. No order of limits is chosen, and the error is relative. `a_*` is not fitted to a candidate: its existence is part of what E-g asserts.
- **Stage 0 finding: under this map, E-g is not met by any configuration function in C-LIN, C-RND or C-Q2R.**
  - *Proof.* Every configuration of a cycle has amplitude of modulus p^(−1/2) in each of the cycle's modes. So the expectation of any configuration function f, conserved or not, in the mode |c, k⟩ is f's average over the cycle, the same for every k. Two modes of one cycle have the same support, so they meet the alphabet and η conditions together. Their difference in f is therefore 0.
  - *Small differences force long cycles.* Two modes with eigenphases 2πk/p and 2πk′/p′ and a nonzero difference have |Δθ| ≥ 2π/lcm(p, p′) ≥ 2π/(pp′). So a pair with 0 < δ ≤ δ₀ contains a cycle of period p ≥ (2/δ₀)^(1/2) in its support, and that cycle inherits the pair's η and alphabet conditions.
  - *Failure.* Take that cycle's modes k and k + 1. Their difference is Δθ = 2π/p, so δ = 2/p ≤ (2δ₀)^(1/2), with ΔE = 0 and hence ε = −1. Given any η₀ and δ₁ ≤ 1/4, take δ₀ = δ₁²/2. Whenever S_g(L; η₀, δ₀) is non-empty, S_g(L; η₀, δ₁) contains a pair with |ε| = 1. So if such windows are non-empty for arbitrarily small parameters on arbitrarily large tori, E-g fails.
  - *Vacuous case.* Otherwise, for some η₀, δ₀ the windows are empty on all large tori, and the requirement holds vacuously, with no content. Stage 0 fixes one disposition for this case: E-g is not met, because it cannot be tested on this set without a new premise. The label is at most PARTIAL-E, and the note names E-g as untestable there.
  - *Scope.* The argument uses neither q, nor the sides of the tori, nor how η behaves. At fixed q, η is discrete, so η → 0 forces η = 0, and spatially uniform supports are covered by the same two cases. Stage 0 therefore fixes no q-sequence or side-sequence for E-g. In both the failure and the vacuous case, E-g is not met.
  - *Relation to the main corpus.* This makes exact, for this map, the obstruction stated at GR:84-86: a conserved classical energy is constant on cycles, while the eigenphases within a cycle are distinct. K-A3 remains the separate control against reinstating the Gibbs-shell identification.
  - *Consequence for the labels.* In these three classes NATIVE-E is unreachable under this map. The best available label is PARTIAL-E, with E-g failing for the reason above. G3-A still decides E-a to E-f there, including uniqueness. Under the owner's reading at #873 c.7441516090, several independent quantities would be a physical selection problem, not an absence of energy.
  - *Other maps.* A different map from states to eigenphases, or a candidate that is not a configuration function (for example, an operator not diagonal in configurations), is outside PLAN §4.1's candidate definition. Using one is a new premise and leads to NEEDS-PREMISE, named. The correspondence question with content in these classes therefore sits at that premise. This finding is reported to the owner.
- **E-g, branch independence.** Any bound below π makes the principal representative of an eigenphase difference modulo 2π unique, so no branch of log U_φ is chosen (PLAN §3 item 9). The bound π/4 only delimits S_g. It does not exclude that the relevant difference is Δθ + 2πk. That is excluded by the limit δ → 0, along pairs whose differences tend to 0, and it is this limit that makes the comparison branch-free.
- **E-g on C-EMG.** In A2(v) the candidate is `a_*` Ω_eff itself, so E-g holds there by construction and does not discriminate, as T4a and T4c did not in ENERGY-INV. A2(v)'s label rests on E-a to E-f, and a pass of E-g there is not evidence of correspondence. η is not defined for C-EMG preparations, and E-g is not applied in C-EMG elsewhere.
- **Classes per sub-question.**

  | Sub-question | Classes |
  | --- | --- |
  | A1 | All classes, as a statement about criteria |
  | A2(i) | C-LIN, C-Q2R |
  | A2(ii) | C-RND |
  | A2(iii) | C-RND |
  | A2(iv) | C-Q2R |
  | A2(v) | C-EMG |
  | A3 | C-LIN, C-RND. AW-EI-1's exits are exits from class P, the integer rules of ENERGY-INV, so C-Q2R's spin rule is not in their scope |
  | B1–B3 | As PLAN §5 states, with B3 on C-RND waiting for #1597's result on `main` |
  | C1 | The classes where G3-B reaches label 4 or 5 |

## 6. Independence commitment (owner safeguard)

The owner's safeguards for G3-A are uniqueness, physical correspondence and independence. Owner `amaybaum`, WP-2 writer session, 2026-12-05T16:32:34Z:

> Independence: Do not choose the energy definition because it produces the desired gravitational behaviour or eliminates vacuum energy.

Under the plan as accepted:
- E-a to E-g, K-TRIV and the parameters of §5 are fixed by this stage. They are frozen from Stage 0's acceptance, before G3-A starts.
- G3-A's label in each class is recorded and reviewed before G3-B starts.
- No G3-A, G3-B or G3-C outcome reopens, revises or selects among the criteria, parameters, candidates or labels.

A change to any of them after Stage 0's acceptance needs an owner decision. The decision is recorded together with the outcome that prompted it. This adds no scope: it states the order the plan already fixes.

## 7. Coordination source

PLAN §1.3 quotes the owner's earlier proposed division. The coordination model in force is the owner's consolidation decision recorded at #914 c.7441426545, which supersedes c.7441326199. Claude is the writer for G3 and for #1597, #1461 and #1112. §1.3's operative content is unchanged: the plan builds no structure or clock mechanism of its own, and uses those tracks' results once they are on `main`.

## 8. Output: the confirmed list

| Sub-question | Status |
| --- | --- |
| A1(i)–(iv) | Proceed; A1(ii) uses only `main` |
| A2(i)–(v) | Proceed, with Q-P3's primary question taken over by A2(iii) |
| A3 | Proceeds |
| B1–B3 | Proceed after G3-A, per the plan's gate. B3 on C-RND depends on #1597's result on `main` |
| C1 | Conditional, as planned |

No premise is adopted. No forbidden input is used. No computation, and no change outside this directory.
