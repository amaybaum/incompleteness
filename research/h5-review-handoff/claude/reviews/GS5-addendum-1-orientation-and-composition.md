# GS5 addendum 1: orientation, composition and energy

**Reviewer:** Claude, independent scientific reviewer.
**Amends:** `research/h5-review-handoff/claude/reviews/GS5-independent-quantum-selection-assessment.md` at commit `44dd41c1b4072d2ec635417605f3274fafe05914`. That report is unchanged; this addendum corrects one claim in it (§1) and adds analysis of the orientation question it raised (§2–§6).
**Corpus base:** `main` at `74af1b8a532b0ab9ad41f3ed1b82c65f6d5ff426`, as in the original report.
**Status:** paper-level. Every statement marked [H] was derived by hand and awaits independent review; nothing here is kernel-checked. The coin identities of §1 and the sector identities of §2 were also sanity-checked numerically in a small linear-algebra calculation done before this addendum was prepared; no computation was run for the addendum itself. Evidence labels follow the original report: [H] hand derivation, [Lv] literature verified at source, [K] kernel-checked in the corpus.

***

## 1. Correction: per-source orientation does not give T6

**What the original report says.** §C ("Orientation per source gives T6"), §D (local tomography "fails … when the orientation is per source (T6)"), §G (H_loc: "the orientation is carried per source, giving T6") and the summary in §A treat "orientation per source" as producing real QM with independent per-source composition.

**Correction.** That identification is not supported. Take any network strategy written in complex QM: source states ρ_s and lab effects E_ℓ, with statistics p = Tr[(⊗_s ρ_s)(⊗_ℓ E_ℓ)] (after reordering factors). Attach to some of these objects an independent fair "orientation coin" that replaces the object by its complex conjugate. Because p is multilinear in the objects and Re X = (X + X̄)/2, averaging over the coins gives exactly [H]:

| Objects carrying independent coins | Averaged statistics equal those of |
|---|---|
| None, or one coin shared by all objects | the complex strategy itself (p is real, so conjugating everything leaves it unchanged) |
| Every source and every lab | the strategy that replaces every state and effect by its real part. This is a real-QM strategy with independent sources and local measurements, since Re ρ_s is a real density operator and 0 ≤ Re E_ℓ ≤ I |
| Every source only | real, independent sources (Re ρ_s) measured by one real effect Re(⊗_ℓ E_ℓ). That effect contains Im ⊗ Im terms and in general is not a product of local effects |
| Every lab only | product real effects (Re E_ℓ) on one real source state Re(⊗_s ρ_s). That state contains −Im ⊗ Im terms, so the sources are correlated |

So, **within this construction**, the independent-source, local-measurement structure of real QM (T6) arises only when every source **and** every measuring device carries its own independent orientation. Randomizing per source alone moves the orientation correlation into a non-local effect. Randomizing per lab alone moves it into a correlated source.

**Scope.** This is a statement about one construction, not a characterization of real QM. Renou et al. ([Lv] Nature 600, 625 (2021)) prove their separation against every real-QM strategy with independent sources: arbitrary real density operators and real measurements, in any dimension. That the coin construction reproduces one real strategy does not show that its other rows lie outside the real-QM network set. Nor does it show that real QM is equivalent to "independent orientations". The original report's conclusions that are unaffected:
- T6′ (one global J) is operationally complex QM;
- T6 is disfavoured by the network experiments under their source-independence assumption;
- the decisive question is whether accessible orientation is shared.

The original report's sentence "Orientation per source gives T6" should read: *independent orientation for every source and every measuring device gives, in the coin construction, a real-QM network strategy (T6-type); orientation randomized per source alone does not.* The same change applies to the corresponding phrases in §A, §D and §G.

## 2. The two orientation sectors (prior art)

Let systems a and b be represented on real spaces, with complex structures J₁ = J_a ⊗ I and J₂ = I ⊗ J_b on the real tensor product. Then J₁, J₂ are orthogonal, J₁² = J₂² = −I, [J₁, J₂] = 0, and J₁J₂ is a symmetric involution. The projectors

