# FINPREC-LEAN-1 (#1216): amendment 3, sequences of noncommuting gates (draft)

- **Amends:** `PLAN.md` (r2a, accepted at `e2a00f81`) as amended by `AMENDMENT-1.md` and
  `AMENDMENT-2.md`. Drafted at the branch head `5562e54b`.
- **Status:** draft, awaiting independent review. No proof of any statement below is attempted
  before that review accepts this amendment.
- **Unchanged:** every statement registered in `PLAN.md`, `AMENDMENT-1.md` and `AMENDMENT-2.md`,
  their labels in `RESULT.md`, the decision rule (`PLAN.md` §5), the stops (`PLAN.md` §6) and the
  productivity rules of `PLAN.md` §5 and `AMENDMENT-1.md` §4 for T1, T2 and T2c.
- **Authorization:** the plan's (owner `amaybaum`, #914 comment 7453478218), under the direction
  at #914 comment 7453648060 to investigate exact bounds, equivalence conditions and separating
  counterexamples. The extension from one gate to sequences of gates is item 1 of the owner's next
  priorities for #1216. The owner's direction (`amaybaum`, given at 2026-12-06T08:23Z, recorded
  verbatim at #914 comment 7454604265) reads, in the parts that bear on this amendment: "Continue
  all five threads under their existing authorizations." and "For finite precision, proceed with
  the gate-sequence plan and its independent review. Preserve the proposed ordering of subsequent
  research questions." Nothing beyond what these sentences state is inferred from them. Whether the
  plan's authorization covers this extension beyond that direction is for the owner to decide; an
  independent review does not decide it. No attempt under this amendment starts before the
  independent review accepts it. No premise is added.
- **Well-formedness:** the definitions and the twelve statements below were elaborated with
  `sorry` bodies against `FinPrecHorizon.lean` at `5562e54b`, with its three imports; the only
  diagnostics were `declaration uses 'sorry'` warnings. That check file is not committed.

***

## 0. Scope carried from the single-gate results

Every statement here is conditional on the carrier model of `RESULT.md` §1: a finite carrier, one
fixed bijection per gate, one read of a fixed response under a fixed weight vector. The
single-gate results this amendment extends hold on these ranges only:

- `N*(K, ε) = Θ(√K)` as `K → ∞`, over valid laws, for badly approximable gates at fixed
  `ε ∈ (0, 1/4)`.
- For `1/4 ≤ ε < 1/2`, only the upper bound (T2c-ba) and unboundedness (T2c-unb) hold; any power
  lower rate is open.
- The comparison with Liouville gates holds only along a sequence of horizons that depends on `s`
  and `ε`, at infinitely many horizons, not at every `K`.

These ranges are carried into every statement below that inherits them.

## 1. The model

Gates are labelled by a type `A`, with a 2×2 complex matrix `U a` for each gate `a`. A word
`w : List A` is a gate sequence; its first letter is applied first.

```lean
/-- The phase gate `diag(1, e^{iφ})`. -/
noncomputable def phase2 (φ : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal ![1, Complex.exp (φ * Complex.I)]

/-- The bit-flip gate. -/
def flip2 : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

/-- The matrix of a word of gates, first letter applied first. -/
noncomputable def wordMat {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (w : List A) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  w.foldl (fun M a => U a * M) 1

/-- The quantum benchmark of a word: prepare `|0⟩`, apply the word, read outcome `0`. -/
noncomputable def wordLaw {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (w : List A) : ℝ :=
  ‖(wordMat U w) 0 0‖ ^ 2

/-- The carrier bijection of a word: one fixed bijection per gate, first letter applied first. -/
def wordPerm {A C : Type*} (g : A → Equiv.Perm C) (w : List A) : Equiv.Perm C :=
  w.foldl (fun h a => g a * h) 1

/-- The realized law of a word. -/
noncomputable def wordRealized {A C : Type*} [Fintype C] (g : A → Equiv.Perm C) (μ ξ : C → ℝ)
    (w : List A) : ℝ :=
  ∑ c, μ c * ξ ((wordPerm g w) c)

/-- The word `v` repeated `m` times. -/
def repWord {A : Type*} (v : List A) (m : ℕ) : List A := (List.replicate m v).flatten

/-- The solvable pair: `true ↦ rot θ`, `false ↦ flip2`. -/
noncomputable def flipPair (θ : ℝ) : Bool → Matrix (Fin 2) (Fin 2) ℂ :=
  fun b => if b then rot θ else flip2

/-- The dense pair: `true ↦ rot θ`, `false ↦ phase2 φ`. -/
noncomputable def densePair (θ φ : ℝ) : Bool → Matrix (Fin 2) (Fin 2) ℂ :=
  fun b => if b then rot θ else phase2 φ
```

