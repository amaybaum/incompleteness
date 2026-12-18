import Installation

/-!
# A necessary projection of an exceptional release

Only the coordinates of the installed equations are changed. We do not choose a
physical lift or identify decoders for different unknown starts. Both possible
alignments of the actuator arm are kept. Nothing is required of the archive.
-/

namespace A3.Exclusion
open Nine

def Exception (n : Nine) (t : K) : Prop :=
  n.B t ≠ n.D ∧ (∀ x, x ≠ t → n.B x = n.D) ∧ ∀ x, n.A x = n.e t

def shift (n : Nine) : Nine :=
  ⟨n.p - n.q, 0, n.u + n.z, n.v - n.z, n.w + n.z, 0, n.C - n.q, n.d, n.D - n.z⟩

def scale (n : Nine) (k : K) : Nine :=
  ⟨k * n.p, k * n.q, g k * n.u, g k * n.v, g k * n.w, g k * n.z,
    k * n.C, k * n.d, g k * n.D⟩

private theorem pm : ∀ a b i : K, a + i + (b - i) = a + b := by decide
private theorem mp : ∀ a b i : K, a - i + (b + i) = a + b := by decide
private theorem sp : ∀ a b i : K, a - (b + i) = a - b - i := by decide
private theorem sm : ∀ a b i : K, a - (b - i) = a - b + i := by decide
private theorem ss : ∀ a b i : K, a - i = b - i ↔ a = b := by decide

theorem shifted (n : Nine) (x : K) :
    (shift n).B (x+n.q) = n.B x - n.z ∧ (shift n).e (x+n.q) = n.e x ∧
    (shift n).A (x+n.q) = n.A x := by
  let m := shift n
  let y := x + n.q
  have r' : m.r y = n.r x - n.z := by
    simp only [r, m, y, shift, pm, sp]
  have s' : m.s y = n.s x + n.z := by
    simp only [s, m, y, shift, add_zero, sm]
  have v' : m.V₂ y = n.V₂ x - n.q := by
    rw [V₂, V₂, r', s', mp, show y = x+n.q from rfl, sp]
  have p' : m.P₂ y = n.P₂ x + n.q := by
    rw [P₂, P₂, r']
    simp only [m, shift, mp, sm]
  have q' : m.Q₂ y = n.Q₂ x + n.q := by
    rw [Q₂, Q₂, s']
    simp only [m, shift, add_zero, sub_zero, sub_add]
  have h' : m.h y = n.h x - n.z := by
    rw [h, h, p']
    simp only [m, shift, pm, sp]
  have f' : m.f y = n.f x + n.z := by
    rw [f, f, q']
    simp only [m, shift, pm, sub_zero, sub_add]
  have a' : m.α y = n.α x + n.z := by rw [α, α, v', p', r', mp, sm]
  have b' : m.β y = n.β x - n.z := by rw [β, β, v', q', s', mp, sp]
  have l' : m.L y = n.L x - n.q := by rw [Nine.L, Nine.L, a', h', p', pm, sp]
  have m' : m.M y = n.M x - n.q := by rw [M, M, b', f', q', mp, sp]
  have t' : m.T y = n.T x + n.q := by
    rw [T, T, h', f', mp]
    simp only [m, shift, sm]
  have z' : m.Z y = n.Z x + n.q := by rw [Z, Z, a', b', v', pm, sm]
  have j' : m.j y = n.j x + n.z := by rw [j, j, l', t', h', mp, sm]
  have d' : m.δ y = n.δ x + n.z := by rw [δ, δ, z', m', b', pm, sm]
  have e' : m.e y = n.e x := by rw [e, e, f']; simp only [m, shift, pm]
  have b5 : m.B y = n.B x - n.z := by rw [B, B, m', t', e', f', mp, sp]
  refine ⟨b5, e', ?_⟩
  change m.A y = n.A x
  rw [A, A, R₆, R₆, d', b5, j', m', t', pm, pm, sm, sp, pm]

private theorem ma : ∀ k a b : K, k*a + k*b = k*(a+b) := by decide
private theorem ms : ∀ k a b : K, k*a - k*b = k*(a-b) := by decide
private theorem cancel : ∀ k a b : K, k ≠ 0 → (k*a = k*b ↔ a = b) := by decide

