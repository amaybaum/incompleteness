# MEAS-MOVE: records preserved while they move between components (plan, draft)

**Status.** Unit plan, not authorized. Follow-on named in MEAS-REC RESULT §1 and §10. Lean-first; no posit or manuscript change.

**Goal link (§A.47).** #914, with #1147 and #1794. Decides whether (M1)-(M3) extend to records whose holder changes without admitting every transmission, and what "accessible as a record" means in a reversible dynamics.

**Owner direction.** #914 c.7465392532 (amaybaum, 2026-12-06T21:36:19Z): "Real physical memory can move information between different components while preserving the record"; "Do not impose an arbitrary minimum duration merely to exclude a particular transfer mechanism"; "Information is transmitted but never becomes accessible as a record" versus "Information is retained and can be accessed by another physical interaction". #914 c.7465056591 (amaybaum, 2026-12-06T21:13:46Z): "The distinction is functional, not structural".

## 1. Question

Define retention along a holder trajectory, with access by another interaction, functionally, not reducing to "the information is somewhere", and related to M2(w) by theorems.

## 2. Candidate definitions (fixed before any evaluation)

On `HoldsRecord φ o P t f` (`ObsFoundRecord.lean`) and M1, M3 of `MeasRec.lean`.

- **D0, trajectory.** `M2T φ o P s w f := ∀ t ∈ [s, s+w], HoldsRecord φ (o t) P t f` with `o : ℕ → S → V`.
- **D1, orbit of a declared translation.** D0 with each `o t` a region projection and `o t = o_s ∘ τ⁻¹^[t-s]`, `τ` in a group of lattice translations commuting with `φ` and declared with the system, quantified before `f` and `P`.
- **D2, access.** D0 along a region trajectory declared with the system (D1 orbits included), plus an access event: a reader `ρ : S → W` drawn from a family `𝔇` fixed per system before evaluation, and times `a ∈ [s, s+w]`, `k ≥ 1`, such that
  - (A1) `HoldsRecord φ ρ P (a+k) f`; (A2) `¬ HoldsRecord φ ρ P a f`;
  - (A3) screening: the reader's state at `a+k` is a function of `(ρ, o a)` at `a` on `φ^[a] '' P` (the stronger choice for `k > 1`).

  No minimum duration is imposed: `w = 0` with access at `a = s` is admitted.