- **Gate set:** `A`, with `U : A → Matrix (Fin 2) (Fin 2) ℂ`. The two fixed instances are
  `flipPair θ` and `densePair θ φ`.
- **Schedule:** a word `w`; a periodic schedule is `repWord v m`.
- **Benchmark:** `wordLaw U w`, computed from the kernel's `rot`, as `gateLaw` is in the
  single-gate case (C3).
- **Realization:** a finite carrier `Fin n`, one bijection `g a` per gate, a weight `μ` and a
  response `ξ`; `wordRealized g μ ξ w`. A valid law is `μ ≥ 0`, `∑ μ = 1`, `0 ≤ ξ ≤ 1`.

**Two regimes.** Both use one fixed bijection per gate. They differ in what must be tracked.

- **Regime (i), temporal complexity.** One predetermined schedule is tracked, still with one fixed
  bijection per gate (the step-locality of `PLAN.md` §4). Without step-locality the regime is
  trivial. By the argument of T1f (`compiled_tracks`), which applies to any target sequence with
  values in `[0, 1]`, a carrier that chooses its step map by time tracks one predetermined gate
  sequence within any `ε > 0`, at every horizon, on a number of states that does not depend on `K`.
  The registered
  statements track the periodic schedule `repWord v m` at multiples of its period.
- **Regime (ii), operational complexity.** Every word of length at most `K` is tracked by the same
  carrier, the same `μ`, `ξ` and the same bijection per gate. Regime (ii) is stronger: a lower bound
  in regime (i) is a lower bound in regime (ii), and an upper construction in regime (ii) is one in
  regime (i).

Noncommutativity of the gates is not presumed to raise the carrier growth. Both outcomes, a lower
rate faster than `√K` and a construction showing that single-gate scaling survives, are registered
as results (§4, §5).

## 2. Regime (i): one predetermined schedule

### 2.1 Statements

```lean
/-- C12 (registered control): one-letter words are the single-gate model. -/
theorem word_single {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (a : A) {θ : ℝ}
    (hU : U a = rot θ) {C : Type*} [Fintype C] (g : A → Equiv.Perm C) (μ ξ : C → ℝ) (k : ℕ) :
    wordLaw U (List.replicate k a) = gateLaw θ k ∧
      wordRealized g μ ξ (List.replicate k a) = realizedLaw (g a) μ ξ k

/-- T3-red (registered, regime (i)): a periodic schedule is a single bijection at multiples of
its period. -/
theorem word_rep {A C : Type*} [Fintype C] (U : A → Matrix (Fin 2) (Fin 2) ℂ)
    (g : A → Equiv.Perm C) (μ ξ : C → ℝ) (v : List A) (m : ℕ) :
    wordMat U (repWord v m) = wordMat U v ^ m ∧
      wordRealized g μ ξ (repWord v m) = realizedLaw (wordPerm g v) μ ξ m

/-- T3i-unb (registered, regime (i)): a periodic schedule whose period law oscillates with
amplitude `b` at an irrational angle forces an unbounded carrier at every `ε < b`. -/
theorem schedule_unbounded {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (v : List A)
    {a b θ : ℝ} (hb : 0 < b) (hθ : Irrational (θ / Real.pi))
    (hlaw : ∀ m : ℕ, wordLaw U (repWord v m) = a + b * Real.cos (m * (2 * θ)))
    {ε : ℝ} (hε : ε < b) (N : ℕ) :
    ∃ K : ℕ, ∀ (n : ℕ), n ≤ N → ∀ (g : A → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      ∃ m : ℕ, m * v.length ≤ K ∧
        ε < |wordRealized g μ ξ (repWord v m) - wordLaw U (repWord v m)|

/-- T3i-rate (registered, regime (i)): the single-gate lower rate for a periodic schedule. -/
theorem schedule_lower_rate {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (v : List A)
    {a b θ c ε : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hlaw : ∀ m : ℕ, wordLaw U (repWord v m) = a + b * Real.cos (m * (2 * θ)))
    (M n : ℕ) (g : A → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ)
    (hμ : ∀ i, 0 ≤ μ i) (hμ1 : ∑ i, μ i = 1) (hξ : ∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1)
    (h : ∀ m ≤ M, |wordRealized g μ ξ (repWord v m) - wordLaw U (repWord v m)| ≤ ε) :
    2 * c * ((b / 2 - ε) * (M + 1)
        - (|a| / |Real.sin θ| + b / (2 * |Real.sin (2 * θ)|))) ≤ (n : ℝ) ^ 2

/-- C14 (registered control): the hypothesis `hlaw` of the regime-(i) statements is inhabited,
by the one-letter period `[true]` of `flipPair θ`, with `a = b = 1/2`. -/
theorem flipPair_hlaw (θ : ℝ) (m : ℕ) :
    wordLaw (flipPair θ) (repWord [true] m) = 1 / 2 + 1 / 2 * Real.cos (m * (2 * θ))
```

