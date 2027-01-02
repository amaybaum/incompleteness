import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic

/-! Rounded wave rule on any six-regular "neighbour table". `V` = sites, `nb v i` = i-th neighbour. -/
namespace Vac
variable {V : Type*}

def R (m : ℤ) : ℤ := (m + 1) / 3
def A (nb : V → Fin 6 → V) (f : V → ℤ) (v : V) : ℤ := ∑ i, f (nb v i)

/-- unwrapped rule -/
def tr (nb : V → Fin 6 → V) (x0 x1 : V → ℤ) : ℕ → V → ℤ
  | 0 => x0
  | 1 => x1
  | (t+2) => fun v => R (A nb (tr nb x0 x1 (t+1)) v) - tr nb x0 x1 t v

theorem R_add3 (m k : ℤ) : R (m + 3 * k) = R m + k := by unfold R; omega
theorem R_small (S e : ℤ) (h : S % 3 = 0) (h1 : -1 ≤ e) (h2 : e ≤ 1) : R (S + e) = R S := by
  unfold R; omega

/-- Which unit disturbances pass: +1 only at residue 1, -1 only at residue 2. -/
theorem pass_plus (S : ℤ) : R (S+1) - R S = if S % 3 = 1 then 1 else 0 := by
  unfold R; split <;> omega
theorem pass_minus (S : ℤ) : R (S-1) - R S = if S % 3 = 2 then -1 else 0 := by
  unfold R; split <;> omega

theorem A_add (nb : V → Fin 6 → V) (f g : V → ℤ) (v : V) :
    A nb (fun x => f x + g x) v = A nb f v + A nb g v := by
  simp [A, Finset.sum_add_distrib]
theorem A_smul (nb : V → Fin 6 → V) (c : ℤ) (g : V → ℤ) (v : V) :
    A nb (fun x => c * g x) v = c * A nb g v := by simp [A, Finset.mul_sum]

/-! ### Pinning -/
/-- If |Σ_nn d - 6 d| ≤ 1 everywhere, the pattern stands still for ever. -/
theorem pinned (nb : V → Fin 6 → V) (d : V → ℤ)
    (h : ∀ v, -1 ≤ A nb d v - 6 * d v ∧ A nb d v - 6 * d v ≤ 1) :
    ∀ t, tr nb d d t = d := by
  have key : ∀ t, tr nb d d t = d ∧ tr nb d d (t+1) = d := by
    intro t; induction t with
    | zero => exact ⟨rfl, rfl⟩
    | succ t ih =>
      refine ⟨ih.2, ?_⟩
      funext v
      change R (A nb (tr nb d d (t+1)) v) - tr nb d d t v = d v
      rw [ih.1, ih.2]; have := h v; unfold R; omega
  exact fun t => (key t).1

