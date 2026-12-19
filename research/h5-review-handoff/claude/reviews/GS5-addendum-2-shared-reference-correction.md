# GS5 addendum 2: correction of the shared-reference construction

**Reviewer:** Claude, independent scientific reviewer. This is a self-correction of my own work.
**Amends:**
- `research/h5-review-handoff/claude/reviews/GS5-independent-quantum-selection-assessment.md` at `44dd41c1b4072d2ec635417605f3274fafe05914`;
- `GS5-addendum-1-orientation-and-composition.md` at `8de10f1eea47231e3b01a22e3237366668777b0d` (SHA-256 `7fcbf39652e7a890740025f336de823a2179616ac349b156ff161d949d228441`).

Both documents remain unchanged. The supporting derivations are in `GS7-independent-energy-entanglement-assessment.md` (same directory and commit as this addendum); section numbers below of the form "GS7 §n" refer to it.
**Status:** paper-level hand derivations [H] and verified literature [Lv]; nothing is kernel-checked.

***

## 1. Addendum 1, §5 option 3: withdrawn as a real-quantum construction

**What it says.** "Correlated preparation through a shared reference": the state ½ Σ_{s=±} ρ₁^{(s)} ⊗ ρ₂^{(s)} ⊗ |s⟩⟨s|_R, with "the systems … aligned conditional on R", operational independence for every J-commuting measurement, and "the only correlation is the unobservable orientation bit".

**Why it is wrong as written [H].** For every real symmetric ρ and antisymmetric J, Tr(ρJ) = 0. Hence every real product state, and by linearity every real separable state, every classical mixture conditioned on a flag included, has Tr(σP_anti) = ½ (GS7 §2, Fact 1). If the conditional factors ρ_i^{(s)} are real density operators, each conditional state has half its weight anti-aligned. So it is not aligned, and discarding or keeping R changes nothing. For two rebits this is the Caves–Fuchs–Rungta criterion ([Lv] Found. Phys. Lett. 14, 199 (2001)).

**What the construction actually contains.** Of the five readings requested, the conditional factors are:
- **complex representatives.** The shared coin is classical in the complex description;
- **components of a nonseparable real resource.** Realized in the real tensor product, the same object is an entangled real reference.

The minimal example uses two complex-one-dimensional systems, i.e. two rebits each carrying J. The aligned state is P_al/2 = (I + σ_y⊗σ_y)/4 = ½(|y₊y₊⟩⟨y₊y₊| + |y₋y₋⟩⟨y₋y₋|). In complex QM it is the classically correlated, separable mixture of a random bit. In real QM it has real concurrence 1, real entanglement of formation 1 and trace distance ½ from the real separable set. It is bound entangled ([Lv] Caves–Fuchs–Rungta, eq. (1.11); Weilenmann, Gisin and Sekatski, PRL 135, 180201 (2025), arXiv:2502.20102, App. A.5–A.7). This is the ancilla state of Renou et al.'s real simulation of the Bell scenario ([Lv] Nature 600, 625 (2021), Fig. 1).

Distinctions:

| Object | Status |
|---|---|
| A shared classical random variable with real product factors | cannot align (Fact 1); Renou et al.'s exclusion already allows shared randomness |
| A common choice of complex-conjugation convention for a whole complex description | a convention, with no physical content in complex QM |
| A physically shared orientation reference in real QM | an entangled real frame: bound, non-distillable and locally broadcastable ([Lv] Weilenmann et al., eq. (8) and End Matter) |
| An entangled real ancilla (universal rebit) | reproduces complex QM under Stueckelberg's rule ([Lv] McKague–Mosca–Gisin 2009; Aleksandrova–Borish–Wootters 2013) |
| Restriction of the physical state space to the aligned half | Myrheim's rule; it is addendum 1's option 2, not a separate mechanism |
| A modified composition rule | Barrios Hita et al.; Hoffreumon–Woods; the anti-aligned half is removed by the rule itself |

**Corrected statement.** A shared reference that reproduces complex QM while keeping operational independence exists in real QM only as a nonseparable resource. Option 3 therefore does not provide a third mechanism beside restriction (option 2) and real entanglement. Its sentence "The only correlation is the unobservable orientation bit" holds only in the complex description. In the real description that correlation is entanglement, which a joint measurement of σ_y⊗σ_y-type observables would reveal, and which local real measurements with classical communication do not ([Lv] Wu et al., PRL 126, 090401 (2021)).

**What remains open.** The hypothesis that a common substratum update direction supplies the reference is qualified accordingly. At the level of the accessible real description it would have to supply real entanglement or a composition rule, not a classical variable. A non-quantum substratum is not bound by real-QM separability (GS7 §6, question 7).

## 2. Addendum 1, §5 option 4: scope of the dynamical-alignment claims

- *"A reversible joint evolution must export at least one bit per independent pair."* This holds only for aligning maximally mixed inputs with no pre-existing frame. For n systems the total is n − 1 bits, not one per pair. A system that already holds part of an entangled frame can attach a fresh pure system to it with one local orthogonal two-rebit operation, at no entropy cost and with no entanglement consumed ([Lv] Weilenmann et al., eqs. (D19)–(D23)).
- *"Any sector-changing operation anticommutes with J₁ or J₂, so it is antilinear on one factor."* This is false as stated. Corrected [H]: decompose any real operator into its parts commuting or anticommuting with J₁ and with J₂. It changes sectors iff its part that is antilinear in exactly one factor is nonzero. The broadcasting operation above changes sectors and neither commutes nor anticommutes with the fresh rebit's J.
- *"Dynamical alignment therefore needs couplings that complex QM does not contain, plus an entropy sink."* This holds relative to complex QM only. In real QM such couplings are ordinary local operations. The operative requirement is real entanglement (an entangling operation or a pre-existing frame), since real-separable operations cannot create it [H]. The entropy sink is needed only in the frame-free case above.
- *"On present evidence, option 3 is the only one that keeps operational independence without a composition postulate or non-quantum couplings."* This is withdrawn with §1. Operational independence without a composition postulate is kept by an entangled real frame. That frame can be prepared once and reused.

## 3. Addendum 1, §6: addition to the spectrum-inversion counterexample

The counterexample stands for *which* half is selected. It does not affect the real-entanglement consequence. Inversion maps J₁J₂ to −J₁J₂, but the real separable set does not depend on the labelling, so a state that is exactly energy-additive under some labelling with a positive floor is at trace distance at least ½ from every real separable state whichever half it occupies (GS7 §5) [H].

## 4. Addendum 1, §1 and the original report, §C/§G

- The row "one coin shared by all objects" of the coin table remains correct as a statement about statistics. The coin is classical in the complex description only. Its real-QM realization is the entangled frame of §1.
- The original report's phrase "the state of a single shared degree of freedom J" (§C), and its framing of the orientation as "a single global datum" (§G, H_glob), are qualified in the same way. In real QM the global datum is an entangled reference, as in the McKague–Mosca–Gisin construction it cites. The decisive question of §G is unchanged.

## 5. Unaffected

- Addendum 1, §§2–4 and §6 apart from the addition in §3 above: the decomposition, the identities and the four premises.
- Addendum 1, §1: the per-source correction and its scope.
- Every conclusion of the original report not named here.
