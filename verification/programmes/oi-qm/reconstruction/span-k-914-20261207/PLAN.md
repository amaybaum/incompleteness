# SPAN-K (#914, #1147, #1794): retention span of a fixed k-site holder, Lean-first (plan, draft)

**Status.** Unit plan, not authorized; successor to MEAS-REC (T5, general k, open). Planning only under #914 c.7461487579; Lean-first per c.7465078572, c.7465392532. No posit, manuscript, frozen-record or status change.

**Goal link (§A.47).** #914, through #1147 and #1794 (Q1: what limits embedding puts on measurement). The unit decides how long a fixed holder of k sites can keep a record under additive second-order updates with free states, and which hypotheses that bound needs. Scope: only fixed holders. Owner direction c.7465392532 makes same-holder retention a sufficient criterion for this bounded investigation, not a universal one. Moving holders are MEAS-MOVE's.

## 1. Why, and what the probe changed

MEAS-REC proved σ ≤ 1 at k = 1 (onto coupling, free states) and computed σ ≤ k on the ring for L = 3..8. The probe shows **σ ≤ k is false for general additive second-order updates**, so the plan targets the bound the probe supports and keeps σ ≤ k as a ring question. The violations found break translation invariance; the native ring question is SK4.

## 2. Exploratory probe (probe `span-k-probe/`, session-local, label exploratory, not evidence)

Exact GF(q) linear algebra: W_w is the space of functionals supported on the holder H from s through s + w; σ is the largest w for which some element of W_w is supported on T = Hᶜ at time 0.

- **Controls.** C-REPLAY and C-BRUTE (§5) pass on the probe code.
- **Ring, every shape** (q = 3, 5: L ≤ 12; q = 7: L ≤ 10): maximum k for L even and k odd, k − 1 otherwise, attained by an interval. q = 2: irregular, every entry ≤ k.
- **General updates: σ ≤ k refuted.**
  - Just under 1 % of random F over GF(3), GF(5) have σ > k.
  - Smallest: path on three sites, q = 3, holder {1, 2}: σ = 3 = 2k − 1 (brute force).
  - Path with holder its last k sites: σ = 2k − 1, k = 1..6, q = 3, 5.
- **Holder-only chain.** W_w shrinks strictly until it stabilizes at an index ν_H.
  - In 1,000 random systems, σ ≤ ν_H − 1 ≤ k + dim N_H − dim W_∞ ≤ 2k − 1, with no violation. Here N_H is the left kernel of the coupling F_HT into the holder.
  - When N_H = 0 (the coupling from T onto H is jointly surjective), σ ≤ 1 for every k (401 cases).
- **Ring intervals.** ν_H − 1 = 2⌈k/2⌉ − 1 for k ≤ L − 2 (computed for L = 6..10, q = 2, 3), which is the even-L maximum. Information enters at two boundary sites.
- **Holder chain not enough on the ring.** Holders whose complement is two sites at even separation have ν_H − 1 = k + 1 at L = 6, k = 4 (σ = 1) and L = 10, k = 8 (σ = 5, 3), not at L = 8: ring σ ≤ k for every shape needs M1's time-0 clause.
- **Onto coupling.** See SK5; over ZMod 4, 104 sampled non-onto single-site systems give σ = −1.

## 3. §A.19 search (reused, not re-proved)