theorem scaled (n : Nine) (k x : K) :
    (scale n k).B (k*x) = g k * n.B x ∧ (scale n k).e (k*x) = k * n.e x ∧
    (scale n k).A (k*x) = k * n.A x := by
  let m := scale n k
  let y := k * x
  have r' : m.r y = g k * n.r x := by
    simp only [r, m, y, scale, ma, g_mul, ms]
  have s' : m.s y = g k * n.s x := by
    simp only [s, m, y, scale, ma, g_mul, ms]
  have v' : m.V₂ y = k * n.V₂ x := by
    rw [V₂, V₂, r', s', ma, g_mul, g_g, show y = k*x from rfl, ms]
  have p' : m.P₂ y = k * n.P₂ x := by
    rw [P₂, P₂, r']; simp only [m, scale, ma, g_mul, g_g, ms]
  have q' : m.Q₂ y = k * n.Q₂ x := by
    rw [Q₂, Q₂, s']; simp only [m, scale, ma, g_mul, g_g, ms]
  have h' : m.h y = g k * n.h x := by
    rw [h, h, p']; simp only [m, scale, ma, g_mul, ms]
  have f' : m.f y = g k * n.f x := by
    rw [f, f, q']; simp only [m, scale, ma, g_mul, ms]
  have a' : m.α y = g k * n.α x := by rw [α, α, v', p', r', ma, g_mul, ms]
  have b' : m.β y = g k * n.β x := by rw [β, β, v', q', s', ma, g_mul, ms]
  have l' : m.L y = k * n.L x := by rw [Nine.L, Nine.L, a', h', p', ma, g_mul, g_g, ms]
  have m' : m.M y = k * n.M x := by rw [M, M, b', f', q', ma, g_mul, g_g, ms]
  have t' : m.T y = k * n.T x := by
    rw [T, T, h', f']; simp only [m, scale, ma, g_mul, g_g, ms]
  have z' : m.Z y = k * n.Z x := by rw [Z, Z, a', b', v', ma, g_mul, g_g, ms]
  have j' : m.j y = g k * n.j x := by rw [j, j, l', t', h', ma, g_mul, ms]
  have d' : m.δ y = g k * n.δ x := by rw [δ, δ, z', m', b', ma, g_mul, ms]
  have e' : m.e y = k * n.e x := by rw [e, e, f']; simp only [m, scale, ma, g_mul, g_g, ms]
  have b5 : m.B y = g k * n.B x := by rw [B, B, m', t', e', f', ma, ma, g_mul, ms]
  refine ⟨b5, e', ?_⟩
  change m.A y = k * n.A x
  rw [A, A, R₆, R₆, d', b5, j', m', t']
  simp only [ma, g_mul, g_g, ms]

theorem shift_exception (n : Nine) (t : K) (E : Exception n t) :
    Exception (shift n) (t+n.q) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [(shifted n t).1]
    exact fun he => E.1 ((ss _ _ _).mp he)
  · intro y hy
    obtain ⟨x, rfl⟩ : ∃ x, x + n.q = y := ⟨y-n.q, sub_add _ _⟩
    rw [(shifted n x).1, E.2.1 x (fun h => hy (congrArg (· + n.q) h))]
    rfl
  · intro y
    obtain ⟨x, rfl⟩ : ∃ x, x + n.q = y := ⟨y-n.q, sub_add _ _⟩
    rw [(shifted n x).2.2, (shifted n t).2.1, E.2.2 x]

theorem scale_exception (n : Nine) (k t : K) (hk : k ≠ 0) (E : Exception n t) :
    Exception (scale n k) (k*t) := by
  have surj : ∀ k y : K, k ≠ 0 → k*(g k*y) = y := by decide
  have inv : g k ≠ 0 := fun h => hk (g_inj (h.trans g_zero.symm))
  refine ⟨?_, ?_, ?_⟩
  · rw [(scaled n k t).1]
    exact fun he => E.1 ((cancel _ _ _ inv).mp he)
  · intro y hy
    obtain ⟨x, rfl⟩ : ∃ x, k*x = y := ⟨g k*y, surj k y hk⟩
    rw [(scaled n k x).1, E.2.1 x (fun h => hy (congrArg (k * ·) h))]
    rfl
  · intro y
    obtain ⟨x, rfl⟩ : ∃ x, k*x = y := ⟨g k*y, surj k y hk⟩
    rw [(scaled n k x).2.2, (scaled n k t).2.1, E.2.2 x]

theorem normalize (n : Nine) (t : K) (E : Exception n t) :
    ∃ m : Nine, ∃ s : K, m.q = 0 ∧ m.z = 0 ∧ (m.v = 0 ∨ m.v = 1) ∧ Exception m s := by
  let k : K := if n.v = n.z then 1 else n.v - n.z
  have rule : ∀ v z : K, let a : K := if v = z then 1 else v-z;
                          a ≠ 0 ∧ (g a * (v-z) = 0 ∨ g a * (v-z) = 1) := by decide
  have z0 : ∀ a : K, a*0 = 0 := by decide
  refine ⟨scale (shift n) k, k*(t+n.q), z0 k, z0 (g k), (rule n.v n.z).2, ?_⟩
  exact scale_exception _ k _ (rule n.v n.z).1 (shift_exception n t E)

#print axioms shifted
#print axioms scaled
#print axioms shift_exception
#print axioms scale_exception
#print axioms normalize

end A3.Exclusion
