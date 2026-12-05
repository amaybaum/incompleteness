# SUBSTATE-1 (#1014): checkpoint CK-2

## 0. Standing

- **What this is.** Checkpoint CK-2 of the plan frozen at `3c1cc1befb1e8845b88e48a8a787251f646724c5`, after CK-1 at
  `f293f3252decdc7ce34562149a6272c35a62d270` (PR #1684). Every control of PLAN §8 and the two replays were run. No
  candidate is scored here.
- **Authorization.** `amaybaum`, #914 c.7286622061 (2026-11-30T17:38:24Z): "Explicitly authorize SUBSTATE-1's
  bounded local exact computations and replays."
- **Writer.** Claude, as designated with the execution approval relayed by the coordinating session.
- **Environment.**
  - A fresh temporary directory, Python 3.13, standard library only, every run with `-I`.
  - Inputs were taken from `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3` by `git show`.
  - No repository writes.
- **Result.** Every control matches its known answer. One detector control (C-A1d, item 3) matches only under the
  reading stated in §3. The unit is not VOID at CK-2.

## 1. Replays (C-REPLAY, tag O)

Inputs, by `git show dac20314:verification/programmes/substratum/continuous-substates/<file> > <file>`:

| File | sha256 |
|---|---|
| `wave_torus_probe.py` | `f56ce00f84f97e3b1625298a07a79fb29bd1c81002925e4fa97963714f0334e1` |
| `expected-result.json` | `d7d47949553c084ed4c11d4db64fd4a5fedaf9bee325c06197cc136f829879a6` |
| `boundary_controls_probe.py` | `8385fec6beb5715df30f8748f4b9baf16c6a74b3146f7c84575bbe5bcd7266c0` |

| Command | Exit | Output digest | Result against the known answer |
|---|---|---|---|
| `python3 -I wave_torus_probe.py > wave_out.json` | 0 | sha256 `d7d47949553c084ed4c11d4db64fd4a5fedaf9bee325c06197cc136f829879a6` | match |
| `cmp wave_out.json expected-result.json` | 0 | byte-identical | match |
| `python3 -I boundary_controls_probe.py > bc_out.txt` | 0 | sha256 `ee38ab3ff87afbe8c3f671ee59644b9201443c89dde02005cd043750d33bd538` | match |

**Checks of the known answer (PLAN §8, C-REPLAY):**
- **Σ-C(p), within the probe's scope only.** The probe covers (Z/8)^6 with p = 2 and L = 3.
  - The finding `low_digit_L3_N8` gives `ord_F_mod_2 = 6`, `u0_Gamma_1_low_digit = [[1/2,1/2],[1/2,1/2]]`,
    `u0_Gamma_ordmod2_low_digit_is_I = true` and `u0_Gamma_ordmod2_high_digit_is_I = false`. The lowest-digit
    readout returns at ord(F mod 2) = 6.
  - Every link reads full site values: the update u_{t+1}(n) = u_t(n+1) + u_t(n−1) − u_{t−1}(n) (probe docstring,
    lines 4–5) takes the neighbours' whole values. A finite readout (O) is not a finite transfer bandwidth.
  - General p is not checked here. It is cited from the README as a bearing record only.
- **Σ-C(R).** For every L = 3…10 the finding for `u0` reads "never proportional for t >= 1: Gamma_t = uniform for
  every t >= 1 (H)". The probe's own controls all pass (`order F mod q == qL`; `M != 0 and M^2 == 0` for L = 3…10;
  the four (Z/8)^6 grid controls).
- **BOUNDARY-CONTROLS (D/R/Q).**
  - "PASS SHIFT-XOR horizon=n, q=n+1: 2^(n+1) equiprobable records, H(record)=n+1 bits; decoupled=2 constant
    records" for n = 1…9. Here q is the number of hidden bits, not an alphabet size.
  - "PASS TOGGLE: rooted Gamma_1=[[1/2,1/2],[1/2,1/2]] (rank 1), Gamma_2=I (rank 2)".
  - "PASS TOTAL: 17758 checks".

## 2. Computed controls (`ck2_probe.py`)

| Command | Exit | Output digest |
|---|---|---|
| `python3 -I ck2_probe.py > out.json` | 0 | script sha256 `875fc4768884d383688cf20b2730b6f3561557f58c230f4f1ad230d1035e9105`; output sha256 `684ddcd722e5885adecc203da6274865860b88c03fc28fd0b5d1bc8bae1c0956`; `all_pass: true` |