/-- Deaf vacuum: if every neighbour sum of the background is divisible by 3 at all times, a disturbance
whose neighbour sums are at most one in size on its two first slices never moves: e(t+2) = -e(t). -/
theorem deaf (nb : V → Fin 6 → V) (x0 x1 e0 e1 : V → ℤ)
    (hs : ∀ t v, A nb (tr nb x0 x1 (t+1)) v % 3 = 0)
    (h0 : ∀ v, -1 ≤ A nb e0 v ∧ A nb e0 v ≤ 1) (h1 : ∀ v, -1 ≤ A nb e1 v ∧ A nb e1 v ≤ 1) :
    ∀ t v, tr nb (fun x => x0 x + e0 x) (fun x => x1 x + e1 x) (t+2) v - tr nb x0 x1 (t+2) v
      = -(tr nb (fun x => x0 x + e0 x) (fun x => x1 x + e1 x) t v - tr nb x0 x1 t v) := by
  set y := tr nb (fun x => x0 x + e0 x) (fun x => x1 x + e1 x) with hy
  set x := tr nb x0 x1 with hx
  have small : ∀ t, (∀ v, -1 ≤ A nb (fun w => y t w - x t w) v ∧ A nb (fun w => y t w - x t w) v ≤ 1) ∧
      (∀ v, -1 ≤ A nb (fun w => y (t+1) w - x (t+1) w) v ∧ A nb (fun w => y (t+1) w - x (t+1) w) v ≤ 1) ∧
      (∀ v, y (t+2) v - x (t+2) v = -(y t v - x t v)) := by
    have step : ∀ t, (∀ v, -1 ≤ A nb (fun w => y (t+1) w - x (t+1) w) v ∧
        A nb (fun w => y (t+1) w - x (t+1) w) v ≤ 1) → ∀ v, y (t+2) v - x (t+2) v = -(y t v - x t v) := by
      intro t h v
      have e : A nb (y (t+1)) v = A nb (x (t+1)) v + A nb (fun w => y (t+1) w - x (t+1) w) v := by
        rw [← A_add]; congr 1; funext w; ring
      change (R (A nb (y (t+1)) v) - y t v) - (R (A nb (x (t+1)) v) - x t v) = _
      rw [e, R_small _ _ (hs t v) (h v).1 (h v).2]; ring
    intro t; induction t with
    | zero =>
      have a0 : ∀ v, -1 ≤ A nb (fun w => y 0 w - x 0 w) v ∧ A nb (fun w => y 0 w - x 0 w) v ≤ 1 := by
        intro v; have : (fun w => y 0 w - x 0 w) = e0 := by funext w; simp [hy, hx, tr]
        rw [this]; exact h0 v
      have a1 : ∀ v, -1 ≤ A nb (fun w => y 1 w - x 1 w) v ∧ A nb (fun w => y 1 w - x 1 w) v ≤ 1 := by
        intro v; have : (fun w => y 1 w - x 1 w) = e1 := by funext w; simp [hy, hx, tr]
        rw [this]; exact h1 v
      exact ⟨a0, a1, step 0 a1⟩
    | succ t ih =>
      have b : ∀ v, -1 ≤ A nb (fun w => y (t+2) w - x (t+2) w) v ∧
          A nb (fun w => y (t+2) w - x (t+2) w) v ≤ 1 := by
        intro v
        have : (fun w => y (t+2) w - x (t+2) w) = fun w => (-1) * (y t w - x t w) := by
          funext w; rw [ih.2.2 w]; ring
        rw [this, A_smul]; have := ih.1 v; omega
      exact ⟨ih.2.1, b, step (t+1) b⟩
  exact fun t => (small t).2.2

/-! ### The noise vacuum: exact wave law in the mean -/
/-- companion linear sequence -/
def w (nb : V → Fin 6 → V) (u : V → ℤ) : ℕ → V → ℤ
  | 0 => fun _ => 0
  | 1 => u
  | (t+2) => fun v => A nb (w nb u (t+1)) v - 9 * w nb u t v

/-- Shift by 3^K u at slice 1: explicit effect up to slice K+1. -/
theorem shift (nb : V → Fin 6 → V) (x0 x1 u : V → ℤ) (K : ℕ) :
    ∀ t, t ≤ K → (∀ v, tr nb x0 (fun a => x1 a + 3^K * u a) t v = tr nb x0 x1 t v + 3^(K+1-t) * w nb u t v)
      ∧ (∀ v, tr nb x0 (fun a => x1 a + 3^K * u a) (t+1) v = tr nb x0 x1 (t+1) v + 3^(K-t) * w nb u (t+1) v) := by
  intro t; induction t with
  | zero => intro _; exact ⟨fun v => by simp [tr, w], fun v => by simp [tr, w]⟩
  | succ t ih =>
    intro ht
    obtain ⟨a, b⟩ := ih (by omega)
    refine ⟨fun v => by rw [b v]; congr 3; omega, fun v => ?_⟩
    change R (A nb (tr nb x0 (fun a => x1 a + 3^K * u a) (t+1)) v) - tr nb x0 (fun a => x1 a + 3^K * u a) t v
      = (R (A nb (tr nb x0 x1 (t+1)) v) - tr nb x0 x1 t v) + 3^(K-(t+1)) * (A nb (w nb u (t+1)) v - 9 * w nb u t v)
    have hf : tr nb x0 (fun a => x1 a + 3^K * u a) (t+1) =
        fun v => tr nb x0 x1 (t+1) v + 3^(K-t) * w nb u (t+1) v := funext b
    rw [hf, A_add, A_smul, a v]
    obtain ⟨j, hj⟩ : ∃ j, K = t + 1 + j := ⟨K - (t+1), by omega⟩
    have e1 : K - t = j + 1 := by omega
    have e2 : K - (t+1) = j := by omega
    have e3 : K + 1 - t = j + 2 := by omega
    rw [e1, e2, e3]
    have : (3:ℤ)^(j+1) * A nb (w nb u (t+1)) v = 3 * (3^j * A nb (w nb u (t+1)) v) := by ring
    rw [this, R_add3]; ring