- `ObsFoundRecord.lean` (on `main`): `HoldsRecord`, `lin_rec`, `const_sup_iff`, `no_eternal_record` (no record at a multiple of the period), `decoupled_no_record`.
- On `main`: `leap`, `leapEquiv` (`OIBridge.SecondOrderCircuit`); `leapHom`, `waveHom` (`ObsFoundRecord.lean`).
- MEAS-REC `MeasRec.lean` (branch `research/meas-rec-914-20261206`, 26ca2ee1): `holds_mod`, `holdsRecord_iff_pairs`, `site_three_core` (the k = 1 argument, which is the N_H = 0 case of §4's recursion), `site_span_le_one`, `ring_coupling_onto`, `T1_measures_iff`, `window_span_arranged`.
- RET-COST `RetCost.lean` (245fe5e7): `Kwin`, `Kinf`, `add_no_bounded_eternal` (pattern for SK1; cited, not imported).
- Literature: SK1-SK2 are observability-index (Krylov chain) facts for linear systems; novelty is claimed only for the M1-M3 reading.

## 4. Lean targets (module `SpanK.lean`, importing `MeasRec.lean`)

Each target is one-directional unless both directions are named (§A.34).

- **SK1, stabilization bound (general).**
  - Hypotheses: φ an additive bijection of a finite abelian group S; holder o additive; every state free (P = Set.univ), which `window_span_arranged` shows cannot be dropped; G_w = Σ_{j≤w} φ^{-j}(ker o), whose annihilator over ZMod p is §2's W_w; ν the least w with G_w = G_{w+1} (ν = ν_H when o is the holder projection).
  - Claim: if `HoldsRecord` holds at every t in [s, s + ν], it holds at every t ≥ s, and so, by `holds_mod`, at time 0. That contradicts M1's time-0 clause. Hence σ ≤ ν − 1.
  - Stabilization lemma first: G_{w+1} = G_w implies G_{w+2} = G_{w+1}.
- **SK2, size bound (second-order, prime field).**
  - Setting: `leap F` over ZMod p, every state free; dim W_1 = k + dim N_H and the drops are strict until W_∞ (SK1's lemma), so ν_H ≤ k + dim N_H − dim W_∞ + 1. So σ ≤ 2k − 1 for every k-site holder (σ = −1 when dim N_H = k). Separately, by the recursion of `site_three_core`, W_2 = 0 and σ ≤ 1 whenever N_H = 0 (any k).
  - Fallback: index form (`Nat.card`), as RET-COST used.
  - Stretch: a version over general finite Q, with composition length in place of dimension.
- **SK3, sharpness of 2k − 1.**
  - For every k and prime q, on a path of n ≥ k + 1 sites with the holder at its last k sites, σ = 2k − 1 (computed q = 2, 3, 5).
  - Witnesses: one record held on [s, s + 2k − 1], for the lower bound, and SK2, for the upper bound.
  - Instances k = 1..3: the lower bound by explicit decoders, the upper bound by SK1 with ν computed.
- **SK4, ring.**
  - (a) For an interval with k ≤ L − 2, ν − 1 = 2⌈k/2⌉ − 1, so σ ≤ k, and σ ≤ k − 1 for even k. This is a light-cone computation; k = L − 1 also matched in computation (L = 4..8, q = 3).
  - (b) Sharpness: for an interval, L even, k odd and q odd give σ = k: lower bound by a witness extending `T4_cur` and `T4_prev`, to be extracted; upper bound by (a).
  - (c) L odd gives σ ≤ k − 1. This needs M1.
  - (d) σ ≤ k for every shape. This needs M1, since SK1 alone gives k + 1 for the even-gap shapes at L = 6 and 10.
  - (a), (b) main; (c), (d) stretch.
- **SK5, onto coupling.**
  - (a) Over ZMod p it is removable at k = 1: a coupling that is not onto is zero, so the site is decoupled and σ = −1.
  - (b) Over a general Q it is necessary. The countermodel is (ZMod 3)² on two sites: a record held at three consecutive times (σ ≥ 2) suffices, by explicit decoders; σ = 3 is the ungrouped path's value (SK3, k = 2).
  - (c) Over ZMod 4 or ZMod p² the question is open, with no countermodel found.

## 5. Controls and countercontrols (run first)

| Control | Required outcome |
| --- | --- |
| C-REPLAY: unit script against MEAS-REC `sigma.out`, `any` class minima and maxima, L = 3..8, q = 3, 5 | identical |
| C-BRUTE: chain spans against partition brute force (ring L ≤ 5; path k = 2, 3; 3-site counterexample) | identical; the ZMod 4 sample is brute force alone, reported as X |
| K-k1: SK2 at N_H = 0 over ZMod p recovers `site_span_le_one` for ring sites | proved |
| K-PATH2: path 0–1–2, q = 3, holder {1, 2} | f = p₀ held at t = 2..5, by explicit decoders; ν = 4 and SK1 give σ ≤ 3 |
| CC-M1: drop M1's time-0 clause (ring, k = L − 1, where dim W_∞ > 0) | some record is held at every t, so the bound fails; M1 is load-bearing |
| CC-MUT: SK1 with ν − 2 in place of ν − 1 | fails on the path family |
| CC-q2: ring q = 2 table | recorded; no parity claim |

## 6. Decision rule and verdict templates

Verdicts are generated from kernel status and computed booleans over green controls; a failed control voids its dependents.

- **Labels.**
  - Targets: proved (K); refuted (counterexample named, K or X); open (strongest proved weakening stated).
  - Computations: X, within the sizes computed only.
- **Templates.** "SK{n} {label}: {statement as proved}; hypotheses {list}; names {theorems}." "General σ ≤ k (any additive coupling F, boundaries included): {label} ({witness}); strongest bound proved: σ ≤ {bound}." "Ring, all shapes: {label}; computed L ≤ {L}, q ∈ {qs}."

No verdict states the ring bound for shapes that were not proved, or the general-Q onto result for cyclic Q.

## 7. Record, branch, trace

- **Record.** `verification/programmes/oi-qm/reconstruction/span-k-914-20261207/`: `PLAN.md`, `RESULT.md`, `lean/SpanK.lean` (.out), `comp/spank.py` (.out).
- **Branch.** `research/span-k-914-20261207`, cut from the MEAS-REC head 26ca2ee162ead60560a3444b73a9bce95c42a651.
- **§A.42 item 8.** MEAS-REC `MeasRec.lean`, `sigma.out`: support off `main`, closed by landing with or after MEAS-REC. `ObsFoundRecord.lean`, `OIBridge.SecondOrderCircuit`: support on `main`. RET-COST, MEAS-MOVE, #914 comments: provenance (owner directions quoted).

## 8. Risks, resources, stops

- **Risks.** Linear algebra over ZMod p may be heavy; general-k SK3 or SK4(a) may resist (fallback: `decide` instances plus X); SK4(c)-(d) need a time-0 argument not yet identified.
- **Assumption most likely wrong.** That the holder chain is the mechanism; on the ring the time-0 clause carries parity and the even-gap shapes.
- **Resources.** One writer; `lake env lean` as for MEAS-REC; computations under 15 minutes in total (L ≤ 12); one independent non-author review.
- **Stops.** A wrong control outcome; a definition change after a result; a provenance anomaly (§A.26); any step toward moving holders or outside scope.