`MeasT_i := M1 φ (o s) P πT πC s f ∧ D_i ∧ M3 P f`. Verdicts at w = 1 (owner decision, #914 c.7465392532), w = 0 reported separately. D2 is the actual-access reading; the modal reading (an added reversible interaction copies `f` into a blank reader at `a`) holds whenever `o a` holds `f`.

## 3. Expected structure and Lean targets

Exploratory; equivalences one direction at a time (§A.34); theorems quantify over every `𝔇`.

- **MM1 (joint holder).** `M2T φ o P s w f → M2 φ (fun y (i : Fin (w+1)) => o (s+i) y) P s w f` (the joint holder over the window), and `M2 φ o₀ P s w f → M2T φ (fun _ => o₀) P s w f`. This concerns M2 only: the joint holder can fail M1.
- **MM2 (relabelling).** If `τ` is a bijection commuting with `φ` and `o t = o_s ∘ τ⁻¹^[t-s]`, then `M2T φ o P s w f ↔ M2 (τ⁻¹ ∘ φ) (o_s ∘ τ^[s]) P s w f`; M1 is not preserved (on `bareWire`, `τ = φ`, the comoving holder is the target).
- **MM3 (collapse of D0 and D1).** For bijective `φ`, `HoldsRecord φ o_s P s f` implies D1 for every `w` along `o t = o_s ∘ φ⁻¹^[t-s]` (τ = φ), even where `no_eternal_record` bars every fixed holder; hence D1's restriction to region holders and a declared group. On `bareWire`, `t ↦ cell (t mod 4)` meets D1 for every `w`.
- **MM4 (unrestricted readers).** With `𝔇` all regions disjoint from the holder, every screened, fresh successor hop is an access event (general), so D2 holds on the bare wire wherever D0 does; isolated latch: D0 ⇏ D2.
- **MM5 (designated reader separates).** For `𝔇` fixed per system: D2 ⇒ D0; D0 ⇏ D2 (witness: the decoupled carrier).
- **MM6 (native ring, holder size).** `ringφ L q` (L even, q odd, sites free), `f` the initial pair of site `0`, `k(t)` the least size of a region holding `f` at `t`. Exploratory computation at plan review (L ≤ 10, q ∈ {3,5}, brute-force checked at L=4, q=3) gives `k(t) = min(2τ+1, 2(qL/2−τ)+1, L)`, `τ = t mod qL/2`, attained by the light-cone interval. Target: this formula for every even L and odd q. If proved, no bounded moving holder carries the pair between t = 1 and the half-turn.
- **MM7 (optional, invariance no-go).** Class: criteria `C(φ, o, P, s, w, f)` invariant under `(φ, o) ↦ (τ⁻¹ ∘ φ, fun _ => o_s ∘ τ^[s])` for every `τ` commuting with `φ` (MM2). Target: any such `C` holding for a fixed cell under the identity dynamics holds for the bare wire's moving cell. M1 and lab-frame `𝔇` lie outside the class.

## 4. Controls (MeasRec systems; `decide` per time, `holds_mod` for all-`w` rows, a pairs lemma for (A3) proved first)

| Control | Must show |
|---|---|
| delay-line carrier (`bareWire` plus tap cell), tap decoupled | D0, D1 pass all w; D2 fails |
| delay line, 𝔇 = {tap cell} | D2 passes exactly at tap-phase times |
| `wireLatch`, 𝔇 = {latch}, holder the wire trajectory | D2 passes at the latch time; (A3) holds |
| isolated latch, 𝔇 = all regions disjoint from it | D0 passes all w; D2 fails |
| `plate` and `clockAdd`, 𝔇 = {plate cell}, {holder cell}, holder the target cell | D2 passes at the trigger time |
| `preCorr`, 𝔇 = {holder cell} | M1 fails for every s, so `MeasT_2` fails |
| target `(b, c)` with `c` free, holder copies `b`, reader copies `(b, c)`; `f = b` | (A3) fails; a reader copying `b` alone passes it |
| `bareWire`, 𝔇 = all cells disjoint from the holder | D2 passes: MM4's collapse witnessed |

## 5. Decision rule and verdict templates

Labels are per question and may co-occur:
- **MOVE-REDUCES** if MM1 and MM2 are proved: "A moving record satisfies M2 for the joint holder over its window, and an orbit of a declared symmetry is same-holder retention for the relabelled dynamics."
- **ACCESS-NEEDS-INTERFACE** if MM4 and MM5 are proved: "D2 separates the delay line from the decoupled carrier for a reader family fixed before evaluation, and does not with unrestricted region readers on the bare wire."
- **NO-SEPARATION** if D2 with §4's designated readers does not separate the delay line from the decoupled carrier: "D0-D2 do not capture the owner's distinction."
- **RING-CONE** / **RING-CONE-FAILS** for MM6: the formula kernel-proved for all even L, odd q, or its first failing (L, q, t); instances reported as instances.
- **FRAME-NEEDED** if MM7 is proved: "No criterion in MM7's class separates the bare wire from same-holder retention under the identity dynamics."

Verdict text is generated from check booleans over "controls: all pass".

## 6. First cheap check

MM1 in Lean (decoder `v ↦ d_t (v t)`) and MM3 on `bareWire`; if MM1 fails as stated, stop and redesign D0. Then MM6's formula at L = 4, q = 3 in Lean, then the general case.

## 7. §A.19 corpus search

- `ObsFoundRecord.lean` (on `main`): `conveyor_eternal`, a constant-trajectory D0 instance on an infinite carrier; `delayed_record`, justifying unrestricted `k ≥ 1`.
- `MeasRec.lean` (off `main`, §9): the reused controls, `holds_mod`, `holdsRecord_iff_pairs`; T4, T5 on the ring.
- O-RET `DESIGN-PULSE.md` (on `main`, WIP, context only, §A.46 item 7). Assumption-watch marker: D0's time-indexed trajectory and decoder are an unaccounted clock, made physical only by D1's declared group or D2's access.
- No paper or book cites quantum Darwinism or Zurek.

## 8. Literature

Quantum Darwinism (Ollivier, Poulin and Zurek 2004; Zurek 2009): access relative to designated fragments. Delay-line memory: recirculating transmission with a tap.

## 9. Scope, stops, dependencies

- **Scope.** New Lean module and notes in a MEAS-MOVE record directory; no other edit.
- **Stops.** A wrong control value; MM1 failing as stated; any need to change M1, M3 or HoldsRecord; a result bearing on an item's status (to the owner); a defect in a reused definition.
- **Off-`main` dependencies (§A.42 item 8).** `MeasRec.lean` exists only on `research/meas-rec-914-20261206` at `579035518e6c3acbc7a3dc7430943379ba2e388a`, under review: a gap. Recommendation: branch from that head, import `MeasRec`, land no earlier than MEAS-REC; restate only if MEAS-REC is withdrawn.
- **Resources.** One writer, one independent result reviewer; Mathlib builds in CI (§A.40).

## 10. Assumption most likely wrong

That accessibility can be defined from the dynamics alone: by MM4 every lossless wire step is an access by the next component, so the distinction may hold only relative to an interface fixed in advance, which is then the result. No reader family defined from `φ` alone is preregistered: the obvious candidate, a reader that itself retains `f` for a step, is the minimum-duration exclusion the owner disallows (#914 c.7465392532); a candidate found later is a new, separately preregistered question.