theorem A_congr3 (nb : V → Fin 6 → V) (f g : V → ℤ) (h : ∀ v, f v % 3 = g v % 3) (v : V) :
    A nb f v % 3 = A nb g v % 3 := by
  have : ∀ v, (3:ℤ) ∣ f v - g v := fun v => by have := h v; omega
  have h2 : (3:ℤ) ∣ A nb f v - A nb g v := by
    unfold A; rw [← Finset.sum_sub_distrib]; exact Finset.dvd_sum fun i _ => this _
  omega

theorem w_mod (nb : V → Fin 6 → V) (u : V → ℤ) : ∀ t v, w nb u (t+1) v % 3 = ((A nb)^[t] u) v % 3
  | 0, v => rfl
  | 1, v => by simp only [w, Function.iterate_one]; omega
  | (t+2), v => by
    rw [Function.iterate_succ_apply']
    rw [← A_congr3 nb _ _ (w_mod nb u (t+1)) v]
    simp only [w]; omega

/-- three shifts of the residue average out the rounding exactly -/
theorem dither (S D c1 c2 : ℤ) (h1 : c1 % 3 = 1) (h2 : c2 % 3 = 2) :
    (R (S + D) - R S) + (R (S + D + c1) - R (S + c1)) + (R (S + D + c2) - R (S + c2)) = D := by
  unfold R; omega

variable [Fintype V] [DecidableEq V]

/-- noise configuration: each site has an independent uniform symbol in ZMod (3^N), read as an integer 0..3^N-1 -/
abbrev Cfg (V : Type*) (N : ℕ) := V → ZMod (3^N)
def rd {N : ℕ} (lo : V → ℤ) (c : Cfg V N) : V → ℤ := fun v => lo v + ((c v).val : ℤ)

theorem A_iter_add (nb : V → Fin 6 → V) (f g : V → ℤ) : ∀ t v,
    ((A nb)^[t] (fun a => f a + g a)) v = ((A nb)^[t] f) v + ((A nb)^[t] g) v
  | 0, v => rfl
  | t+1, v => by
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', Function.iterate_succ_apply', ← A_add]
    congr 1; funext a; exact A_iter_add nb f g t a
theorem A_iter_smul (nb : V → Fin 6 → V) (c : ℤ) (g : V → ℤ) : ∀ t v,
    ((A nb)^[t] (fun a => c * g a)) v = c * ((A nb)^[t] g) v
  | 0, v => rfl
  | t+1, v => by
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← A_smul]
    congr 1; funext a; exact A_iter_smul nb c g t a

/-- difference of the two runs -/
def D {N : ℕ} (nb : V → Fin 6 → V) (lo x0 e0 e1 : V → ℤ) (t : ℕ) (c : Cfg V N) (v : V) : ℤ :=
  tr nb (fun a => x0 a + e0 a) (fun a => rd lo c a + e1 a) t v - tr nb x0 (rd lo c) t v

