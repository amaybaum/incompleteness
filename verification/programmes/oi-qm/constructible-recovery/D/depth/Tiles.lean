import Cover
set_option maxRecDepth 5000
namespace Tiles
open Cover

-- Low and high nibbles hold the two separate rails.
def masks : List Nat := [0,3,5,6,9,10,12,15,16,48,80,96,128,160,192,240]
def plane (x : Nat) := x ∈ [0,3,5,6,9,10,12,15]
instance (x : Nat) : Decidable (plane x) := by unfold plane; infer_instance
def bucket (x : Nat) :=
  (if plane (x%16) then 0 else 1) + (if plane (x/16) then 0 else 2) + (x/128)*4

def rep (x : Nat) := x%2 + (((x/2%2)*16) ^^^ ((x/4)*144))
def subgroup : List Nat := [0,3,5,6,9,10,12,15,48,51,53,54,57,58,60,63,
  80,83,85,86,89,90,92,95,96,99,101,102,105,106,108,111]

theorem fixed : ∀ x : Fin 256, bucket x < 8 ∧ (x.val ^^^ rep (bucket x)) ∈ subgroup := by
  decide +kernel

theorem common : ∀ u ∈ subgroup, ∀ v ∈ subgroup, (u ^^^ v) ∈ subgroup := by
  decide +kernel

theorem basis : ∀ z ∈ subgroup, ∃ x ∈ masks, ∃ y ∈ masks, x ≠ y ∧
    (x ^^^ z) ∈ masks ∧ (y ^^^ z) ∈ masks := by
  decide +kernel

theorem small : ∀ x ∈ masks, x < 256 := by decide +kernel

theorem cancel (a b : Nat) : a ^^^ b ^^^ b = a := by
  rw [Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]

theorem translate (a b c : Nat) : (a ^^^ c) ^^^ (b ^^^ c) = a ^^^ b := by
  rw [Nat.xor_comm b c,←Nat.xor_assoc,cancel]

theorem card (q : Nat) : amount 256 (fun x => (x ^^^ q) ∈ masks) ≤ 14 + 2 := by
  have e : (fun x => (x ^^^ q) ∈ masks) = (fun x => x ∈ masks.map (fun m => m ^^^ q)) := by
    funext x
    apply propext
    simp only [List.mem_map]
    constructor
    · intro h; exact ⟨x ^^^ q,h,cancel x q⟩
    · rintro ⟨s,t,rfl⟩; rw [cancel]; exact t
  rw [e]
  exact list_upper 256 _

theorem cross (a b : Fin 256) (equal : bucket a = bucket b) :
    2 ≤ amount 256 (fun x => (x ^^^ a.val) ∈ masks ∧ (x ^^^ b.val) ∈ masks) := by
  have u := (fixed a).2
  rw [equal] at u
  have v := common _ u _ (fixed b).2
  rw [translate] at v
  obtain ⟨x,xi,y,yi,d,h,k⟩ := basis _ v
  have near : ∀ z, z ∈ masks → z ^^^ a.val < 256 := by
    intro z p
    exact Nat.xor_lt_two_pow (n:=8) (small z p) a.isLt
  have ne : x ^^^ a.val ≠ y ^^^ a.val := by
    intro eq
    have r := congrArg (fun z => z ^^^ a.val) eq
    simp only [cancel] at r
    contradiction
  exact distinct _ _ _ (near _ xi) (near _ yi) ne _ ⟨by rw [cancel];exact xi,by rw [Nat.xor_assoc];exact h⟩
    ⟨by rw [cancel];exact yi,by rw [Nat.xor_assoc];exact k⟩

theorem no_book (code : Nat → Fin 256) :
    amount 256 (seen (fun t x => (x ^^^ (code t).val) ∈ masks) 16) ≤ 240 :=
  bound 256 16 8 14 2 _ (fun t => bucket (code t))
    (fun i _ => (fixed (code i)).1) (fun i _ => card (code i).val) (fun i j _ _ h => cross (code i) (code j) h)

end Tiles