P_al = (I − J₁J₂)/2,  P_anti = (I + J₁J₂)/2

split the space into two halves of equal dimension:
- on the aligned half J₁ = J₂;
- on the anti-aligned half J₁ = −J₂.

The aligned half is naturally the complex tensor product. **This decomposition, and the identification, are Myrheim's** ([Lv] J. Myrheim, "Quantum mechanics on a real Hilbert space", arXiv:quant-ph/9905037 (1999), §5, eq. (39) in the arXiv PDF numbering; the generalization to several factors is his eq. (40)). Myrheim also states the restriction that a physical density operator satisfies ρ = P_al ρ P_al, which is Stueckelberg's rule that all physical operators commute with one J. He also notes that an operator antilinear on one factor maps the aligned half into the anti-aligned half.

Two further statements follow from this decomposition. Their content is elementary; I have not found either stated in this form:
- J₁J₂ commutes with every operator that is complex-linear on each factor, so no local measurement and no locally built interaction reveals it [H];
- J₁J₂ is the parameter by which the real tensor product exceeds local tomography. For two rebits it is the Y ⊗ Y = −J ⊗ J term already identified in the original report's §C [H].

The global-orientation reading of complex QM is also prior art: Stueckelberg (Helv. Phys. Acta 33, 727 (1960)), McKague–Mosca–Gisin (PRL 102, 020505 (2009)), and Aleksandrova–Borish–Wootters' universal rebit ([Lv] PRA 87, 052106 (2013), arXiv:1210.4535).

## 3. Energy identities [H]

**Assumptions.**
- E₁ = E_a ⊗ I and E₂ = I ⊗ E_b are real symmetric.
- E_a commutes with J_a, and E_b commutes with J_b. Hence E₁, E₂, J₁, J₂ all commute pairwise.
- All are expressed in one frequency unit, on one time parameter.
- The free composite generator is A = −J₁E₁ − J₂E₂. It is antisymmetric, so |A| := (AᵀA)^{1/2} = (−A²)^{1/2}.

**Identity 1.**
A² = J₁²E₁² + J₂²E₂² + 2J₁J₂E₁E₂ = −E₁² − E₂² + 2J₁J₂E₁E₂, so

(E₁ + E₂)² + A² = 2E₁E₂(I + J₁J₂) = **4E₁E₂P_anti**.

**Identity 2.** All the operators involved commute, so they have a joint spectral decomposition. Then
- −A²P_al = (E₁ + E₂)²P_al;
- −A²P_anti = (E₁ − E₂)²P_anti.

If E₁, E₂ ≥ 0, then |A| = (E₁ + E₂)P_al + |E₁ − E₂|P_anti, and

E₁ + E₂ − |A| = **2 min(E₁, E₂) P_anti**,

with min taken in the joint spectral decomposition, min(E₁, E₂) = (E₁ + E₂ − |E₁ − E₂|)/2. The identities need only E_i ≥ 0. Strict positivity is what makes the right-hand side nonzero on every nonzero anti-aligned vector.

**Identity 3.** For real density operators ρ₁, ρ₂ (symmetric, positive, unit trace), Tr(ρ_iJ) = 0 for any antisymmetric J, since the trace of a symmetric times an antisymmetric matrix vanishes. Hence

Tr[(ρ₁ ⊗ ρ₂)P_anti] = ½ + ½ Tr(ρ₁J_a) Tr(ρ₂J_b) = **½**.

This holds for every real product state, including realified complex states. A realified complex state is the equal mixture of a complex state and its conjugate. Read that way, Identity 3 is the orientation coin of §1: the real product of two independently prepared realified states is ½(aligned product) + ½(conjugated product).

**Consequence.** Let m > 0 be the smallest eigenvalue of E_a and E_b. Then min(E₁, E₂) ≥ mI. For every real product state,

⟨E₁⟩ + ⟨E₂⟩ − ⟨|A|⟩ = 2 Tr[(ρ₁ ⊗ ρ₂) min(E₁, E₂) P_anti] ≥ 2m · ½ = m > 0.

