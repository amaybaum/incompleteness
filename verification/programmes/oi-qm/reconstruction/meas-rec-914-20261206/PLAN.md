# MEAS-REC (#914): recorded measurement as a capability (M1)-(M3), Lean-first

**Goal link (§A.47).** #914, #866, #1147, #1794 (owner's Q1: can ordinary physical systems measure, and what limits follow from embedding?). The unit decides which conditions make (M1)-(M3) realizable, which hypotheses are removable, and which MEAS-EXIST items change.

**Authority.** Owner directions #914 c.7465023033, c.7465056591 (M1-M3; do not exclude wires) and c.7465078572 (Lean-driven default); criterion (a)-(c) of c.7463632907. No posit-ledger change (§A.50 items 2, 6 do not apply); the criterion's reading is the owner's.

## 1. Question

For an update φ, a support P, a target T with quantity f and a holder o: when do (M1)-(M3) hold with (a)-(c), and which of copying, blankness, readiness, longer persistence and reuse does a measurement need?

## 2. Starting point reused

- `ObsFoundRecord.lean` (record `observer-foundations-1794-20261206`, on `main`): `HoldsRecord`, `lin_rec`, `const_sup_iff`, `no_copy_unready`, `no_eternal_record`, `decoupled_no_record`, `control_copy_swap`, `ring_half_turn_swap`, `ring_half_turn_succ`.
- MEAS-EXIST `comp/` (off `main`): E1-E3 arrangements and controls, for discovery and item re-evaluation. RESULT §11's copy-based verdicts are kept as the sufficient copy route, not redone.

## 3. Capabilities mapped to definitions (new module `MeasRec.lean`)

| Capability (owner) | Formal clause |
| --- | --- |
| Acquisition by interaction (required) | M1: target coordinates T stated, f factoring through T on P; at time 0 neither o nor the complement of T determines f on P; `HoldsRecord φ o P s f`. `NoPrior` (each time-0 fibre of o meets every f-class) is a named strengthening, reported separately |
| Retention until accessible readback (required) | M2(w): the same holder o records f at every t in [s, s+w], with w >= 1 stated with the arrangement before evaluation; the largest such w (span σ) is reported for every case |
| Distinguishes two conditions (required) | M3: ∃ x y ∈ P, f x ≠ f y |
| Statistics not built in, (c) | `derived_stats` (immediate from `HoldsRecord`; a lemma, not a target): the decoded law is the pushforward of every law on P under f; (c1)-(c3) stay MEAS-EXIST's checks, rerun unchanged |
| Same update, no private access, (a) | φ is the only dynamics; o is a coordinate projection; no write after time 0 |
| Blank holder; copying; repeated use; reuse | not in M1-M3; removability is a target |

No clause excludes wires as components: a wire delivering into a holder that retains the record passes. A bare wire, each cell holding a record for one instant (σ = 0), fails M2(w) for every w >= 1, as c.7465023033 requires of a plain wire.

## 4. Hypotheses (property first; support levels)

- **H-acq.** Measurement is (M1)-(M3), without copying, readiness, longer persistence or reuse. Mathematical: T2-T4. Physical: owner's direction; the plate. Empirical: none distinctive.
- **H-acc.** An embedded access is an interaction under φ lasting at least one step, during which the record stays in the holder: M2(w), w >= 1. Mathematical: definitional. Physical: follows from (a). Empirical: none. w = 0 admits the bare wire and is reported as a diagnostic only.

## 5. Targets (Lean, kernel-checked; strongest first)

Main discovery targets: T1 and T5.

