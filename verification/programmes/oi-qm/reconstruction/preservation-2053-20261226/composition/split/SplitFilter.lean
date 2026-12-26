import Family
/- All coefficients live in the real base field. The off-row character is
   (a-c) + (b-c)ω where ω²+ω+1=0. No complex library is required. -/
open Lean.Grind Std Distill
namespace SplitFilter
open OrderedRing
variable {R : Type} [Field R]

def tsum (r s : Row R) : Row R := ⟨r.a+s.a,r.b+s.b,r.c+s.c⟩
def scale (x : R) (r : Row R) : Row R := ⟨x*r.a,x*r.b,x*r.c⟩
def shifts (r : Row R) : Row R := ⟨r.b+r.c,r.a+r.c,r.a+r.b⟩
def blend (d e f : R) (r : Row R) :=
  tsum (tsum (scale d r) (scale e (join r r)))
    (tsum (scale f (shifts (join r r))) (join (join r r) r))
def nm (s : Row R) := (s.a-s.c)*(s.a-s.c)-(s.a-s.c)*(s.b-s.c)+(s.b-s.c)*(s.b-s.c)
def tr (s : Row R) := 2*s.a-s.b-s.c
def flat (s : Row R) := s.a=s.b ∧ s.b=s.c
def central (w : Grid R) := w.a.b=w.a.c ∧ w.b.a=w.c.a ∧ w.b.b=w.c.c ∧ w.b.c=w.c.b
def linear (w : Grid R) := w.b.b=w.b.c ∧ w.b.a-w.b.b=w.a.a-w.a.b
def cross (w v : Grid R) : Grid R := ⟨join w.a v.a,join w.b v.b,join w.c v.c⟩
def power (w : Grid R) (n : Nat) : Grid R :=
  ⟨repeatRow w.a n,repeatRow w.b n,repeatRow w.c n⟩
def filter (w : Grid R) (e f : R) : Grid R :=
  let op := blend (nm w.b) e f
  ⟨op w.a,op w.b,op w.c⟩

theorem cancel_row (s : Row R) (e f : R) (h : e-f = -tr s) :
    flat (blend (nm s) e f s) := by
  have eh : e=f-tr s := by grind
  rw [eh]
  simp only [flat,blend,nm,tr,scale,shifts,tsum,join]
  grind

theorem central_row (p q d e f : R) :
    let z := blend d e f (⟨p,q,q⟩ : Row R)
    z.b=z.c ∧ z.a-z.b=(p-q)*((p-q)*(p-q)+(e-f)*(p-q)+d) := by
  simp only [blend,tsum,shifts,scale,join]
  grind

theorem cross_flat (r s : Row R) (h : flat r) : flat (join r s) := by
  simp only [flat,join] at *
  rw [h.1,h.2]; grind

theorem centre_cross (r s : Row R) (h : r.b=r.c) (k : s.b=s.c) :
    (join r s).b=(join r s).c ∧
    (join r s).a-(join r s).b=(r.a-r.b)*(s.a-s.b) := by
  simp only [join]; rw [h,k]; grind

theorem cross_mass (r s : Row R) : mass (join r s)=mass r*mass s := by
  simp only [mass,join]; grind

theorem centre_power (r : Row R) (n : Nat) (h : r.b=r.c) :
    (repeatRow r n).b=(repeatRow r n).c ∧
    (repeatRow r n).a-(repeatRow r n).b=(r.a-r.b)^n := by
  cases r; simp only at h; rw [← h]; exact symmetry _ _ n

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem sq (x : R) : 0 ≤ x*x := by
  rcases (le_total : 0≤x ∨ x≤0) with h|h
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos h h

theorem norm_nn (s : Row R) : 0 ≤ nm s := by
  have h1 := sq (tr s)
  have h2 := sq (s.b-s.c)
  unfold tr at h1
  unfold nm
  grind

theorem norm_pos (s : Row R) (B : R)
    (ne : ¬ (s.b=s.c ∧ s.a-s.b=B)) : 0 < B*B-tr s*B+nm s := by
  let x := 2*B-tr s
  let y := s.b-s.c
  have eq : 4*(B*B-tr s*B+nm s)=x*x+3*y*y := by
    unfold x y nm tr
    grind
  have h1 := sq x
  have h2 := sq y
  apply Classical.byContradiction
  intro hn
  have z1 : x*x=0 := by grind
  have z2 : y*y=0 := by grind
  have nil (t : R) (ht : t*t=0) : t=0 := by
    rcases (le_total : 0≤t ∨ t≤0) with h|h
    · apply Classical.byContradiction
      intro ht'
      have := mul_pos (show 0<t by grind) (show 0<t by grind)
      grind
    · apply Classical.byContradiction
      intro ht'
      have := mul_pos_of_neg_of_neg (show t<0 by grind) (show t<0 by grind)
      grind
  have X := nil x z1
  have Y := nil y z2
  unfold x tr at X
  unfold y at Y
  grind