So when energy is identified with |A| and local energies are strictly positive, the generator energy of an independently prepared real product state falls short of the sum of the local energies by at least m [H].

## 4. What the energy argument needs, and what it does not give

**Energy conservation alone selects nothing.** J₁J₂ commutes with E₁, E₂, A and with every interaction built from operators that are complex-linear on each factor. Under such dynamics the sector weights are conserved and energy is conserved within each sector separately. Energy conservation therefore neither selects the aligned sector nor propagates alignment from one pair of systems to another [H].

**What does the work** is a conjunction of four premises, each needing independent physical justification:
1. **Identification.** Physical energy equals the magnitude |A| of the time-evolution generator, including its zero. The conversion between frequency and energy is part of this premise.
2. **Additivity.** The energy of a composite of independently evolving parts is the sum of the parts' energies.
3. **Positivity.** Each local energy observable is strictly positive, as a fact about that observable, not a convention.
4. **A common time convention.** Both generators refer to one time parameter with one direction. Reversing the time direction of system b alone is exactly J_b ↦ −J_b, which exchanges the two sectors.

Given all four, Identity 2 excludes the anti-aligned sector [H]. Without the first and third, it does not (§6). The corpus currently supplies none of the four as an OI-native result. The complex-phys report (`verification/programmes/oi-qm/reconstruction/complex-phys-1217-20261130/REPORT.md`) records that the complex field is selected only modulo energy observability or local tomography. It also records that the dynamics-defined complex structure J_dyn = A|A|⁻¹ is the only kind OI's lift supplies. That structure is defined per system and does not by itself define composition.

**Not sufficient: a dynamics-defined complex structure on each part.** Requiring only that the composite generator have a well-defined, locally compatible J_dyn does not select the aligned sector. When the local energy spectra do not overlap (every eigenvalue of E_a exceeds every eigenvalue of E_b), |A| = |E₁ − E₂| is invertible on the anti-aligned sector. There J_dyn exists and commutes with all local complex-linear operators. Only additivity, not existence of J_dyn, fails there [H].

## 5. Can independent preparation, reversible interaction and additive energy coexist?

Identity 3 shows that, with composition by the real tensor product, independent preparation puts exactly half the weight in the anti-aligned sector. The consequence in §3 shows that this is incompatible with Premises 1–3. Four ways to restore consistency, distinguished [H]:

1. **Projection.** Measure J₁J₂ and keep the aligned outcome. By Identity 3 it occurs with probability exactly ½, independent of the local states. When ρ_i commutes with J_i, the result 2P_al(ρ₁ ⊗ ρ₂) has marginals exactly ρ₁ and ρ₂, since Tr_b[(I − J₁J₂)(ρ₁ ⊗ ρ₂)] = ρ₁ − J_aρ₁ Tr(J_bρ₂) = ρ₁. But J₁J₂ is a joint observable, and post-selection on it is not independent preparation.
2. **Restriction of the physical state space.** Define the composite of independent preparations as 2P_al(ρ₁ ⊗ ρ₂), and admit only states with ρ = P_alρP_al (Myrheim, Stueckelberg). Marginals and product structure are preserved, and the statistics are those of complex QM. This is consistent, but it is a composition postulate. It restates condition D2 of the original report; it does not derive it.
3. **Correlated preparation through a shared reference.** Let each preparation be correlated with one common orientation reference R, giving ½ Σ_{s=±} ρ₁^{(s)} ⊗ ρ₂^{(s)} ⊗ |s⟩⟨s|_R. The systems are aligned conditional on R. Tracing out R gives the single shared coin of §1, which reproduces complex QM exactly. Operational independence holds for every J-commuting measurement, and the only correlation is the unobservable orientation bit. This is the universal-rebit picture. In OI a common update direction of the substratum is a candidate for R. That is a hypothesis, not a result.
4. **Dynamical alignment.** Three statements:
   - No reversible operation on the pair alone can align all product states: the product of maximally mixed states is invariant under every orthogonal conjugation and keeps anti-aligned weight ½.
   - With an environment, sending the maximally mixed product state of real dimension N into the aligned half, of dimension N/2, lowers its entropy by at least one bit. A reversible joint evolution must export at least one bit per independent pair. This is a resource cost of the kind the original report's §5 accounts for under renewal.
   - Any sector-changing operation anticommutes with J₁ or J₂, so it is antilinear on one factor. Dynamical alignment therefore needs couplings that complex QM does not contain, plus an entropy sink.