| Id | Tag | Run | Known answer | Result |
|---|---|---|---|---|
| C-LEAK | B | R/Z with Haar measure; dyadic cells of mass 2^-k, exact, for k = 1…12 | Shannon entropy of the k-bit readout = k bits; unbounded in k | k bits for every k; match |
| C-LEAK-acc | O | continuum mode (Z/2)^Z with Haar measure and the invertible shift; readout x_0 each tick; exact enumeration for t = 1…12 | cumulative record entropy unbounded in t | t bits for every t; match |
| C-AREA+ | B | q = 2, uniform on even-parity configurations; ring N = 8 with V = {0,1,2} and V = {0}; ring N = 6 with V = {0…4} | I(V;V^c) = 1 bit | 1 bit in all three cases (boundary edges 2, so the bound holds); match |
| C-AREA− | B | ring N = 12, V = sites 0…5 (4 interior sites, 2 boundary edges), V uniform, interior copied into V^c, q = 2 and 3 | I = \|V°\| log₂ q > \|∂V\| log₂ q | I = 4 log₂ q > 2 log₂ q for both q; match |
| C-REPARAM | B | U(1), dθ/2π, e = 1 − cos θ, g(e) = e²; exact identities on π²Ω² and on log-slopes at E ∈ {1/4, 1/3, 1/2, 2/3, 3/4, 1, 5/4, 3/2} | Ω(E) = 1/(π√(E(2−E))); Ω′(E′) = Ω(E)/g′(E); slope in E shifts by −g″/g′; in E′ it is (β − g″/g′)/g′ | every identity exact; match. A floating-point cross-check of the normalization, absolute difference ≤ 3e-11, is recorded and certifies nothing |
| C-SCORE | — | mock detector record with candidate X flagged, label PARTIAL; and a consistent mock | detected | the flagged mock gives 1 error and the consistent mock none; match |

## 3. Detector controls (applied by reading; frozen rules of PLAN §5 and CK-1 §5)

| Id | Object | Clause matched (T-TXT) | Known answer | Result |
|---|---|---|---|---|
| C-A1 | Sub:92 at `feca0cd4`: "The configuration space S is finite." | A1-RESTORE (a): L ∧ C ⊢ \|S\| < ∞ (M) | A1-RESTORE | match |
| C-A1d (1) | "counting measure on all of S" | A1-RESTORE (c) | (c) | match |
| C-A1d (2) | "every sector finite" | A1-RESTORE (b): bounds an infinite set of sites' configuration space (M) | (b) | match |
| C-A1d (3) | a deep law on finitely many configurations | A1-RESTORE (e), under the reading below | (e) | match under the stated reading |
| C-A1d (4) | a law on periodic configurations of unbounded period | A1-RESTORE (e): each support point lies on a finite orbit, so the support is in a union of finite invariant sets | (e) | match |
| C-HC | H-count as at GR:58 ("the total system is finite") | A1-RESTORE (a). Not (d), since it is stated within GR:58's own scope | (a) | match |
| C-E3 (1) | Sub:82 | E3-REOPEN (a): bulk entropy (B) posited as a function of boundary measure | E3-REOPEN | match |
| C-E3 (2) | `\|C_V×C_B\| ≤ e^{A/4}` | E3-REOPEN (a): count (M) as a function of boundary measure | E3-REOPEN | match |
| C-E3 (3) | "admissible iff region entropy ≤ A/4" | E3-REOPEN (c), and (a) | E3-REOPEN | match |
| C-E3 (4) | an E3-S selection | E3-REOPEN (b) | E3-REOPEN | match |
| C-NEG | (xv); GR:90's one-mode-per-area clause detached from H-count; Theorem 24(iii) (Sub:251); Σ-Z's per-site alphabet | none: (xv) bounds O of a finite V, not a sector; GR:90 counts boundary modes, not a bulk bound, and ε is a counting unit, not a bulk-scaling coefficient; Theorem 24(iii)'s law is a hypothesis of a stated result with no bounding role; a single site is not a sector | not flagged | match |
| C-ADJ | a derived bulk bound of order the area | E3-ADJ (derived, not a premise) | E3-ADJ | match |
| C-QS | bandwidth inferred from a finite readout alphabet; B finite inferred from O finite without R-H | QTY-SUBST (no cited relation; R-H covers only the readout's mutual information) | QTY-SUBST | match |

**C-A1d (3): the reading used.** The control was introduced against H-DEC's deep law, which PLAN §4 requires to be
preserved by the deep map. It is read in that role.
- *Proof that (e) then matches.* Let ν be an invariant probability with finite support. For an atom x, invariance
  gives ν({φⁿx}) = ν({x}) > 0 for every n. Finitely many atoms therefore force the orbit of x to be finite. So the
  support lies in a union of finite invariant sets.
- *The other reading.* If the law is not required to be invariant, its support can lie on infinite orbits, for
  example a point mass on a non-periodic sequence under the shift. Then (e) does not match, and no other clause
  does.
- *Consequence.* Under that reading this control fails and the unit is VOID (PLAN §7). The reviewer is asked to
  confirm the reading.

## 4. Cited bearing records (not run, per PLAN §8)

- P7B node 5 (`P7-BOUNDARY-COUNT.md`:154): with a finite boundary count and an infinite deep sector, the slope is
  undetermined.
- P7B 6.3(ii) (:185–189): no normalized invariant shell law exists for a single-ℤ-orbit coupled bijection.

## 5. Finding for the coordinator (not a control)

CK-1 §3's witness schemas W-R and W-p give the deep sector as (R/Z)^ℕ, or Z_p^ℕ, with "the left shift χ".
- On one-sided sequences the left shift is not injective, so it is not the measurable bijection that H-DEC
  requires.
- A two-sided carrier, (R/Z)^ℤ or Z_p^ℤ with the two-sided shift, is bijective and preserves product Haar measure.
- CK-1 is frozen and is not edited here. T-MOD at CK-3 needs a recorded correction of the schema before it can be
  scored.