theorem filter_props (w : Grid R) (h : central w) (g : ¬ linear w)
    (hB : 0 < w.a.a-w.a.b) :
    ∃ e f : R, 0 ≤ e ∧ 0 ≤ f ∧
    let t := filter w e f
    flat t.b ∧ flat t.c ∧ t.a.b=t.a.c ∧ 0 < t.a.a-t.a.b ∧ mass t.b=mass t.c := by
  obtain ⟨e,f,he,hf,ef⟩ : ∃ e f:R, 0 ≤ e ∧ 0 ≤ f ∧ e-f= -tr w.b := by
    rcases (le_total : 0 ≤ tr w.b ∨ tr w.b ≤ 0) with ht|ht
    · exact ⟨0,tr w.b,by grind,ht,by grind⟩
    · exact ⟨-tr w.b,0,by grind,by grind,by grind⟩
  have hc := h.1
  obtain ⟨u,v,z⟩ := h.2
  have eq : w.a = (⟨w.a.a,w.a.b,w.a.b⟩ : Row R) := by exact (show w.a = (⟨w.a.a,w.a.b,w.a.c⟩ : Row R) from rfl).trans (by rw [hc])
  have nt : nm w.c=nm w.b ∧ tr w.c=tr w.b := by
    unfold nm tr
    rw [← u,← v,← z]; grind
  have eq' : mass (blend (nm w.b) e f w.b)=mass (blend (nm w.b) e f w.c) := by
    simp only [blend,scale,shifts,tsum,mass,join]
    rw [← u,← v,← z]; grind
  refine ⟨e,f,he,hf,cancel_row w.b e f ef,?_,?_,?_,eq'⟩
  · simp only [filter]
    rw [← nt.1]
    exact cancel_row _ _ _ (by rw [nt.2]; exact ef)
  · simp only [filter]; rw [eq]; exact (central_row _ _ _ _ _).1
  · have hp := norm_pos w.b (w.a.a-w.a.b) g
    have pos := mul_pos hB hp
    simp only [filter]
    rw [eq,(central_row _ _ _ _ _).2,ef]; grind

theorem overtake (arch : Arch R) {a b X Y : R} (ha : 0 ≤ a)
    (hab : a < b) (hy : 0 < Y) :
    ∃ n : Nat, 0<n ∧ X*a^n < Y*b^n := by
  have hb := lt_of_le_of_lt ha hab
  rcases (le_total : X ≤ 0 ∨ 0 ≤ X) with h|h
  · exact ⟨1,by decide,lt_of_le_of_lt
      (mul_nonpos_of_nonpos_of_nonneg h (nonneg ha 1)) (mul_pos hy (positive hb 1))⟩
  let L := (X+Y)/Y
  have leq : L*Y=X+Y := Field.div_mul_cancel (by grind)
  have lp : 0<L := by
    apply Classical.byContradiction
    intro hn
    have := mul_nonpos_of_nonpos_of_nonneg (Std.not_lt.mp hn) (le_of_lt hy)
    grind
  obtain ⟨n,hn,nb⟩ := chooseN arch ha hab L lp
  have u := mul_le_mul_of_nonneg_right nb (le_of_lt hy)
  have v := mul_pos hy (positive hb n)
  refine ⟨n,hn,?_⟩
  have z := mul_nonneg h (nonneg ha n)
  have k : (L*a^n)*Y=(X+Y)*a^n := by rw [← leq]; grind
  by_cases a0 : a^n = 0
  · rw [a0]; grind
  · have := mul_pos hy (show 0<a^n from lt_of_le_of_ne (nonneg ha n) (Ne.symm a0))
    grind

def smooth (u : Grid R) : Prop :=
   u.a.b=u.a.c ∧ flat u.b ∧ flat u.c ∧ mass u.b=mass u.c ∧ mass u.b < u.a.a-u.a.b

