import Parts
/- LX: the premises on one body in KR's `exchange_of_parts` can be met: the square (two bits, one asked at a time). -/
namespace LXK
def square : Submodule ℝ (Bool × Bool → ℝ) where
  carrier := {f | f (true, true) + f (false, false) = f (true, false) + f (false, true)}
  add_mem' {f g} hf hg := by simp only [Set.mem_ofPred_eq, Pi.add_apply] at *; linarith
  zero_mem' := by simp
  smul_mem' c f hf := by simp only [Set.mem_ofPred_eq, Pi.smul_apply, smul_eq_mul] at *; rw [← mul_add, hf, mul_add]
theorem square_is_a_body : Parts.Body square where
  one := by change _ = _; norm_num
  sep x x' h := by
    have a := h (fun z => if z.1 then 1 else 0) (by change _ = _; simp)
    have b := h (fun z => if z.2 then 1 else 0) (by change _ = _; simp)
    obtain ⟨x1, x2⟩ := x; obtain ⟨y1, y2⟩ := x'
    cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;> simp at a b <;> rfl
  prot m om := by
    have o := om (fun _ => 1) (by change _ = _; norm_num)
    have a := om (fun z => if z.1 then 1 else 0) (by change _ = _; simp)
    have b := om (fun z => if z.2 then 1 else 0) (by change _ = _; simp)
    change _ = _ at o a b; simp at o a b
    rintro ⟨x1, x2⟩ ⟨y1, y2⟩
    cases x1 <;> cases x2 <;> cases y1 <;> cases y2 <;> linarith
end LXK
