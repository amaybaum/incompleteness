/-! L2. Readable at the surface <=> no finite disturbance carries a net amount (A1 / P1). All states V → σ allowed. -/
universe u w
def tot {V : Type u} (B : List V) (f : V → Int) : Int := (B.map f).sum
@[simp] theorem tot_nil {V : Type u} (f : V → Int) : tot [] f = 0 := rfl
@[simp] theorem tot_cons {V : Type u} (a : V) (B : List V) (f : V → Int) : tot (a :: B) f = f a + tot B f := by simp [tot]
theorem tot_congr {V : Type u} (B : List V) (f g : V → Int) (h : ∀ v ∈ B, f v = g v) : tot B f = tot B g := by
  induction B with
  | nil => rfl
  | cons a t ih => rw [tot_cons, tot_cons, h a (by simp), ih (fun v hv => h v (by simp [hv]))]
theorem tot_sub {V : Type u} (B : List V) (f g : V → Int) : tot B (fun v => f v - g v) = tot B f - tot B g := by
  induction B with
  | nil => rfl
  | cons a t ih => simp only [tot_cons, ih]; omega
theorem tot_perm {V : Type u} {A B : List V} (p : A.Perm B) (f : V → Int) : tot A f = tot B f := by
  induction p with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp only [tot_cons]; omega
  | trans _ _ i j => rw [i, j]
theorem tot_zero {V : Type u} (W : List V) : tot W (fun _ => 0) = 0 := by
  induction W with
  | nil => rfl
  | cons a t ih => simpa using ih
/-- the sum over a finite region doesn't change when places with value 0 are added -/
theorem tot_extend {V : Type u} (f : V → Int) : ∀ (B W : List V), B.Nodup → W.Nodup → (∀ v ∈ B, v ∈ W) →
    (∀ v ∈ W, v ∉ B → f v = 0) → tot W f = tot B f := by
  classical
  intro B
  induction B with
  | nil =>
    intro W _ _ _ h
    rw [tot_congr W f (fun _ => 0) (fun v hv => h v hv (by simp))]
    exact tot_zero W
  | cons a t ih =>
    intro W hB hW sub z
    have ha := sub a (by simp)
    rw [tot_perm (List.perm_cons_erase ha) f, tot_cons, tot_cons]
    have nt := List.nodup_cons.mp hB
    rw [ih (W.erase a) nt.2 (hW.erase a) ?_ ?_]
    · intro v hv
      exact (List.mem_erase_of_ne (fun e => nt.1 (by rw [← e]; exact hv))).mpr (sub v (by simp [hv]))
    · intro v hv nv
      have hv' := (hW.mem_erase_iff).mp hv
      exact z v hv'.2 (by simp [hv'.1, nv])
theorem dedup {V : Type u} (L : List V) : ∃ M : List V, M.Nodup ∧ ∀ v, v ∈ M ↔ v ∈ L := by
  classical
  induction L with
  | nil => exact ⟨[], by simp, by simp⟩
  | cons a t ih =>
    obtain ⟨M, h1, h2⟩ := ih
    by_cases h : a ∈ M
    · refine ⟨M, h1, fun v => ⟨fun hv => by simp [(h2 v).mp hv], fun hv => ?_⟩⟩
      rcases List.mem_cons.mp hv with rfl | hv
      · exact h
      · exact (h2 v).mpr hv
    · exact ⟨a :: M, List.nodup_cons.mpr ⟨h, h1⟩, fun v => by simp [h2]⟩