### 2.2 Reading and route

- **The hypothesis `hlaw`.** For any 2×2 unitary period matrix `W = wordMat U v` with eigenvectors
  `e₁`, `e₂`, `(W^m)₀₀ = p λ₁^m + q λ₂^m` with `p = |⟨0|e₁⟩|²`, `q = |⟨0|e₂⟩|²`, so
  `wordLaw U (repWord v m) = p² + q² + 2pq cos(m·Δ)`, where `Δ` is the difference of the
  eigenphases. `hlaw` therefore holds with `a = p² + q²`, `b = 2pq` and `2θ = Δ`. This is a paper
  computation and is not registered; the registered statements take `hlaw` as a hypothesis, and C14
  shows it is inhabited. That a particular noncommuting period, such as `[true, false]` in
  `densePair (π√2) (π√2)`, has `Δ/2π` irrational or badly approximable is paper-only.
- **Route.** `word_rep` by induction on `m` with `List.foldl_append`. `schedule_unbounded` is the
  proof of T2c-unb applied to the bijection `wordPerm g v`: the realized sequence has a period
  dividing `N!`, and a periodic sequence cannot stay within `ε < b` of `a + b cos(2mθ)` at two
  multiples of the period where the cosine is near `1` and near `-1`. `schedule_lower_rate` is the
  proof of `carrier_lower_rate` with the test sequence `cos(2mθ)`:
  `(a + b cos 2mθ) cos 2mθ = a cos 2mθ + b/2 + (b/2) cos 4mθ`, and `periodic_cos_sum` bounds the two
  oscillating sums by `|a|/|sin θ|` and `b/(2|sin 2θ|)`. At `a = b = 1/2` it is
  `carrier_lower_rate`.
- **What regime (i) decides.** A periodic schedule reduces at multiples of its period to one
  bijection, so the single-gate laws transfer: unboundedness at every `ε < b`, and a lower rate of
  order `√M` in the number `M` of periods, that is of order `√(K/|v|)` in the horizon. In regime (i)
  noncommutativity enters these statements only through the period matrix `W`. No upper
  construction is registered for regime (i) beyond what `flipPair_tracks` gives for the solvable
  pair.

### 2.3 Controls

- C12 `word_single`: the word model restricts to the single-gate model, so the regime-(i) and
  regime-(ii) results contain the single-gate results and are computed from the same benchmark.
- C14 `flipPair_hlaw`: `hlaw` is inhabited; with C9, `schedule_lower_rate` has inhabited
  hypotheses at `θ = π√2`.
