/- L2, all PROVED in OIBridge.CellsLimits (axioms: propext, Classical.choice, Quot.sound). `late` = hyperfilter ℕ as a filter.
(A) Repeat.halving (hc : IsCompact Ω) (hs : span ℝ Ω = ⊤) (T : E ≃ₗ[ℝ] E) (hT : ∀ x, T x ∈ Ω ↔ x ∈ Ω) :
    (∃ (k : ℕ → ℕ) (J : E ≃ₗ[ℝ] E), (∀ j, 1 ≤ k j) ∧ (∀ x, J x ∈ Ω ↔ x ∈ Ω) ∧
        (∀ x, Tendsto (fun j => (T ^ k j) x) late (𝓝 (J x))) ∧ (∀ x, J (J x) = x) ∧ ∃ x, J x ≠ x) ∨
      ∃ q : ℕ → ℕ, (∀ j, Odd (q j)) ∧ ∀ x, Tendsto (fun j => (T ^ q j) x) late (𝓝 x)
    use: Repeat.halving (W.Ω_compact _) (W.Ω_span _) B hB
(B) Contact.nil, .mul (first C', then C), .inv (old), .pow, .lim, .often G n = lim of G^(n j);
    Contact.often_g / often_ext / often_g_symm / often_ext_symm : the limits (also Contact.lim_g ... for any sequence)
    Contact.often_fix (G.g x = x → (G.often n).g x = x), often_fix_ext (the same for ext R)
    Coherent.nil / mul / inv / pow / lim / often
    Keeps X a G := statistics of e_a are kept;  Keeps.often ;  often_slice (a law B on the recorder tends to J);
    slice_mem (B y ∈ K ↔ y ∈ K follows from g(b*y) = b*(B y))
(C) with ha, hc : Coherent Z G, hk : Keeps X a G  (NEEDED: it doesn't follow from the two product formulas alone),
    h1 : g(a*y) = a*y, h2 : g(a'*y) = a'*(B y), J as in (A)(i):
    rec_of_half    : ∃ G' : Rec Z X a, G'.toContact = G.often n ∧ g'(a*y) = a*y ∧ g'(a'*y) = a'*(J y) ∧ J G'.r = opp G'.r
    blank_of_half  : (v ≠ 0) (u v = 0) (J v = v) → ∃ G' : Record X a, G'.toContact = G.often n ∧ Coherent Z .. ∧ the same ∧ J G'.w = G'.w
    blank_of_half' : the same from a sharp b with J b = b
    half_cases     : Record as above, or G' : Rec Z X a with g'(a*y) = a*y, g'(a'*y) = a'*((2 * u y) • c - y)
(D) not_odd X (hB : ∀ x, B x ∈ W.K ↔ x ∈ W.K) (hr : Sharp r) (h : B r = X.opp r) (hq : ∀ j, Odd (q j)) (hl : lim B^(q j) = 1) : False
    blank_or_universal (ha) (hc) (hk) (h1) (h2) (hr) (h : B r = X.opp r) : (A)+(C)+(D) together
    Rec.blank_or_universal (hU) (ha) (G : Rec Z X a) (h1) : the same, from the record alone (Plain.Vb, Plain.g_no, Plain.Vb_r : V r = opp r)
-/
import OIBridge.CellsLimits
/- PROVED in OIBridge.CellsLinksModel (same three axioms):
Qu.links_hold : ∃ (W : World) (Z : W.Labels) (C : Common W Z), StrongLink Z C.X ∧ ThreeEven C.X ∧ NoCovert Z C.X ∧ CountAlike W Z
parts: labels (all fields, also groups, rel_val, rel_mid), ctc_coh, recC, common, strong, three_even (exactly 1/2), no_covert, count_alike.
strong uses two questions at right angles in place of three: agreement <= 3/2 for mixtures of products, 2 for the link.
part_of_notes (any world): `Notes` gives the `part` half of Coherent for every contact. -/

/- CellsRegroup.lean: `Labels.regroup (Z : W.Labels) : W.Regroup`, `Labels.onlyCells`.
CellsTransfer.lean: `World.exists_even`, `Record.turn_state`, `World.blank_transfer` (statement as in CellsStub.lean).
L2/draft_pack.lean is a superseded draft that does not compile. -/