/-- adding 3^t j u to the noise: same difference field up to slice t+1, residue moved by j A^(t)u -/
theorem shift_cfg {N : ℕ} (nb : V → Fin 6 → V) (lo x0 e0 e1 u : V → ℤ) (t : ℕ) (ht : t < N) (j : ℤ) (v : V) :
    ∃ cc : ℤ, cc % 3 = (j * ((A nb)^[t+1] u) v) % 3 ∧
      ∀ c : Cfg V N, ∃ c1 : ℤ, c1 % 3 = cc % 3 ∧
      (let c' : Cfg V N := fun a => c a + ((3^t * (j * u a) : ℤ) : ZMod (3^N))
       (∀ x, D nb lo x0 e0 e1 t c' x = D nb lo x0 e0 e1 t c x) ∧
       (∀ x, D nb lo x0 e0 e1 (t+1) c' x = D nb lo x0 e0 e1 (t+1) c x) ∧
       A nb (tr nb x0 (rd lo c') (t+1)) v = A nb (tr nb x0 (rd lo c) (t+1)) v + c1 ∧
       A nb (tr nb (fun a => x0 a + e0 a) (fun a => rd lo c' a + e1 a) (t+1)) v
         = A nb (tr nb (fun a => x0 a + e0 a) (fun a => rd lo c a + e1 a) (t+1)) v + c1) := by
  refine ⟨_, rfl, fun c => ?_⟩
  haveI : NeZero (3^N) := ⟨by positivity⟩
  obtain ⟨m, hm⟩ : ∃ m, N = t + 1 + m := ⟨N - (t+1), by omega⟩
  -- integer lift of the shifted configuration
  have lift : ∀ a, ∃ k : ℤ, (((c a + ((3^t * (j * u a) : ℤ) : ZMod (3^N))).val : ℕ) : ℤ)
      = ((c a).val : ℤ) + 3^t * (j * u a + 3 * k) := by
    intro a
    have h : (((((c a + ((3^t * (j * u a) : ℤ) : ZMod (3^N))).val : ℕ) : ℤ)) : ZMod (3^N))
        = ((((c a).val : ℤ) + 3^t * (j * u a) : ℤ) : ZMod (3^N)) := by
      push_cast; simp
    rw [ZMod.intCast_eq_intCast_iff_dvd_sub] at h
    obtain ⟨k, hk⟩ := h
    refine ⟨-(3^m * k), ?_⟩
    have : ((3^N : ℕ) : ℤ) = 3^t * 3 * 3^m := by rw [hm]; push_cast; ring
    rw [this] at hk; linarith
  choose k hk using lift
  set U : V → ℤ := fun a => j * u a + 3 * k a with hU
  have r1 : rd lo (fun a => c a + ((3^t * (j * u a) : ℤ) : ZMod (3^N))) = fun a => rd lo c a + 3^t * U a := by
    funext a; simp only [rd]; rw [hk a]; ring
  have r2 : (fun a => rd lo (fun a => c a + ((3^t * (j * u a) : ℤ) : ZMod (3^N))) a + e1 a)
      = fun a => (rd lo c a + e1 a) + 3^t * U a := by
    funext a; rw [r1]; ring
  have s1 := shift nb x0 (rd lo c) U t t le_rfl
  have s2 := shift nb (fun a => x0 a + e0 a) (fun a => rd lo c a + e1 a) U t t le_rfl
  refine ⟨A nb (w nb U (t+1)) v, ?_, ?_, ?_, ?_, ?_⟩
  · have h1 : A nb (w nb U (t+1)) v % 3 = ((A nb)^[t+1] U) v % 3 := by
      rw [Function.iterate_succ_apply']; exact A_congr3 nb _ _ (w_mod nb U t) v
    rw [h1, hU, A_iter_add, A_iter_smul, A_iter_smul]; omega
  · intro x; simp only [D]; rw [r2, r1, s1.1 x, s2.1 x]; ring
  · intro x; simp only [D]; rw [r2, r1, s1.2 x, s2.2 x]; ring
  · rw [r1, funext s1.2, A_add, A_smul]; simp
  · rw [r2, funext s2.2, A_add, A_smul]; simp

/-- **Exact wave law in the mean.** Uniform noise mod 3^N on one slice, anything on the other. For every
integer disturbance (e0,e1), the noise-summed difference D obeys 3 (D(t+2)+D(t)) = Σ_nn D(t+1) for t < N,
at every site that is reached from somewhere by a number of (t+1)-step walks not divisible by three. -/
theorem mean_wave {N : ℕ} (nb : V → Fin 6 → V) (lo x0 e0 e1 : V → ℤ) (t : ℕ) (ht : t < N) (v : V)
    (hu : ∃ u : V → ℤ, ((A nb)^[t+1] u) v % 3 = 1) :
    3 * (∑ c : Cfg V N, D nb lo x0 e0 e1 (t+2) c v + ∑ c : Cfg V N, D nb lo x0 e0 e1 t c v)
      = ∑ i, ∑ c : Cfg V N, D nb lo x0 e0 e1 (t+1) c (nb v i) := by
  obtain ⟨u, hu⟩ := hu
  let g : Cfg V N → ℤ := fun c => D nb lo x0 e0 e1 (t+2) c v + D nb lo x0 e0 e1 t c v
  have hg : ∀ c, g c = R (A nb (tr nb (fun a => x0 a + e0 a) (fun a => rd lo c a + e1 a) (t+1)) v)
      - R (A nb (tr nb x0 (rd lo c) (t+1)) v) := by
    intro c; simp only [g, D, tr]; ring
  let sh : ℤ → Cfg V N → Cfg V N := fun j c a => c a + ((3^t * (j * u a) : ℤ) : ZMod (3^N))
  haveI : NeZero (3^N) := ⟨by positivity⟩
  have hsum : ∀ j, ∑ c, g (sh j c) = ∑ c, g c := by
    intro j
    exact Equiv.sum_comp (Equiv.addRight (fun a => ((3^t * (j * u a) : ℤ) : ZMod (3^N)))) g
  have hpt : ∀ c, g c + g (sh 1 c) + g (sh 2 c) = ∑ i, D nb lo x0 e0 e1 (t+1) c (nb v i) := by
    intro c
    obtain ⟨k1, hk1, H1⟩ := shift_cfg nb lo x0 e0 e1 u t ht 1 v
    obtain ⟨k2, hk2, H2⟩ := shift_cfg nb lo x0 e0 e1 u t ht 2 v
    obtain ⟨c1, hc1, -, -, a1, b1⟩ := H1 c
    obtain ⟨c2, hc2, -, -, a2, b2⟩ := H2 c
    have E : A nb (tr nb (fun a => x0 a + e0 a) (fun a => rd lo c a + e1 a) (t+1)) v
        = A nb (tr nb x0 (rd lo c) (t+1)) v + ∑ i, D nb lo x0 e0 e1 (t+1) c (nb v i) := by
      simp only [A, D, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun i _ => by ring
    rw [hg, hg, hg]
    simp only [sh] 
    rw [a1, b1, a2, b2, E]
    exact dither _ _ c1 c2 (by omega) (by omega)
  have h3 : ∑ c, (g c + g (sh 1 c) + g (sh 2 c)) = 3 * ∑ c, g c := by
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, hsum, hsum]; ring
  rw [← Finset.sum_add_distrib, Finset.sum_comm]
  rw [← Finset.sum_congr rfl fun c _ => hpt c, h3]

/-! ### The counting vacuum is a one-time pad -/
/-- the wrapped rule: representatives 0..q-1, pair of slices -/
def stp (q : ℕ) [NeZero q] (nb : V → Fin 6 → V) (s : (V → ZMod q) × (V → ZMod q)) : (V → ZMod q) × (V → ZMod q) :=
  (s.2, fun v => ((R (A nb (fun x => ((s.2 x).val : ℤ)) v) : ℤ) : ZMod q) - s.1 v)

theorem stp_bij (q : ℕ) [NeZero q] (nb : V → Fin 6 → V) : Function.Bijective (stp (V:=V) q nb) := by
  rw [← Finite.injective_iff_bijective]
  rintro ⟨a, b⟩ ⟨c, d⟩ h
  simp only [stp, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  subst h1
  refine Prod.ext ?_ rfl
  funext v; have := congrFun h2 v; simpa using this

/-- A sender adds a message to one cell of the present slice at time s; how much may depend on everything
except that cell (`m` is unchanged when the cell is changed). -/
def send (q : ℕ) (o : V) (m : ((V → ZMod q) × (V → ZMod q)) → ZMod q) (s : (V → ZMod q) × (V → ZMod q)) :
    (V → ZMod q) × (V → ZMod q) := (s.1, Function.update s.2 o (s.2 o + m s))

/-- **One-time pad.** In the counting vacuum, after free evolution for s ticks, any such sending act leaves
the exact count of every later observation f (any set of cells, any times after the act) unchanged. -/
theorem pad (q : ℕ) [NeZero q] (nb : V → Fin 6 → V) (o : V) (m : ((V → ZMod q) × (V → ZMod q)) → ZMod q)
    (hm : ∀ a b x, m (a, Function.update b o x) = m (a, b)) (s : ℕ) {β : Type*} [AddCommMonoid β]
    (f : ((V → ZMod q) × (V → ZMod q)) → β) :
    ∑ x, f (send q o m ((stp q nb)^[s] x)) = ∑ x, f ((stp q nb)^[s] x) := by
  have inj : Function.Injective (send (V:=V) q o m) := by
    rintro ⟨a, b⟩ ⟨c, d⟩ h
    simp only [send, Prod.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    subst h1
    have hoff : ∀ v, v ≠ o → b v = d v := fun v hv => by
      have := congrFun h2 v; simpa [Function.update_of_ne hv] using this
    have hd : d = Function.update b o (d o) := by
      funext v; by_cases hv : v = o
      · subst hv; simp
      · rw [Function.update_of_ne hv]; exact (hoff v hv).symm
    have hmm : m (a, d) = m (a, b) := by rw [hd]; exact hm _ _ _
    have ho := congrFun h2 o
    simp only [Function.update_self, hmm] at ho
    have : b o = d o := add_right_cancel ho
    refine Prod.ext rfl ?_
    funext v; by_cases hv : v = o
    · subst hv; exact this
    · exact hoff v hv
  have b1 : Function.Bijective ((stp (V:=V) q nb)^[s]) := (stp_bij q nb).iterate s
  have b2 : Function.Bijective (send (V:=V) q o m) := (Finite.injective_iff_bijective).1 inj
  rw [(b1.sum_comp fun y => f (send q o m y)), b1.sum_comp f, b2.sum_comp f]

end Vac
#print axioms Vac.pinned
#print axioms Vac.deaf
#print axioms Vac.mean_wave
#print axioms Vac.pad