On present evidence, option 3 is the only one that keeps operational independence without a composition postulate or non-quantum couplings. Its physical source in OI is open.

## 6. Strongest counterexample to energy selection

**Spectrum inversion in finite dimensions [H].** Replace (J_b, E_b) by (−J_b, cI − E_b) with c larger than the largest eigenvalue of E_b. The generator becomes A′ = A + cJ₂. It differs from A by a phase rotation of system b, which acts trivially on every state and effect commuting with J_b. The new local energy is strictly positive. Under the new labelling, the former anti-aligned sector is aligned and carries additive positive energy E₁ + (c − E₂). So in finite dimensions, positivity and additivity of generator energy select a sector only relative to a fixed labelling of each system's energy observable. The generator, known only up to phase, does not fix that labelling.

The counterexample is avoided only if one of the following holds:
- the generator is a definite real operator rather than a class modulo phases, so that J_dyn is canonical and the zero of energy is physical. Premise 1 must then justify that zero;
- the local energy spectrum is unbounded above, as for field modes, so that only one orientation gives energy bounded below;
- energy is independently observable, for example through its coupling to other systems, so that E_b and cI − E_b are physically distinct.

**Zero modes.** On joint eigenspaces where E_a or E_b vanishes, min(E₁, E₂) = 0 and the two sectors have equal generator energy. J_dyn is undefined there. Energy selection says nothing on such subspaces, including degenerate zero-energy sectors.

**Independently conserved sectors.** As shown in §4, the anti-aligned sector is a self-consistent complex theory (J = J₁, energy E₁ − E₂) that is closed under all locally built dynamics. Excluding it reduces to Premise 3, and so to the spectrum-inversion case above.

**Energy-offset freedom** is the same issue seen from the other side. In complex QM, E_b is defined only up to a constant, and a large enough shift reverses the sign that Premise 3 requires.

## 7. Summary of supported conclusions

- **Correction [H]:** in the coin construction, T6-type real strategies need independent orientation for every source and every measuring device. Per-source randomization alone does not give T6. No characterization of real QM is claimed.
- **Prior art [Lv]:** the aligned/anti-aligned decomposition and the identification of the aligned half with the complex tensor product are Myrheim's (1999, eq. (39)). The global-orientation reading is Stueckelberg's, McKague–Mosca–Gisin's and Aleksandrova–Borish–Wootters'.
- **Identities 1–3 [H]** hold under the stated commutation assumptions. Identity 3 means independent real product preparation puts half its weight in the anti-aligned sector.
- **Conditional result [H]:** Premises 1–4 together exclude the anti-aligned sector. Energy conservation alone does not, and neither does a per-part dynamics-defined complex structure.
- **Unresolved physical obligations:**
  - an OI-native justification of Premises 1–4, in particular the physical zero of energy and the frequency–energy conversion;
  - a physical source for a shared orientation reference (option 3 of §5), or an alternative that does not postulate composition;
  - the treatment of zero modes.

None of these is supplied by the corpus at the base commit.

## 8. References (public)

- J. Myrheim, "Quantum mechanics on a real Hilbert space", arXiv:quant-ph/9905037 (1999), §5, eqs. (37)–(40).
- E. C. G. Stueckelberg, Helv. Phys. Acta 33, 727 (1960).
- M. McKague, M. Mosca, N. Gisin, PRL 102, 020505 (2009), arXiv:0810.1923.
- A. Aleksandrova, V. Borish, W. K. Wootters, PRA 87, 052106 (2013), arXiv:1210.4535.
- M.-O. Renou et al., Nature 600, 625 (2021).
- Z.-D. Li et al., PRL 128, 040402 (2022).