- Countercontrol from the single-gate file: C7 (`exact_of_not_irrational`) with `word_rep` shows
  that the irrationality hypothesis of `schedule_unbounded` is load-bearing. Not a new statement.

### 2.4 Outcomes (regime (i))

| Outcome | What it decides |
| --- | --- |
| `word_rep`, `schedule_unbounded`, `schedule_lower_rate` PROVED, C12 and C14 green | Periodic schedules of any gate set whose period law satisfies `hlaw` inherit the single-gate laws at period multiples, with `ε < b` for unboundedness and `ε < b/2` for the rate |
| A statement REFUTED | The reduction or the transfer fails as written; the failure is reported and the statement is not edited |
| OPEN | Nothing is decided for regime (i) |

## 3. Regime (ii): every word, one bijection per gate

### 3.1 Statements

```lean
/-- C13 (registered control): the gates of `flipPair θ` do not commute when `sin θ ≠ 0`. -/
theorem flipPair_noncomm {θ : ℝ} (hθ : Real.sin θ ≠ 0) : rot θ * flip2 ≠ flip2 * rot θ

/-- T3ii-unb (registered, regime (ii)): one fixed bijection per gate for every word; some word
oscillating at an irrational angle forces an unbounded carrier at every `ε < b`. -/
theorem words_unbounded {A : Type*} (U : A → Matrix (Fin 2) (Fin 2) ℂ) (v : List A)
    {a b θ : ℝ} (hb : 0 < b) (hθ : Irrational (θ / Real.pi))
    (hlaw : ∀ m : ℕ, wordLaw U (repWord v m) = a + b * Real.cos (m * (2 * θ)))
    {ε : ℝ} (hε : ε < b) (N : ℕ) :
    ∃ K : ℕ, ∀ (n : ℕ), n ≤ N → ∀ (g : A → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      ∃ w : List A, w.length ≤ K ∧ ε < |wordRealized g μ ξ w - wordLaw U w|

/-- T3ii-flip-low (registered, regime (ii)): the solvable pair at `θ = π√2` inherits the
single-gate lower rate. -/
theorem flipPair_lower {ε : ℝ} (hε0 : 0 < ε) (hε : ε < 1 / 4) :
    ∃ (c₀ : ℝ) (K₀ : ℕ), 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ w : List Bool, w.length ≤ K →
          |wordRealized g μ ξ w - wordLaw (flipPair (Real.pi * Real.sqrt 2)) w| ≤ ε) →
        c₀ * (K : ℝ) ^ ((1 : ℝ) / 2) ≤ n

/-- T3ii-flip-up (registered, regime (ii)): for the solvable pair, a dihedral carrier of at most
`2(√(πK/(cε)) + 1)` states tracks every word of length at most `K`, with a valid law. -/
theorem flipPair_tracks {θ c ε : ℝ} (hc : 0 < c)
    (hba : ∀ (p : ℤ) (q : ℕ), 0 < q → c / (q : ℝ) ^ 2 ≤ |θ / Real.pi - p / q|)
    (hε : 0 < ε) (K : ℕ) :
    ∃ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
      (n : ℝ) ≤ 2 * (Real.sqrt (Real.pi * K / (c * ε)) + 1) ∧
      (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
      ∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w - wordLaw (flipPair θ) w| ≤ ε
```

### 3.2 Reading and route

- **`words_unbounded`** follows from `schedule_unbounded` with `w = repWord v m`, whose length is
  `m · |v|`.
- **`flipPair_lower`** follows from `carrier_lower_sqrt_two` through C12: the words
  `List.replicate k true` are among those tracked, and their benchmark is `gateLaw (π√2) k`.
