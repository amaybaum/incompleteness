p='CellsLimits.lean'; s=open(p).read()
def rep(a,b):
    global s
    assert s.count(a)==1,(a,s.count(a)); s=s.replace(a,b)
rep("theorem exists_late [ProperSpace A] {u : ℕ → A} {C : ℝ} (h : ∀ k, ‖u k‖ ≤ C) : ∃ L, Tendsto u late (𝓝 L) := by",
"theorem exists_late (U : Ultrafilter ℕ) [ProperSpace A] {u : ℕ → A} {C : ℝ} (h : ∀ k, ‖u k‖ ≤ C) :\n    ∃ L, Tendsto u U (𝓝 L) := by")
rep("    ((Filter.hyperfilter ℕ : Ultrafilter ℕ).map u)\n    (Filter","    (U.map u) (Filter")
rep("obtain ⟨J, hJ⟩ := exists_late (u","obtain ⟨J, hJ⟩ := exists_late (hyperfilter ℕ) (u")
rep("theorem apply_late {T : ℕ → E →L[ℝ] E} {L : E →L[ℝ] E} (h : Tendsto T late (𝓝 L)) (x : E) :\n    Tendsto (fun k => T k x) late (𝓝 (L x)) :=",
"theorem apply_late {l : Filter ℕ} {T : ℕ → E →L[ℝ] E} {L : E →L[ℝ] E} (h : Tendsto T l (𝓝 L)) (x : E) :\n    Tendsto (fun k => T k x) l (𝓝 (L x)) :=")
rep("theorem exists_equiv (hc","theorem exists_equiv (U : Ultrafilter ℕ) (hc")
i=s.index("theorem exists_equiv"); j=s.index("omit [FiniteDim",i)
s=s[:i]+s[i:j].replace(" late (𝓝"," U (𝓝").replace("exists_late h","exists_late U h")+s[j:]
rep(":= exists_equiv hc hs (fun j",":= exists_equiv (hyperfilter ℕ) hc hs (fun j")
rep("  Repeat.exists_equiv (W.Ω","  Repeat.exists_equiv (hyperfilter ℕ) (W.Ω")
open(p,'w').write(s)
# proposal for CellsWords, in my own folder
s=open('CellsWords.lean').read()
rep("import OIBridge.CellsDim\n","import OIBridge.CellsDim\nimport OIBridge.CellsLimits\n")
i=s.index("/-- Laws that keep the states have a limit along every ultrafilter. -/"); j=s.index("theorem lim_equiv")
s=s[:i]+"/-- One-to-one laws that keep the states have a limit of the same kind along every ultrafilter. -/\n"+s[j:]
i=s.index("(𝓝 (g.symm x)) := by\n"); j=s.index("theorem lim_through")
s=s[:i]+"(𝓝 (g.symm x)) :=\n  Repeat.exists_equiv U (W.Ω_compact s) (W.Ω_span s) f h\n\n"+s[j:]
i=s.index("include Z in\n/-- One-cell readings of a group are built up"); j=s.index("theorem cond_rel ")
s=s[:i]+'''include Z in
/-- every one-cell reading acts like a choice of one reading on each cell -/
theorem fam (t : Tree) (r : W.Read (t.sys W)) (hr : W.Local r) :
    ∃ f : t.L → W.Read W.cell, ∀ (s : Tree) (z : W.E ((Tree.node s t).sys W)),
      W.condR r z = W.condR (t.fam W f) z := by
  have key : ∀ {S} (r : W.Read S), W.Local r → ∀ t (h : S = t.sys W), ∃ f : t.L → W.Read W.cell,
      ∀ (s : Tree) (z : W.E ((Tree.node s t).sys W)), W.condR (h ▸ r) z = W.condR (t.fam W f) z := by
    intro S r hr
    induction hr with
    | one s =>
      intro t h; subst h
      induction t with
      | leaf => exact ⟨fun _ => W.one _, fun _ _ => rfl⟩
      | node a b h1 h2 =>
        obtain ⟨f, hf⟩ := h1; obtain ⟨g, hg⟩ := h2
        exact ⟨Sum.elim f g, fun s z => (Z.one_eq z).trans ((congrArg _ (hg (.node s a) _)).trans
          ((hf s _).trans (Z.joint_eq _ _ z).symm))⟩
    | cell r => intro t h; obtain rfl := Z.groups.1 (a₁ := .leaf) (a₂ := t) h; exact ⟨fun _ => r, fun _ _ => rfl⟩
    | @joint s t e r _ _ ih1 ih2 =>
      intro p h
      obtain ⟨a, rfl⟩ := Z.groups.2 s
      obtain ⟨b, rfl⟩ := Z.groups.2 t
      obtain rfl := Z.groups.1 (a₁ := .node a b) (a₂ := p) h
      obtain ⟨f, hf⟩ := ih1 a rfl; obtain ⟨g, hg⟩ := ih2 b rfl
      exact ⟨Sum.elim f g, fun s z => (Z.joint_eq _ _ z).trans ((congrArg _ (hg (.node s a) _)).trans
        ((hf s _).trans (Z.joint_eq _ _ z).symm))⟩
  exact key r hr t rfl

'''+s[j:]
open('../../L3/CellsWords.lean','w').write(s)
