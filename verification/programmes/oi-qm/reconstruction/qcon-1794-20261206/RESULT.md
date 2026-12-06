# Q-CON (#1794): result record

Plan: `PLAN.md` in this directory, the unit plan Q-CON (r4) as posted on #1794 (comment
7461950335), without the posting preamble. Authorization, owner decision recorded on #1794
(comment 7461986618, author `amaybaum`, 2026-12-06T17:52:52Z) and on #914: "Run the plan as
posted on #1794: paper derivation, small exact controls, Lean on a research branch, one
independent review; no merge, no premise change." Base: `main` at
`2f8544bbd283031068d58b85402967915ad7ea9e`.

Owner safeguards for this lane, carried as stated: "Symmetry is not equivalent to absence of an
external controller." "Readiness must remain distinct from recording. A region becoming ready is
insufficient. It must subsequently acquire information about an initially unconstrained target,
without additional interventions or postselection." "Negative conclusions must remain scoped."

Goal link (§A.47): #914 through #1794 and #1147; the unit decides the set `P*` of minimal periods
of linear-constraint boundary laws under which the selected rule prepares a region and then
records an initially unconstrained target, for each decided `(L, q)`.

Status: paper derivation (sections 3–4), exhaustive exact enumeration with controls (section 5),
kernel statements (section 6). The independent non-author review of plan section 9 (verdict REVISE, minor) is summarized on
#1794 with this record's results; it covered the reruns of both comp scripts (byte-identical
outputs), the Lean check and independent re-derivations of the `P = 3` negative and the Q2 and Q4
constructions, and its wording fixes are applied here. No posit, premise or manuscript is changed.

***

## 1. Outcome

Controls C1–C4 and countercontrols K1–K3 pass, with every further control in section 5
(`comp/qcon_controls.out`, last line `controls: all pass (107/107)`). The verdict lines below are
printed by `comp/qcon_enum.py` from its measurements (`comp/qcon_enum.out`); the layer of each
statement is given in the last column.

| `(L, q)` | Case | `P*` | `P = 1` (A) | Layer of the deciding statements |
| --- | --- | --- | --- | --- |
| `(2, 3)`, `(2, 5)` | (D) | none | fails | paper (section 4.5) and enumeration |
| `(4, 3)`, `(4, 5)` | (C) | `{4}` | fails | paper (4.2, 4.3, 4.5) and enumeration |
| `(6, 3)`, `(6, 5)` | (B) | `{2}` | fails | paper for `P = 2, 6`; enumeration for `P = 3` |
| `(8, 3)`, `(8, 5)` | (B) | `{4}` | fails | paper (4.2, 4.3) and enumeration |

Generated verdict lines, verbatim:

```
(L=2, q=3): P=1 fails; admitting P = []; P* = []; case (D)
(L=2, q=5): P=1 fails; admitting P = []; P* = []; case (D)
(L=4, q=3): P=1 fails; admitting P = [4]; P* = [4]; case (C)
(L=4, q=5): P=1 fails; admitting P = [4]; P* = [4]; case (C)
(L=6, q=3): P=1 fails; admitting P = [2, 6]; P* = [2]; case (B)
(L=6, q=5): P=1 fails; admitting P = [2, 6]; P* = [2]; case (B)
(L=8, q=3): P=1 fails; admitting P = [4, 8]; P* = [4]; case (B)
(L=8, q=5): P=1 fails; admitting P = [4, 8]; P* = [4]; case (B)
```

Beyond the enumerated sizes, the paper derivation (section 4) gives, on the ring with `L` even and
`q` an odd prime:

- `P = 1` never admits (L2; kernel).
- `P = 2` admits iff `L ≡ 2 (mod 4)` and `L ≥ 6` (Theorem Q2).
- every divisor `P ≥ 4` of `L` admits (Theorem Q4; its two-step identity is kernel-checked).
- `P = 3` does not admit at `L = 6` (exact enumeration); for `6 | L`, `L ≥ 12`, it is open.

Hence every even `L ≥ 6` is in case (B), `L = 4` in case (C) and `L = 2` in case (D). For even
`L ≥ 4` with `3 ∤ L`, and for `L = 6`, `P*` is `{2}` together with the primes `p ≥ 5` dividing `L`
when `L ≡ 2 (mod 4)`, and `{4}` together with those primes when `4 | L`. For `3 | L` with `L ≥ 12`, `P*` is determined
once it is known whether `P = 3` admits, which is undecided.