- **`flipPair_tracks`, the dihedral construction (paper).** Since `flip2 · rot θ · flip2 = rot(-θ)`,
  every word equals `flip2^e · rot(tθ)` with `e ∈ {0, 1}` and `|t| ≤ |w|`: a `true` letter changes
  `t` by `(-1)^e`, and a `false` letter changes `e`. Its benchmark is `cos²(tθ)` for `e = 0` and
  `sin²(tθ)` for `e = 1`. Take `q`, `p` from Dirichlet's theorem
  (`Real.exists_int_int_abs_mul_sub_le`) as in T2c-ba, the carrier `ℤ/q × ℤ/2` of `2q` states,
  `g true (j, f) = (j + 1, f)`, `g false (j, f) = (-j, f + 1)`, `μ = δ_(0,0)`, and
  `ξ(j, f) = cos²(jπp/q)` for `f = 0` and `sin²(jπp/q)` for `f = 1`. The carrier state after `w` is
  `((-1)^e t mod q, e)`, `ξ` is even in `j` and `q`-periodic, and the error is at most
  `|t| · |θ - πp/q| ≤ K |θ - πp/q|`, which is at most `ε` for `q ≤ √(πK/(cε)) + 1` by the
  computation of T2c-ba. The law is valid.
- **What it decides.** `flipPair θ` has noncommuting gates for `sin θ ≠ 0` (C13), and for badly
  approximable `θ/π` its regime-(ii) carrier growth is `Θ(√K)` at fixed `ε ∈ (0, 1/4)`, as for the
  single gate (lower side by `carrier_lower_rate` through C12, registered at `θ = π√2` as
  `flipPair_lower`). So noncommutativity of the gates does not by itself raise the exponent: this
  pair is a counterexample to that implication, and only to it. The construction uses that the
  group generated by the two gates is virtually abelian (dihedral), so it says nothing about gate
  sets whose group is not.

### 3.3 Controls

- C13 `flipPair_noncomm`: the pair is noncommuting, so the survival result is not a commuting case.
- C12 with `carrier_lower_sqrt_two`: the lower bound of `flipPair_lower` is computed from the
  single-gate benchmark it contains.
- `flipPair_tracks` at C9 (`c = 1/4`) shows that the hypotheses of `flipPair_lower` are met at every
  `K` and that its exponent `1/2` cannot be raised, as C11 does for the single gate.

### 3.4 Outcomes (regime (ii), solvable pair)

| Outcome | What it decides |
| --- | --- |
| `flipPair_lower` and `flipPair_tracks` PROVED, C13 green | Single-gate scaling `Θ(√K)` survives for a noncommuting but virtually abelian gate pair, over valid laws, at `ε ∈ (0, 1/4)`, `θ = π√2`. A separating example: noncommutativity is not sufficient for faster growth |
| `flipPair_tracks` REFUTED | The dihedral construction is wrong as written; the solvable-pair question is reopened |
| `words_unbounded` PROVED | Regime (ii) is unbounded for any gate set containing an irrationally oscillating word |
| OPEN | Nothing is decided for the solvable pair |

## 4. Regime (ii): the dense pair, two fixed forms

For `densePair (π√2) (π√2)` the group generated by the gates is expected, on paper, not to be
virtually abelian; this is not established here. Two forms are fixed now, before any attempt.

```lean
/-- Fixed form S (dense pair, faster than single-gate scaling). -/
theorem dense_faster :
    ∃ (ε₀ s c₀ : ℝ) (K₀ : ℕ), 0 < ε₀ ∧ 1 / 2 < s ∧ 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w
            - wordLaw (densePair (Real.pi * Real.sqrt 2) (Real.pi * Real.sqrt 2)) w| ≤ ε₀) →
        c₀ * (K : ℝ) ^ s ≤ n

/-- Fixed form W (dense pair, single-gate scaling survives). -/
theorem dense_survives :
    ∀ (ε s : ℝ), 0 < ε → 1 / 2 < s → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
      ∃ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (n : ℝ) ≤ (K : ℝ) ^ s ∧
        (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
        ∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w
            - wordLaw (densePair (Real.pi * Real.sqrt 2) (Real.pi * Real.sqrt 2)) w| ≤ ε

/-- C15 (registered control): the fixed forms S and W exclude each other. -/
theorem S_excl_W :
    (∃ (ε₀ s c₀ : ℝ) (K₀ : ℕ), 0 < ε₀ ∧ 1 / 2 < s ∧ 0 < c₀ ∧ ∀ K : ℕ, K₀ ≤ K →
      ∀ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (∀ i, 0 ≤ μ i) → ∑ i, μ i = 1 → (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) →
        (∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w
            - wordLaw (densePair (Real.pi * Real.sqrt 2) (Real.pi * Real.sqrt 2)) w| ≤ ε₀) →
        c₀ * (K : ℝ) ^ s ≤ n) →
    (∀ (ε s : ℝ), 0 < ε → 1 / 2 < s → ∃ K₀ : ℕ, ∀ K : ℕ, K₀ ≤ K →
      ∃ (n : ℕ) (g : Bool → Equiv.Perm (Fin n)) (μ ξ : Fin n → ℝ),
        (n : ℝ) ≤ (K : ℝ) ^ s ∧
        (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1 ∧ (∀ i, 0 ≤ ξ i ∧ ξ i ≤ 1) ∧
        ∀ w : List Bool, w.length ≤ K → |wordRealized g μ ξ w
            - wordLaw (densePair (Real.pi * Real.sqrt 2) (Real.pi * Real.sqrt 2)) w| ≤ ε) →
    False
```