section
variable {V : Type u} {σ : Type w}
/-- cells near the surface of B: cells in the reading range of a place whose range meets both B and the outside -/
def Near (N : V → V → Prop) (B : List V) (u : V) : Prop := ∃ v, N v u ∧ (∃ a, a ∈ B ∧ N v a) ∧ (∃ b, b ∉ B ∧ N v b)
/-- (a) for every region of the family Fam the total inside is a function of the cells near its surface -/
def Readable (e : V → (V → σ) → Int) (N : V → V → Prop) (Fam : List V → Prop) : Prop :=
  ∀ B, Fam B → ∀ s s' : V → σ, (∀ u, Near N B u → s u = s' u) → tot B (fun v => e v s) = tot B (fun v => e v s')
/-- (b) every finite disturbance s of the calm state c has total 0 (the sum over any finite list outside which e is 0) -/
def NoNet (e : V → (V → σ) → Int) (c : V → σ) : Prop :=
  ∀ (S : List V) (s : V → σ), (∀ u, u ∉ S → s u = c u) →
    ∀ W : List V, W.Nodup → (∀ v, v ∉ W → e v s = 0) → tot W (fun v => e v s) = 0

variable (e : V → (V → σ) → Int) (c : V → σ) (N : V → V → Prop) (Fam : List V → Prop)
  (loc : ∀ v s s', (∀ u, N v u → s u = s' u) → e v s = e v s')
  (zero : ∀ v, e v c = 0)
  (refl : ∀ v, N v v)
  (fin1 : ∀ v, ∃ L : List V, ∀ u, N v u → u ∈ L)
  (fin2 : ∀ u, ∃ L : List V, ∀ v, N v u → v ∈ L)
  (nod : ∀ B, Fam B → B.Nodup)
  (exh : ∀ L : List V, ∃ B, Fam B ∧ ∀ v ∈ L, v ∈ B)

theorem collect {V : Type u} (R : V → V → Prop) (h : ∀ v, ∃ L : List V, ∀ u, R v u → u ∈ L) (S : List V) :
    ∃ L : List V, ∀ v ∈ S, ∀ u, R v u → u ∈ L := by
  induction S with
  | nil => exact ⟨[], by simp⟩
  | cons a t ih =>
    obtain ⟨L, hL⟩ := ih; obtain ⟨M, hM⟩ := h a
    refine ⟨M ++ L, fun v hv u r => ?_⟩
    rcases List.mem_cons.mp hv with rfl | hv
    · exact List.mem_append.mpr (.inl (hM u r))
    · exact List.mem_append.mpr (.inr (hL v hv u r))

include loc zero refl fin1 fin2 nod exh in
theorem readable_iff_no_net : Readable e N Fam ↔ NoNet e c := by
  classical
  constructor
  · intro rd S s hs W hW hout
    obtain ⟨L, hL⟩ := collect (fun u v => N v u) fin2 S
    obtain ⟨M, hM⟩ := collect N fin1 L
    obtain ⟨B, hB, sub⟩ := exh (W ++ (L ++ M))
    have r := rd B hB s c (fun u hu => by
      apply hs; intro uS
      obtain ⟨v, vu, _, b, nb, vb⟩ := hu
      exact nb (sub b (by simp [hM v (hL u uS v vu) b vb])))
    rw [tot_congr B (fun v => e v c) (fun _ => 0) (fun v _ => zero v)] at r
    have z0 : tot B (fun _ => (0:Int)) = 0 :=
      tot_extend (fun _ => 0) [] B (by simp) (nod B hB) (by simp) (fun _ _ _ => rfl)
    rw [← tot_extend (fun v => e v s) W B hW (nod B hB) (fun v hv => sub v (by simp [hv])) (fun v _ nv => hout v nv), r, z0]
  · intro nn B hB s s' hs
    let cut : (V → σ) → V → σ := fun s u => if u ∈ B then s u else c u
    obtain ⟨L, hL⟩ := collect (fun u v => N v u) fin2 B
    obtain ⟨W, hW, mW⟩ := dedup (B ++ L)
    have far : ∀ s v, (∀ a, a ∈ B → ¬ N v a) → e v (cut s) = 0 := fun s v h => by
      rw [← zero v]; exact loc v _ _ (fun u vu => by have : u ∉ B := fun h' => h u h' vu; simp [cut, this])
    have t : ∀ s, tot W (fun v => e v (cut s)) = 0 := fun s =>
      nn B (cut s) (fun u hu => by simp [cut, hu]) W hW (fun v hv => far s v (fun a ha va =>
        hv ((mW v).mpr (by simp [hL a ha v va]))))
    -- the four energies agree place by place
    have key : ∀ v, e v (cut s) - e v (cut s') = if v ∈ B then e v s - e v s' else 0 := by
      intro v
      by_cases inn : ∀ b, N v b → b ∈ B
      · rw [loc v (cut s) s (fun u h => by simp [cut, inn u h]), loc v (cut s') s' (fun u h => by simp [cut, inn u h])]
        simp [inn v (refl v)]
      · obtain ⟨b, hb⟩ := Classical.not_forall.mp inn
        have ⟨vb, nb⟩ := Classical.not_imp.mp hb
        by_cases ex : ∃ a, a ∈ B ∧ N v a
        · have ag : ∀ u, N v u → s u = s' u := fun u vu => hs u ⟨v, vu, ex, b, nb, vb⟩
          rw [loc v (cut s) (cut s') (fun u h => by simp only [cut, ag u h]), loc v s s' ag]; simp
        · have h : ∀ a, a ∈ B → ¬ N v a := fun a ha va => ex ⟨a, ha, va⟩
          have : v ∉ B := fun hv => h v hv (refl v)
          rw [far s v h, far s' v h]; simp [this]
    have k1 := tot_sub W (fun v => e v (cut s)) (fun v => e v (cut s'))
    rw [t s, t s', tot_congr W _ _ (fun v _ => key v)] at k1
    have k2 := tot_extend (fun v => if v ∈ B then e v s - e v s' else 0) B W (nod B hB) hW
      (fun v hv => (mW v).mpr (by simp [hv])) (fun v _ nv => by simp [nv])
    have k3 := tot_congr B (fun v => if v ∈ B then e v s - e v s' else 0) (fun v => e v s - e v s') (fun v hv => by simp [hv])
    have k4 := tot_sub B (fun v => e v s) (fun v => e v s')
    omega
end

/-! Cubes in Z^3, range r in every direction. -/
abbrev P := Int × Int × Int
def dle (r : Int) (v u : P) : Prop :=
  -r ≤ u.1 - v.1 ∧ u.1 - v.1 ≤ r ∧ -r ≤ u.2.1 - v.2.1 ∧ u.2.1 - v.2.1 ≤ r ∧ -r ≤ u.2.2 - v.2.2 ∧ u.2.2 - v.2.2 ≤ r
def Cube (B : List P) : Prop := B.Nodup ∧ ∃ (a : P) (n : Nat), ∀ u, u ∈ B ↔ dle n a u
theorem ball_list (r : Nat) (a : P) : ∃ L : List P, ∀ u, u ∈ L ↔ dle r a u := by
  let seg : Int → List Int := fun x => (List.range (2*r+1)).map (fun i : Nat => x - (r:Int) + (i:Int))
  have hs : ∀ x y, y ∈ seg x ↔ (-(r:Int) ≤ y - x ∧ y - x ≤ r) := by
    intro x y; simp only [seg, List.mem_map, List.mem_range]
    exact ⟨fun ⟨i, h, e⟩ => by omega, fun h => ⟨(y - x + r).toNat, by omega, by omega⟩⟩
  refine ⟨(seg a.1).flatMap (fun x => (seg a.2.1).flatMap (fun y => (seg a.2.2).map (fun z => (x, y, z)))), fun u => ?_⟩
  obtain ⟨p, q, t⟩ := u
  simp only [List.mem_flatMap, List.mem_map, hs, dle, Prod.mk.injEq]
  constructor
  · rintro ⟨x, hx, y, hy, z, hz, rfl, rfl, rfl⟩; exact ⟨hx.1, hx.2, hy.1, hy.2, hz.1, hz.2⟩
  · rintro ⟨h1, h2, h3, h4, h5, h6⟩; exact ⟨p, ⟨h1, h2⟩, q, ⟨h3, h4⟩, t, ⟨h5, h6⟩, rfl, rfl, rfl⟩
theorem cubes_exhaust (L : List P) : ∃ B, Cube B ∧ ∀ v ∈ L, v ∈ B := by
  have h : ∃ n : Nat, ∀ v ∈ L, dle n (0,0,0) v := by
    induction L with
    | nil => exact ⟨0, by simp⟩
    | cons a t ih =>
      obtain ⟨n, hn⟩ := ih
      refine ⟨n + a.1.natAbs + a.2.1.natAbs + a.2.2.natAbs, fun v hv => ?_⟩
      rcases List.mem_cons.mp hv with rfl | hv
      · simp only [dle]; omega
      · have := hn v hv; simp only [dle] at *; omega
  obtain ⟨n, hn⟩ := h
  obtain ⟨L', hL'⟩ := ball_list n (0,0,0)
  obtain ⟨B, h1, h2⟩ := dedup L'
  exact ⟨B, ⟨h1, _, n, fun u => (h2 u).trans (hL' u)⟩, fun v hv => (h2 v).mpr ((hL' v).mpr (hn v hv))⟩

/-- A's finding 1 on Z^3: any cell alphabet, any located density of range r, calm state c of density 0. -/
theorem cubes_readable_iff {σ : Type w} (r : Nat) (e : P → (P → σ) → Int) (c : P → σ)
    (loc : ∀ v s s', (∀ u, dle r v u → s u = s' u) → e v s = e v s') (zero : ∀ v, e v c = 0) :
    Readable e (dle r) Cube ↔ NoNet e c := by
  apply readable_iff_no_net e c (dle r) Cube loc zero
  · intro v; simp only [dle]; omega
  · intro v; obtain ⟨L, h⟩ := ball_list r v; exact ⟨L, fun u hu => (h u).mpr hu⟩
  · intro u; obtain ⟨L, h⟩ := ball_list r u
    exact ⟨L, fun v hv => (h v).mpr (by simp only [dle] at *; omega)⟩
  · exact fun B h => h.1
  · exact cubes_exhaust

/-- never negative and readable for every cube: zero in every place, in every state -/
theorem positive_cubes_zero {σ : Type w} (r : Nat) (e : P → (P → σ) → Int) (c : P → σ)
    (loc : ∀ v s s', (∀ u, dle r v u → s u = s' u) → e v s = e v s') (zero : ∀ v, e v c = 0)
    (pos : ∀ v s, 0 ≤ e v s) (rd : Readable e (dle r) Cube) : ∀ v s, e v s = 0 := by
  classical
  intro v s
  have nn := (cubes_readable_iff r e c loc zero).mp rd
  let t : P → σ := fun u => if dle r v u then s u else c u
  have ev : e v t = e v s := loc v t s (fun u hu => by simp [t, hu])
  obtain ⟨S, hS⟩ := ball_list r v
  obtain ⟨L, hL⟩ := ball_list (2*r) v
  obtain ⟨W, nW, mW⟩ := dedup L
  have T := nn S t (fun u hu => by have : ¬ dle r v u := fun h => hu ((hS u).mpr h); simp [t, this]) W nW
    (fun x hx => by
      rw [← zero x]; apply loc; intro u hu
      have : ¬ dle r v u := fun h => hx ((mW x).mpr ((hL x).mpr (by simp only [dle] at *; omega)))
      simp [t, this])
  have vW : v ∈ W := (mW v).mpr ((hL v).mpr (by simp only [dle]; omega))
  have le : ∀ (W : List P), 0 ≤ tot W (fun x => e x t) ∧ (v ∈ W → e v t ≤ tot W (fun x => e x t)) := by
    intro W; induction W with
    | nil => simp
    | cons a l ih =>
      have := pos a t
      refine ⟨by rw [tot_cons]; omega, fun h => ?_⟩
      rw [tot_cons]
      rcases List.mem_cons.mp h with rfl | h
      · omega
      · have := ih.2 h; omega
  have := (le W).2 vW; have := pos v s; omega

/-- critic E's extension: after any map f of finite range R that keeps the calm state (e.g. T ticks of any local law, merging or not).
Only states f s, those that can occur after f, are asked for. Energy zero in each of them. -/
theorem positive_zero_after {σ : Type w} (r R : Nat) (e : P → (P → σ) → Int) (c : P → σ) (f : (P → σ) → P → σ)
    (locf : ∀ v s s', (∀ u, dle R v u → s u = s' u) → f s v = f s' v) (calm : f c = c)
    (loc : ∀ v s s', (∀ u, dle r v u → s u = s' u) → e v s = e v s') (zero : ∀ v, e v c = 0)
    (pos : ∀ v s, 0 ≤ e v s)
    (rd : ∀ B, Cube B → ∀ s s' : P → σ, (∀ u, Near (dle r) B u → f s u = f s' u) →
      tot B (fun v => e v (f s)) = tot B (fun v => e v (f s'))) : ∀ v s, e v (f s) = 0 := by
  have h := positive_cubes_zero (r+R) (fun v s => e v (f s)) c
    (fun v s s' h => loc v _ _ (fun u hu => locf u _ _ (fun x hx => h x (by simp only [dle] at *; omega))))
    (fun v => by show e v (f c) = 0; rw [calm]; exact zero v) (fun v s => pos v _)
    (fun B hB s s' hs => rd B hB s s' (fun u hu => locf u _ _ (fun x hx => hs x (by
      obtain ⟨v, vu, ⟨a, ha, va⟩, b, hb, vb⟩ := hu
      exact ⟨v, by simp only [dle] at *; omega, ⟨a, ha, by simp only [dle] at *; omega⟩, b, hb, by simp only [dle] at *; omega⟩))))
  exact h
def it {X : Type u} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (it f n x)
/-- T ticks of a law with range k: same conclusion for every finite T -/
theorem positive_zero_after_T {σ : Type w} (r k T : Nat) (e : P → (P → σ) → Int) (c : P → σ) (f : (P → σ) → P → σ)
    (locf : ∀ v s s', (∀ u, dle k v u → s u = s' u) → f s v = f s' v) (calm : f c = c)
    (loc : ∀ v s s', (∀ u, dle r v u → s u = s' u) → e v s = e v s') (zero : ∀ v, e v c = 0)
    (pos : ∀ v s, 0 ≤ e v s)
    (rd : ∀ B, Cube B → ∀ s s' : P → σ, (∀ u, Near (dle r) B u → it f T s u = it f T s' u) →
      tot B (fun v => e v (it f T s)) = tot B (fun v => e v (it f T s'))) : ∀ v s, e v (it f T s) = 0 := by
  refine positive_zero_after r (T*k) e c (it f T) ?_ ?_ loc zero pos rd
  · clear rd
    induction T with
    | zero => intro v s s' h; exact h v (by simp only [dle]; omega)
    | succ T ih =>
      intro v s s' h
      refine locf v _ _ (fun u hu => ih u s s' (fun x hx => h x ?_))
      rw [Nat.succ_mul]; simp only [dle] at *; omega
  · clear rd; induction T with
    | zero => rfl
    | succ T ih => show f (it f T c) = c; rw [ih, calm]
#print axioms positive_zero_after_T
#print axioms readable_iff_no_net
#print axioms cubes_readable_iff
#print axioms positive_cubes_zero