On the torus `(Z/L)^d`, `d ≥ 2`, with `q | 2d − 1`: `P = 1` never admits (L2), and every divisor
`P ≥ 4` of `L` admits (Theorem Q4T; exact checks at `d = 2, q = 3` and `d = 3, q = 5`, `L = 8`).
So every `L` with a divisor `P` in `4 ≤ P < L` is in case (B). Whether `P = 2` or `P = 3`
admits on the torus is undecided, so `P*` on the torus is undecided (U).

Slice readiness, reported separately (plan section 6): a 1-periodic law prepares every current
value at `t = 1` (L2's slice witness; kernel), but carries no free target; with a free target a
1-periodic coset law is the uniform law on all configurations, under which no current value is
ever prepared (kernel, any `F`, any finite translation group of sites).

***

## 2. Objects

As in the plan, section 2. `Λ = Z/L` with `L` even, `h = L/2`, `q` an odd prime, `X = (F_q²)^Λ`
the pair configurations, `M` the one-step map of ledger item (xiii) with the selected rule's
nearest-neighbour sum (kernel `leap (waveF 1 L q 1)`), `M_{t,R}` the restriction of `M^t` to `R`'s
pairs, `τ_a` the translation `(τ_a x)(i) = x(i + a)`, `X_S` the configurations supported on `S`.
For `P | L`, `n = L/P` and the classes are `C_r = r + PZ/LZ`, `r ∈ Z/P`. A `P`-periodic coset law
is the uniform law on `x₀ + K` with `τ_P K = K` and `τ_P x₀ − x₀ ∈ K`. Conditions (i)–(iii) are
those of the plan. By L1 and the recording criterion (section 3) they depend on `K` only, so
`x₀ = 0` is taken throughout. A period `P` *admits* when some `P`-periodic coset law satisfies
(i)–(iii) for some `R`, `T`, `t`, `s`.

Since a `P`-periodic law is `P'`-periodic for every `P | P' | L`, the set of admitting periods is
closed upward under divisibility, and `P*` is its set of minimal elements.

***

## 3. Supporting lemmas and the normal form

**L1 (coset preparation).** For an additive readout `g`, `g` is constant on `x₀ + K` iff `g(K) = 0`.
With `g = M_{t,R}`: `R` is prepared at `t` iff `M_{t,R}(K) = 0`. Kernel: `coset_const_iff`,
`region_prep_coset`.

**Recording criterion (plan section 7, step 2).** For additive `g` and `h`, `h` is a function of `g`
on `x₀ + K` iff `h` vanishes on `K ∩ ker g`. With `g = M_{s,R}` and `h = f ∘ π_T`, (iii) holds at
`s` iff some nonzero `f` vanishes on `π_T(K ∩ ker M_{s,R})`. When `X_T ⊆ K`, `π_T(K) = X_T`, so
(iii) holds iff `π_T(K ∩ ker M_{s,R}) ≠ X_T`. Kernel: `coset_factor_iff`.

**L2 (pair form).** If the initial law is invariant under every translation and one site's pair at
some `t` is a point mass, the law is a point mass. Proof: by invariance and commutation every
site's pair at `t` is that point mass; `M^t` is injective. Kernel:
`invariant_prepared_subsingleton`, `invariant_law_prepared_point`, and for the selected rule
`wave_invariant_law_point`, using `waveF_shift` and `leap_commute_shift`. For coset laws the free
target closes the question directly: a translation-invariant subgroup containing `X_{{j}}` for one
site `j` is all of `X` (`invariant_free_site_top`), so no site's pair, nor even its current value,
is ever prepared (`invariant_free_site_no_slice`). L2 fails for slices
(`slice_witness`, `slice_witness_invariant`): under a law supported on
`{previous = F(current)}` every current value is `0` after one step, while the previous slot after
one step is the free initial current value.

**L3** is used as stated in the plan (`invariant_ready_no_record` of the readiness-budget record);
no result below uses an invariant level set.

**S1 (product laws).** Under a product law `α ⊗ β` and a readout injective in the `A`-slots for
each value of the rest: no readout value has probability above `max α` (`mode_bound`), a product of
slot laws is bounded by the product of slot maxima (`prod_law_le`), and the readout's entropy is at
least `H(α)` (`departure_bound`, via `entropy_prod`), so with at most `|A|` readout values its
departure is at most `D(α)`. The additivity `D(α) = Σ_j D(α_j)` over independent slots is the
standard entropy identity and is not restated in the kernel. Control C1 and countercontrols K1–K3
are in section 5. The existence of such a slot set for prime `q`, by basis extension, is used only
in control C1, by computation, and is not formalized.

**Lemma N (normal form).** Let a `P`-periodic `K` satisfy (i)–(iii) with `R`, `T`, `t`, `s`, and
put `O_R = R + PZ`, `O_T = T + PZ`.

- (N1) `X_{O_T} ⊆ K` and `M_{t,O_R}(K) = 0`; in particular
  (a) `M_{t,O_R}(X_{O_T}) = 0`. *Proof.* `K` contains `X_T` and is `τ_P`-invariant;
  `M` commutes with `τ_P`, so `M_{t,R + kP}(K) = M_{t,R}(τ_{kP} K) = 0`.
- (N2) If `O_R ∩ O_T = ∅` (Case I), then (i)–(iii) hold with `R̃ = O_R`, `T̃ = O_T` and
  `K' = X_{O_T} ⊕ span{τ_P^k v : 0 ≤ k < n}` for some `v ∈ K ∩ X_{Λ∖O_T}` with
  `π_{O_R} v ≠ 0`, and the environment `E = Λ ∖ (O_R ∪ O_T)` is nonempty.
  *Proof.* `K = X_{O_T} ⊕ J` with `J = K ∩ X_{Λ∖O_T}`. Since `π_R(X_{O_T}) = 0` and
  `π_R(K) ≠ 0`, some `v ∈ J` has `π_R v ≠ 0`. For `K ⊇ X_T`, (iii) at `s` implies
  `M_{s,R}(X_T) ⊄ M_{s,R}(J)`. Enlarging `R` and `T` to `O_R` and `O_T`, and shrinking `J` to the
  orbit span of `v`, preserve (i)–(iii). `M_{t,O_R}` is onto, so its kernel has dimension
  `2(L − |O_R|)`; it contains `X_{O_T} ⊕ span(v)`, so `|O_R| + |O_T| < L`.
- (N3) If `O_R ∩ O_T ≠ ∅` (Case II), then (i)–(iii) hold with `K' = X_{O_T}`,
  `T̃ = T ∪ (O_T ∖ O_R)` and `R̃ = O_R ∖ T̃`. *Proof.* `R ⊆ R̃` and `T ⊆ T̃`. `R` meets every
  class of `O_R`, overlap classes included, and avoids `T`, so `R̃ ∩ O_T ≠ ∅` and
  `π_{R̃}(K') ≠ 0`. `K' ⊆ K` and `R̃ ⊆ O_R` give preparation at `t`. Shrinking `K` and enlarging
  `R` and `T` preserve (iii).

Conversely, every `K'` of these forms is a `P`-periodic coset law. So `P` admits iff some normal
form does, and the search ranges over `(O_R, O_T, t, s)`: in Case II over every partition of the
overlap that meets each overlap class on both sides, and in Case I over every `v` up to scalar.
`M_{s,O_R}` of an orbit span has dimension at most `n`, so in Case I (iii) holds for every `v` as
soon as `rank M_{s,O_R}|X_{O_T} > n`. Since `M^{qL} = 1` (control G0), `t ≤ qL` and `s ≤ t + qL`
suffice.

***

## 4. Paper derivation

### 4.1 Condition (a) in count form

By Lemma C and Lemma D of the observer-foundations record (kernel `leap_cheb`), the `(i, j)` block
of `M^t` on (previous, current) is `[[−u_{t−2}, u_{t−1}], [−u_{t−1}, u_t]]`, with
`u_m = N_L(m, j − i) mod q`. Here `N_L(m, δ) = #{k ∈ [0, m] : m − 2k ≡ δ (mod L)}` for `m ≥ 0`,
`N_L(−1, δ) = 0` and `N_L(−2, δ) = −[δ ≡ 0]`. Control G1 checks this block formula against the
matrices for every `L ≤ 8`, `q ∈ {3, 5}` and `t ≤ qL`. Three facts, for `m ≥ 0`:

- (F1) `N_L(m, δ) = 0` unless `δ ≡ m (mod 2)`.
- (F2) For `δ ≡ m`, `N_L(m, δ)` counts `k ∈ [0, m]` with `k ≡ κ (mod h)`, `κ = (m − δ)/2 mod h`.
  So it is `c + [κ < ρ]` with `c = ⌊(m + 1)/h⌋` and `ρ = (m + 1) − ch`: all values in a parity
  class are `≡ 0 (mod q)` iff `h | m + 1` and `q | (m + 1)/h`, that is `qh | m + 1`.
- (F3) For `m ≥ 0`, `N_L(m, δ) = N_L(m − 2, δ) + [δ ≡ m] + [δ ≡ −m] (mod L)`.

### 4.2 Period 2

**Theorem Q2.** On the ring with `L` even and `q` an odd prime, `P = 2` admits iff `L ≡ 2 (mod 4)`
and `L ≥ 6`.

*Necessity.* There are two classes. `O_T = Λ` would give `K = X`, where nothing is prepared, and
`O_R = Λ` would give `M_t(K) = 0`, hence `K = 0`. So `O_T` is one class `C_b`.
- Case I needs a third class (N2), so it is impossible.
- In Case II, `O_R = O_T = C_b`, `K' = X_{C_b}`, and (a) asks that the block of `M^t` between any
  two sites of `C_b` vanish: `u_{t−2} = u_{t−1} = u_t = 0` at every even `δ`.
  - If `t` is even, (F3) at `δ ≡ t` gives `N(t, δ) − N(t − 2, δ) ∈ {1, 2}`, which is nonzero
    modulo the odd prime `q`.
  - If `t` is odd, only `m = t − 1` is constrained (F1), and (F2) requires `qh | t`. As `t` is odd,
    `h` is odd, so `L ≡ 2 (mod 4)`.
- At `L = 2` the class `C_b` is one site, which cannot hold both `R` and a disjoint nonempty `T`.

*Sufficiency.* Let `L ≡ 2 (mod 4)`, `L ≥ 6`. Take `K = X_{C_0}` (even sites free, odd sites
fixed), `R = {0}`, `T = {h − 1, h + 1}`, `t = qh` and `s = qh + 1`.
- (i): `M^{qh} = τ_h` (R3-2, kernel `ring_half_turn`). With `h` odd, `R`'s pair at `t` is the
  initial pair at site `h`, which is fixed, while at `0` it is free.
- (ii): `T ⊆ C_0`, both sites differ from `0` because `h ≥ 3`, so `X_T ⊆ K`.
- (iii): `M^{qh+1} = τ_h ∘ M`, so `R`'s pair at `s` is `(Mx)(h) = (c_h, c_{h−1} + c_{h+1} − p_h)`,
  which is `(0, c_{h−1} + c_{h+1})` on `K` (kernel `ring_half_turn_succ`). It records
  `f = c_{h−1} + c_{h+1}`.

Every site of `C_0` is prepared at `qh`, so the law fixes the holder only up to the sublattice.

### 4.3 Periods four and more

**Theorem Q4.** On the ring, for every `L` and every divisor `P ≥ 4` of `L`, `P` admits, with
`t = 1` and `s = 2`, for every `q ≥ 2`; at `P = L = 4` the proof uses that `2` is invertible mod `q`.

*Construction.* Holder class `R = C_0`, target class `T = C_2`, environment the other classes.
`K = X_{C_2} ⊕ span{e^prev_r + e^cur_{r−1} : r ∈ C_0}`: target pairs free, each holder's previous
value equal to its left neighbour's current value, all other coordinates `0`. `K` is
`τ_P`-invariant.

*Proof.* For `P ≥ 4` the classes `C_{±1}` are environment classes distinct from `C_2`. No
coordinate `c_{r'−1}` with `r' ∈ C_0` falls on `r + 1` (that would need `P | 2`), on `r − 2`
(`P | 1`) or in `C_2` (`P | 3`). So on `K`, for every `r ∈ C_0`:
`c_r = c_{r+1} = p_{r+1} = p_{r−1} = 0` and `p_r = c_{r−1}`.

The kernel identity `holder_two_step` gives, under exactly these hypotheses, `(Mx)(r) = (0, 0)`
and `(M²x)(r)_cur = c_{r+2} + c_{r−2}`.
- (i): `R` is free at `0` (its previous values vary with `c_{r−1}`) and prepared at `1`.
- (ii): `X_{C_2} ⊆ K` and `C_2 ∩ C_0 = ∅`.
- (iii): for `P ≥ 5`, `r − 2` is an environment site with `c_{r−2} = 0` on `K`, so `r` records
  `c_{r+2}`. For `P = 4` both `r ± 2` lie in `T`, and `r` records `c_{r+2} + c_{r−2}`, which is
  `2c_{r+2} ≠ 0` when `L = 4`.

**Theorem Q4T (torus).** On `(Z/L)^d` with translation group `P·(Z/L)^d`, the same holds for every
divisor `P ≥ 4` of `L`, with `C_0` the sites with every coordinate `≡ 0 (mod P)`, `T = C_0 + 2e_1`,
constraints `c_r = 0` and `p_r = c_{r−e_1}`, and all other environment coordinates `0`.

*Proof.* The checks of Q4, coordinatewise:
- no neighbour `r ± e_a` other than `r − e_1` carries a correlated coordinate, since that would
  need `e_1 ± e_a ≡ 0 (mod P)`;
- no neighbour lies in `T`, since `±e_a ≡ 2e_1` needs `P | 1` or `P | 3`;
- among the endpoints of the length-2 walks from `r`, only `r + 2e_1`, and for `P = 4` also
  `r − 2e_1`, are target sites, and none is a correlated environment site.

So `R` is prepared at `t = 1` and records `c_{r+2e_1}` (plus `c_{r−2e_1}` at `P = 4`) at `s = 2`.
The torus proof is on paper. It is checked exactly at `d = 2, q = 3` and `d = 3, q = 5`, `L = 8`,
`P = 4` (control TOR). It does not use `q | 2d − 1`.

### 4.4 Period 3

At `L = 6` exhaustive enumeration over the normal form finds no admitting law for `q = 3` or `5`.
Its diagnostic shows why. Condition (a) holds, for any `(O_R, O_T)` with `O_T ≠ Λ`, only at
`t ∈ {qh, qL}`, where `M^t ∈ {τ_3, 1}` maps every class to itself. There
`M_{t,O_R}(K) = π_{O_R}(K)`, so preparation at `t` contradicts (i). No paper proof is given for
`6 | L`, `L ≥ 12`; whether `P = 3` admits there is open.

### 4.5 The remaining periods

- `P = 1`: L2 (section 3).
- `P = L`: admits for `L ≥ 4` by Q4 with `P = L`, and for `L ≥ 6` also by SM §4.1.2's
  `ring_memory_reuse` construction (control C4).
- At `L = 2`, take `R = {0}`, `T = {1}`. `K ⊇ X_T` and `K ⊆ ker M_{t,R}`, which has dimension
  `2 = dim X_T`, so `K = X_T` and `π_R(K) = 0`, contradicting (i). This is the bound `|V| ≤ |E|`
  of statement T in the observer-foundations record: the environment must take up `R`'s initial
  state, and at `L = 2` the only other site is the free target. So `L = 2` is in case (D).
- SM §4.1.2's constructions need `L ≥ 4` and supply a fixed rest. The recheck of C4 that (D)
  calls for finds none at `L = 2` to recover, consistent with the above.
- `P = L/2` admits iff `L ≥ 8`. It admits for `L/2 ≥ 4` by Q4. It fails at `L = 2` (`P = 1`),
  at `L = 4` (Q2) and at `L = 6` (4.4).

***

## 5. Exact enumeration and controls

`comp/gf.py` (exact `GF(q)` linear algebra and the update), `comp/qcon_enum.py` (the normal-form
search of Lemma N over every `P | L`, `L ∈ {2, 4, 6, 8}`, `q ∈ {3, 5}`; every case decided, none
undecided, largest `v`-enumeration one vector), `comp/qcon_controls.py`. Outputs:
`comp/qcon_enum.out`, `comp/qcon_controls.out`; all 107 checks pass. The controls:

- **G0** (simulator): the step matrix equals direct evaluation on random states. The order of `M`
  divides `qL`, and `M^{qL/2} = τ_{L/2}`, the kernel's `ring_half_turn`.
- **G1** (an independent formula): the blocks of `M^t` equal the counts of 4.1.
- **C1**: with the rest fixed and the region uniform, a literal enumeration over the region's
  configurations agrees with L1's criterion, which is `lin_prep`. The largest point probability is
  `q^{−rank}` and equals the S1 bound of a slot set on which the map is bijective (`L = 4, 6`,
  `|R| ≤ 2`, every `t ≤ qL`).
- **C2**: every positive witness and construction meets `cone_budget`; the departure in `R`'s
  backward cone is at least `|R| log q²`. The values are printed per witness.
- **C3**: `P = 1` gives no admitting law at any enumerated `(L, q)`.
- **C4**: `ring_memory_reuse`, as a `P = L` coset law (`p_i`, `c_{i−1}`, the pair of `j = i + L/2`
  and `c_{j−1}` fixed), satisfies (i)–(iii) with `t = qL/2`, `s = qL/2 + 1` at `L = 6, 8`,
  `q = 3, 5`.
- **K1–K3**: K1, at `q = 6`, `y = 2a + 3b` is bijective in neither slot. K2, under 3-bit majority
  at bias `3/4`, gives `P(maj = 1) = 27/32 > 3/4`. K3, at `q = 4`, `y = 2a + b` with `a` uniform
  and `b` fixed, gives `max P = 1/2` against the bound `1` of the only bijective slot.
- **L2s**: the slice witness at `q = 3`, `L = 4` prepares the current slice at `t = 1`; its pairs
  are not prepared, and no coordinate is free.
- **NB** (independent of Lemma N): exhaustive search over all 44944 `τ_2`-invariant subspaces at
  `L = 4`, `q = 3` finds none satisfying (i)–(iii), as the normal form predicts.
- **W**: every enumeration witness and every construction of 4.2–4.3 is checked against the
  literal definitions by iterating the update over the whole coset, which has at most `2·10⁵`
  elements. Two larger cases are checked by the linear criterion. The constructions are checked
  at `L ≤ 12`: Q4 at every `P ≥ 4` dividing `L`, Q2 at `L = 6, 10`.
- **TOR**: Q4T at `d = 2, q = 3` and `d = 3, q = 5`, `L = 8`, `P = 4`, by the linear criterion
  with a direct-evaluation cross-check.

Departure per period of the admitting laws (reported as the plan's case (B) requires):
- the `P = 2` law of Q2 fixes the odd sublattice: `2 log q` per period of two sites;
- the `P ≥ 4` law of Q4 keeps 3 of `2P` coordinates per period free: `(2P − 3) log q` per period,
  `5 log q` at `P = 4`;
- the enumeration witnesses at `(6, q, 2)` and `(8, q, 4)` have the same values.

The least departure per period over all admitting laws was not computed.

***

## 6. Kernel statements

`lean/QConRecord.lean`, namespace `QCon`, 388 lines. Checked with `lean` v4.33.0 run from
`verification/lean-mathlib`, with `LEAN_PATH` set to the `OIBridge` and package builds of that
directory at `main` `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, whose `verification/lean-mathlib`
tree is identical to the base's. No errors, no warnings, no `sorry`, no `native_decide`.
Axioms:

```
'QCon.coset_const_iff' depends on axioms: [propext]
'QCon.coset_factor_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.region_prep_coset' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.invariant_prepared_subsingleton' depends on axioms: [propext, Quot.sound]
'QCon.invariant_law_prepared_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.wave_invariant_law_point' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.slice_witness' depends on axioms: [propext]
'QCon.slice_witness_invariant' does not depend on any axioms
'QCon.invariant_free_site_top' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.invariant_free_site_no_slice' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.mode_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.prod_law_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.entropy_prod' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.departure_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'QCon.holder_two_step' depends on axioms: [propext, Classical.choice, Quot.sound]
```

| Statement | Kernel names | Layer |
| --- | --- | --- |
| L1 and the recording criterion | `coset_const_iff`, `coset_factor_iff`, `leapHom`, `leapEnd`, `regionAt`, `region_prep_coset` | kernel |
| L2 (pair form), its slice limit, full symmetry with a free target | `invariant_prepared_subsingleton`, `invariant_law_prepared_point`, `leap_commute_shift`, `waveF_shift`, `wave_invariant_law_point`, `slice_witness`, `slice_witness_invariant`, `invariant_free_site_top`, `invariant_free_site_no_slice` | kernel |
| S1 (mode and departure, two blocks) | `mode_bound`, `prod_law_le`, `entropy_prod`, `marg_snd_prod`, `departure_bound` | kernel (entropy form); departure step on paper |
| Q4's dynamics (`t = 1`, `s = 2`) | `ring_leap_apply`, `holder_two_step` | kernel |
| Lemma N, Q2, Q4's law-level wrap-up, Q4T, 4.5 | — | paper |
| `P = 3` at `L = 6`; all `L ≤ 8` rows | — | exact enumeration |

The classification is not formalized: plan section 7 asks for it only if the paper proof yields a
closed statement, and `P = 3` for `L ≥ 12` is open.

***

## 7. Scope and what is not established

Established, for the selected rule on the ring (`L` even, `q` an odd prime) and, for Q4T, on the
torus:
- which periods of linear-constraint boundary laws admit exact pair preparation of a region that
  is free at time `0`;
- in each such case, linear recording of an initially unconstrained, independent target at a later
  time, under the unconditioned dynamics, with no intervention after time `0` and no
  postselection.

Not established, per the plan's decision rule:
- **Origin of the constraints.** How the constraints originate, or whether anything set them.
- **Location in the law.** In every admitting law the holder's class modulo `P` is written into
  the boundary data: one of two sublattices at `P = 2`, and a holder class and a target class at
  `P ≥ 4`. A smaller period means less spatial structure in the law, not the absence of a
  controller.
- **Readiness is supplied.**
  - In both families the readiness that appears at `t` is supplied by the initial law: a fixed
    sublattice at `P = 2`; fixed environment coordinates and the correlation `p_r = c_{r−1}` at
    `P ≥ 4`. The update moves it into the holder (statements T and D5 of the observer-foundations
    record) and creates none.
  - At `P = 2` this holds for every admitting law: preparation occurs only at `t ≡ qh (mod qL)`,
    where `M^t = τ_h` (section 4.2), so `R` is prepared at `t` because `R + h` is fixed at time `0`,
    and its record at `s` is the record that `R + h` forms in `s − qh` steps, carried across by the
    half-turn.
  - C2 confirms that each law has at least the departure `cone_budget` requires in the holder's
    cone.
  - The `P ≥ 4` holder is unprepared at `0` only through a coordinate that the environment's
    current value cancels at `t = 1`.
- **Excluded classes.** Approximate readiness, nonlinear constraints or decoders, non-coset
  correlated laws, heralded conditioning, other dynamics, infinite carriers, spontaneous symmetry
  breaking. None is excluded by the negative entries, which are stated only for periodic
  linear-constraint coset laws under the selected rule at the listed `(L, q)` and periods.
- **No other claim.** No Born, coherence or physical-sourcing claim.

H-CON stays a hypothesis of the theorems, with the support levels of plan section 5. No posit is
added, weakened or adopted.

***

## 8. Classification (§A.31)

| Result | Class | Reason |
| --- | --- | --- |
| Q2 | ELABORATING | The half-turn of R3-2 turned into a period-2 law; the condition `L ≡ 2 (mod 4)` is new |
| Q4, Q4T | ELABORATING, with an assumption-watch marker | Period `4` suffices by a one-step cancellation of a supplied correlation |
| `P = 3` at `L = 6` | CONFIRMING | Exact enumeration with a structural diagnostic |
| L2 slice closure with a free target | ELABORATING | Closes the slice case the plan left open at `P = 1` |

Assumption-watch marker: the minimal period measures the spatial period of the supplied structure,
not its amount. The `P ≥ 4` laws fix `2P − 3` of `2P` coordinates per period. A criterion meant to
track supplied resources needs the departure per period, or per holder, beside `P*`.

***

## 9. Open

- Whether `P = 3` admits on the ring for `6 | L`, `L ≥ 12`.
- Whether `P = 2` or `P = 3` admits on the torus.
- The least departure per period, or per holder, over admitting laws.
- The questions the plan leaves to a successor unit: approximate readiness and quadratic level
  sets.

***

## 10. Reproduction

From the repository root at this record's commit:

```
cd verification/programmes/oi-qm/reconstruction/qcon-1794-20261206/comp
python3 qcon_enum.py        # expected: identical to qcon_enum.out (deterministic)
python3 qcon_controls.py    # expected: identical to qcon_controls.out; last line
                            # "controls: all pass (107/107)"
```

Python 3 with NumPy (run with NumPy 2.5.3). Kernel check:

```
cd verification/lean-mathlib
lake exe cache get
lake build OIBridge.SecondOrderCircuit OIBridge.SubstratumInterfaceAudit OIBridge.FiniteEntropy
lake env lean ../programmes/oi-qm/reconstruction/qcon-1794-20261206/lean/QConRecord.lean
```

Expected: no errors, and the `#print axioms` lines of section 6.