- **S and W exclude each other** (C15 `S_excl_W`, registered as a control at the independent
  review's suggestion; kernel-feasible). If S holds with `ε₀`, `s₀`, `c₀`, then W at `ε = ε₀` and
  `s = (1/2 + s₀)/2` gives `c₀ K^{s₀} ≤ n ≤ K^s` for all large `K`, which fails. They are not
  exhaustive: both can fail.
- **Known bounds (paper, not registered).** By `words_unbounded` with `v = [true]`, whose law is
  that of C14 because `densePair θ φ true = flipPair θ true = rot θ`, the growth is unbounded at
  every `ε < 1/2`. For `ε ∈ (0, 1/4)`, `flipPair_lower`'s argument applies to the words
  `List.replicate k true`, so the growth is at least of order `√K`. At every `ε ≥ 0`, the words of
  length at most `K` embedded as a tree (state `w`, `g a w = w ++ [a]` for `|w| < K`, extended to
  bijections; `μ = δ_[]`, `ξ(w) = wordLaw w`) track exactly on `2^{K+1} - 1` states. S and W sit
  between these. The `2^{K+1} − 1` bound is crude; a paper discretization of the Bloch sphere
  suggests a polynomial bound, not checked here.
- **An unchecked paper sketch (from the independent review, no claim).** Partition the Bloch
  sphere into `N` cells of equal area and diameter `O(N^{-1/2})`; for each gate's rotation, Hall's
  theorem would give a permutation of the cells moving each cell to one that meets its image;
  rotations are isometries, so the errors would add to `O(K·N^{-1/2})` after `K` steps, and the
  benchmark `(1 + z)/2` is Lipschitz. With `μ` at the north-pole cell this would track every word of
  length at most `K` within `ε` on `N = O(K²/ε²)` states, for every finite set of 2×2 unitaries. If
  it holds, the exponent at issue between S and W lies in `[1/2, 2]`. It has not been checked by the
  writer, is not registered and is not used by any statement here.
- **Decision rule, fixed now.** S PROVED: for `densePair (π√2) (π√2)`, at some fixed accuracy
  `ε₀ > 0`, every valid regime-(ii) realization to horizon `K` needs at least `c₀ K^s` states for
  some `s > 1/2`, faster than the `O(√K)` that T2c-ba gives for the single gate `rot (π√2)` at that
  accuracy. W PROVED: for this pair, at every fixed accuracy, `K^s` states suffice for every
  `s > 1/2`; with the paper lower bound above, single-gate scaling survives at `ε ∈ (0, 1/4)` up to
  factors below every power. Either is a finding of equal standing, and neither extends to other
  gate sets. A kernel refutation of one form, without a proof of the other, is labelled REFUTED for
  that form, and the other stays OPEN. Neither proved nor refuted: OPEN, with the gap stated.
  Neither form is edited after an attempt begins.
- **Kernel feasibility.** Neither form is kernel-feasible within this amendment's budget. The work
  is a bounded paper investigation (§6). A kernel attempt needs a further amendment registering the
  route, with these statements unchanged.

## 5. Productivity (§A.31), fixed now

For the multi-gate extension, the investigation is a gem iff S or W, exactly as committed in §4,
is PROVED in the kernel. No later amendment changes this rule or the forms S and W. A weakened
form of either is a new proposition and does not count toward this rule. Within this amendment's
budget neither form is attempted in the kernel (§4), so this amendment alone yields no gem. The
solvable-pair survival is the counterexample the owner named as a valuable outcome; it is
recorded as such, and it is not the gem. The
regime-(i) reduction (`word_rep` and its two corollaries) and the solvable-pair survival
(`flipPair_lower`, `flipPair_tracks`) are recorded with their own labels and output classes, but do
not by themselves make the extension a gem: both follow from the single-gate results and the
virtually abelian structure of the solvable pair. The output class of every result is assigned by
the independent result review.

## 6. Budget, stops and labels

- Labels as in `PLAN.md` §5 (PROVED, REFUTED, OPEN), for the statements as committed here. A
  statement other than S and W is reformulated only by weakening it, recorded beside the original. A
  form found during an attempt is a new proposition, reported as found in discovery, and is not
  labelled under this amendment.
- Kernel-feasible, in this order: C12, C13, C14, C15, `word_rep`, `schedule_unbounded`,
  `schedule_lower_rate`, `words_unbounded`, `flipPair_lower`, `flipPair_tracks`. Budget about two
  working sessions in all, `flipPair_tracks` about one of them; then OPEN with the gap stated.
  Controls are proved before the verdicts that rest on them are printed.
- Paper-only: the `hlaw` instance for a noncommuting period (§2.2), the density of the group of
  `densePair (π√2) (π√2)`, and S and W. One bounded paper session for S and W, then either a further
  amendment registering a route or OPEN.
- Stops: those of `PLAN.md` §6. In addition, if a route step fails on paper during a kernel
  attempt, the attempt stops and the failure is reported; no statement is edited to fit. No
  simulation is run.

## 7. Scope of the conclusions

Every conclusion is conditional on the carrier model (§0): a finite carrier, one fixed bijection per
gate, a single read in a fixed basis, and a valid law where stated. Rates are stated only for
`ε ∈ (0, 1/4)`; for `1/4 ≤ ε < 1/2` only upper bounds (for the single gate and the solvable pair)
and unboundedness are available. Conclusions about Liouville-type angles hold only along
subsequences of horizons depending on `s` and `ε`. The two fixed gate pairs are examples; no
statement here covers every noncommuting gate set.

**Kind of result.** Every registered statement is a mathematical result about the carrier model of
§0. The gate matrices enter only as the comparator (`PLAN.md` §4). Physical applicability, that is,
whether a finite carrier with one fixed bijection per gate describes any physical system or OI's
substratum, is not addressed. No statement here derives a quantum rule from the substratum, and
none adds a premise. A foundational derivation is outside this amendment.

**Connection to #1220.** Not assessed in this amendment.

**Later items, in the owner's order (#914 comment 7454604265), not registered here:** resource
bounds for general quantum systems; Q3 (stochastic rather than deterministic underlying dynamics);
observational capacity; the sharp dependence on `ε`.

## 8. Goal link (§A.47)

Serves #1216, ranked foundational by the owner. It decides, for periodic schedules (regime (i)) and
for two fixed gate pairs (regime (ii)), whether the carrier growth a Level-B class must declare
exceeds the single-gate rate: whether noncommutativity alone forces faster growth (the solvable
pair) and, for one dense pair, whether it does. It does not presuppose the answer.

## 9. §A.42 item 8 trace

One reference to content off `main` is added beyond those traced in `PLAN.md` §8: #914 comment
7454604265, the owner's direction (`amaybaum`, 2026-12-06T08:23Z), recorded verbatim on GitHub. It
is support on GitHub, not on `main`, for the scope and order of this extension (header; §7, later
items); owner records are kept in Issues (§A.45). It supports no mathematical statement. The issue
numbers #1216 and #1220 are planning references. Results will rest on `FinPrecHorizon.lean` in this
directory.