/-- Only these finite conic combinations and agreements are required for filtering. -/
structure Step (F : Grid R → Prop) : Prop where
  rows (w : Grid R) : F w → 0 ≤ mass w.a ∧ 0 ≤ mass w.b
  filters (w : Grid R) (e f : R) : F w → 0 ≤ e → 0 ≤ f → F (filter w e f)
  joined (w v : Grid R) (n : Nat) : F w → F v → 0<n → F (SplitFilter.cross w (power v n))
  y1 (w : Grid R) (n : Nat) : F w → 0<n → 0 ≤ mass (agree w n).b

theorem make_smooth (arch : Arch R) {F : Grid R → Prop} (s : Step F)
    (w : Grid R) (hw : F w) (hc : central w) (g : ¬ linear w)
    (ex : mass w.b < w.a.a-w.a.b) : ∃ u : Grid R, F u ∧ smooth u := by
  have ha := (s.rows w hw).2
  obtain ⟨e,f,he,hf,fb,fc,cb,cp,cm⟩ := filter_props w hc g (lt_of_le_of_lt ha ex)
  let t := filter w e f
  have ht : F t := s.filters w e f hw he hf
  obtain ⟨n,hn,lt⟩ := overtake (X:=mass t.b) arch ha ex cp
  have sy := centre_power w.a n hc.1
  have ax := centre_cross t.a (repeatRow w.a n) cb sy.1
  have same : mass w.b=mass w.c := by
    obtain ⟨a,b,c⟩ := hc.2
    unfold mass; grind
  refine ⟨_,s.joined t w n ht hw hn,ax.1,cross_flat _ _ fb,cross_flat _ _ fc,?_,?_⟩
  · simp only [SplitFilter.cross,power,cross_mass,mass_pow]
    change mass t.b = mass t.c at cm
    rw [same,cm]
  · simp only [SplitFilter.cross,power,cross_mass,mass_pow]
    rw [ax.2,sy.2]; exact lt

theorem uniform_power (s : Row R) (h : flat s) (n : Nat) (hn : 0<n) :
    3*(repeatRow s n).b=(mass s)^n := by
  have z := centre_power s n h.2
  have r := mass_pow s n
  have ez : s.a-s.b = 0 := by have := h.1; grind
  have zz := z.2
  rw [ez] at zz
  have np : (0:R)^n=0 := by
    cases n with
    | zero => omega
    | succ k => rw [Semiring.pow_succ]; grind
  have := z.1
  unfold mass at *
  grind

theorem force_ordinary (arch : Arch R) {F : Grid R → Prop} (s : Step F)
    (u : Grid R) (hu : F u) (sm : smooth u) : valid u := by
  obtain ⟨ha,hb⟩ := s.rows u hu
  obtain ⟨sym,ub,uc,eq,exc⟩ := sm
  let B := u.a.a-u.a.b
  have hk (n : Nat) (hn : 0<n) : B^n ≤ (mass u.a)^n+2*(mass u.b)^n := by
    have yz := s.y1 u n hu hn
    have p := uniform_power u.b ub n hn
    have q := uniform_power u.c uc n hn
    have j := mass_pow u.a n
    obtain ⟨l,t⟩ := centre_power u.a n sym
    rw [← eq] at q
    unfold B
    simp only [agree,mass] at yz p q j ⊢
    grind
  have lb : B ≤ mass u.a := by
    apply Classical.byContradiction
    intro hn
    have h := Std.not_le.mp hn
    classical
    let d := if mass u.a ≤ mass u.b then mass u.b else mass u.a
    have hh : 0≤d ∧ mass u.a ≤ d ∧ mass u.b ≤ d ∧ d<B := by
      unfold d B; split <;> unfold B at h <;> grind
    obtain ⟨n,hn,hd⟩ := overtake (X:=3) (Y:=1) arch hh.1 hh.2.2.2 (by grind)
    have la := mono ha hh.2.1 n
    have lz := mono hb hh.2.2.1 n
    have := hk n hn
    grind
  simp only [valid,ok,flat,mass,B] at *
  grind

/-- A smooth branch with centre excess is an ordinary seed. -/
theorem filtered_growth (arch : Arch R) {F : Grid R → Prop} (s : Step F)
    (w : Grid R) (hw : F w) (hc : central w) (g : ¬ linear w)
    (ex : mass w.b < w.a.a-w.a.b) :
    ∃ u : Grid R, F u ∧ valid u ∧ ∀ K : R, 3 ≤ K → Join.grows u K := by
  obtain ⟨u,hu,h⟩ := make_smooth arch s w hw hc g ex
  have v := force_ordinary arch s u hu h
  exact ⟨u,hu,v, fun _ hK => Join.ready arch v h.1 h.2.2.2.1 h.2.2.2.2 hK⟩
end SplitFilter