- **T1. Additive window characterization.** For additive φ on V × (A × E) with T = A free: M1-M2(w) hold for f iff f is nonconstant and constant on the cosets of the join over t in [s, s+w] of K_t = {a | M_t a ∈ range B_t + range N_t} (drop B_t for a ready holder, N_t for an arranged environment); some nonconstant f is realizable iff that join is proper (from `lin_rec`, `const_sup_iff`). The general-φ fibre form is `holdsRecord_iff_fibre`, not a target.
- **T2. Copying is sufficient, not necessary** (a corollary of the definitions and `control_copy_swap`, not a discovery target): a copy retained over [s, s+w] gives M1-M2(w); a triggered swap gives them with no copy.
- **T3. Readiness trade-off** (a corollary of the kernel-proved `no_copy_unready`). For surjective φ with a free holder and environment, every M1-M3 measurement of a nonconstant f is destructive: the rest does not record f. Conversely a free holder suffices for destructive measurement (T4). Readiness is needed for copying, not for measurement.
- **T4. Native constructive existence.** On `leap (waveHom 1 L q 1)`, L even, q odd, every site free except a blank holder if stated: for every region T with T ∩ (T + L/2) = ∅ and every nonconstant f of T's initial pairs, R = T + L/2 meets M1 at s = qL/2 and no site outside R then records f (`ring_half_turn_swap`). M2(1) holds on [s, s+1] for f of T's current slots and on [s-1, s] for f of its previous slots (`ring_half_turn_succ`); a single-site f reading both slots is held at s alone (exploratory enumeration, L = 4, 6, q = 3). Its reading as a substratum measurement is conditional on posits (viii), (x), (xiii), (xvi) with an odd alphabet q (the half-turn fails at q = 2, Main's displayed instance; `countercontrol_half_turn_q2`).
- **T5. Persistence beyond one access is removable; retention is bounded.** T4 needs span 1. Sharp bound target: the largest σ for a fixed k-site region of the native ring and a nonconstant f, versus k, L and q, split by slot class (f reads current slots only, previous slots only, or both). Enumeration first, then Lean; `no_eternal_record` is the known general bound.

## 6. Controls (kernel-checked, small explicit systems, `decide`)

| Control | Required outcome |
| --- | --- |
| Photographic plate: a clock coordinate of period n triggers one swap of the target into a blank holder | passes M1-M3 with σ = n - 1, destructive, single use |
| Wire plus holder: shift register delivering into a clock-triggered latch | passes |
| Bare wire: shift register, holder one cell, every s | σ = 0: fails M2(1); passes M2(0) (diagnostic) |
| Pre-correlated environment: f copied into the environment at time 0 and moved into the holder | fails M1 |
| Native half-turn (K-wire), single site | σ per slot class as computed |
| Unaffected holder (`decoupled_no_record`) | fails M1 |
| Holder = target at time 0 | fails M1 (o determines f at time 0) |
| Built-in statistics: decoder a function of a pre-set string independent of the target | fails M1 / `derived_stats`; K-hard, K-tuned rerun from MEAS-EXIST for (c1)-(c3) |
| Copy route: clock-triggered `freeAdd` (iterated `freeAdd` alone has σ = 0) | passes |

## 7. Decision rule

Verdicts are generated from kernel status and, for items, from the MEAS-EXIST check booleans with M1-M3 in place of (b), printed only if every control has its required outcome. Reachable labels per target: proved; refuted (counterexample named); open (strongest proved weakening stated). Per item: passes M1-M3; fails M1; fails M2; fails M3; fails (a); fails (c); undecided. Templates: "Under M1-M3 (w = {w}), item {n} {label} [{first failing clause}]; span {σ}." Verdicts are printed for w = 1 and, as a diagnostic, w = 0; whether w = 1 suffices goes to the owner with the σ table, and no item's status changes before that decision.

## 8. Items re-evaluated (computed, not predicted)

Items 1 (L = 6, P = 2 caveat tested), 2 (half-turn, `copy_cur`, window, `memory_reuse`; K-wire's σ goes to the owner), 4, 5, 25, 6, 12, 8, 9 and SC-04, each with σ.

## 9. First cheap check

Lean definitions and the plate, bare-wire and unaffected-holder controls by `decide`; then the σ enumeration for T5 on the half-turn.

## 10. Stops and scope

A wrong control outcome voids dependent verdicts; a definition change after a target result restarts the controls; a provenance anomaly (§A.26); a step outside scope. Existence only: not formation, typicality, Born statistics or quantum coverage; no manuscript, frozen-record or status edit.

## 11. Off-`main` references (§A.42 item 8)

MEAS-EXIST record and `comp/` (branch `research/meas-exist-914-20261206`, `86cfa831`; item arrangements, K-hard, K-tuned) and the Q-CON record (`4c75c7c9`; item 1, inherited): support off `main`, gaps closed by landing after or with them. `ObsFoundRecord.lean`: support on `main`. #914 comments: provenance.

## 12. Resources

One writer; `MeasRec.lean` checked as `ObsFoundRecord.lean` was (`lake env lean`); enumeration at MEAS-EXIST sizes; one independent non-author review.

## 13. Assumption most likely wrong

That M2(1) formalizes "retained long enough to be accessed". The bare wire separates w = 0 from w = 1; the native half-turn does not, since the second-order update holds each value at a site for two steps, so whether one step of retention suffices decides item 2 and goes to the owner.
