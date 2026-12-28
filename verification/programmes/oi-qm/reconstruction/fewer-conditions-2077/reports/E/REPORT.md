# E. Report: why complex?
**Main result.** One premise, "contact energies add, are conserved, and can be found by comparing local readings", replaces three: C*, the existence of a non-product law (H3) and the odd number of parameters (W). It also extends to any number of cells. And energy itself can be derived from "no action without reaction" on whatever switches a motion.

| No. | Result (exact hypotheses in PROOFS.md) | Label | Standing |
|---|---|---|---|
| E1 | Ball, d>=2: a non-zero **linear** assignment motion -> reading conserved by that motion exists iff d=3. No covariance, no injectivity assumed | Uniqueness | proof; exact rank d=2..7; Lean for the coordinate heart |
| E2 **UNEXPECTED** | H1 + linear conserved energy phi: g -> joint local readings + some law with energy beyond one-cell energies => d=3, **no further numbers**, complex pair | Uniqueness | proof, last step uses T18 with C* empty; Lean for the invariance step |
| E3 **UNEXPECTED** | Same for N cells joined by contacts: exactly N quantum bits; orientations of all pairs fit together | Uniqueness | proof; 63 of 63 directions for N=3 |
| E2b | Touching cells have equal energy per rate of turning (one hbar) | Necessity | proof |
| E4 **UNEXPECTED** | If for every law "B's state decides A's turning" <=> "A's state decides B's turning" (first order, products), and some law acts, then d=3. No C*, no count of pair numbers, no conserved reading | Selection | proof; Hom dimension checked d=2..7 |
| E5 **UNEXPECTED** | If every motion of S can be switched by a cell and that switch feels a reaction iff its setting matters, the reaction is a linear, covariant, conserved, injective reading: the energy. Applied to a pair, with the reaction depending on joint local readings only, it gives E2 without assuming energy or additivity | Sufficiency | proof |

**Candidates tested.** (i) Action and reaction: strongest origin; selects d=3 by itself (E4), gives S (E5). (ii) Controller: gives S. (iii) Additivity: "the sum of the parts' energies is conserved when they run together" is exactly linearity; enough for d=3 (E1). (iv) Clock: concerns waiting only, W for one motion at most; not pursued. (v) "No reading can tell, so not different" at first order on products: doesn't give C* (biased hidden sign).

**What replaces what.** T18+T19 need H1, C*, H3, W. Now: H1 + EO + OWN. Or H1 + switchability + action/reaction + "reaction depends on joint local readings only" + a non-product law. Or, with C* kept, H1 + C* + action/reaction + some action (W dropped).

**Counterexamples and countercontrols**
- Real pair: Y x sigma_x turns A by B's state; B feels nothing at first order (2 against 0). The reaction is hidden in the relation number. Energy maps: dimension 0, also with that number added.
- d=5 gamma cells: W, H1, H3 and a continuous reversible contact hold; S, action/reaction and C* fail. So W alone, without C*, admits all odd d.
- That d=5 pair is two **quaternionic** bits: its laws have 120 = dim so(16) directions (exact count), its accessible numbers are 135 = 10+25 joint local + 100 further. Its generators are never readings, as in the real pair.
- Hidden sign (contact z1z2 sigma x sigma): conserved energy exists only if further numbers count as readings (0 against 2). So the words "found from joint local readings" do the work that C* did.
- Biased hidden sign: action/reaction holds for every law, d=3, yet C* fails. So E4 doesn't give C*.
- No contact: EO holds with two free scales and any body between separable and maximal: OWN is needed.
- Store/recall with d=3: EO holds for the continuous part, but the pair isn't quantum: connectedness isn't replaced.
- Classical visible parts: EO doesn't exclude them; the ball does.

**Attack on E2.** Joint readability of energy is a tomographic premise, but only for one reading per law, not for all states. It is weaker as wording; its consequence is full local tomography. Testable from inside: prepare, contact, compare local readings. Reversibility, connectedness, the ball with all turns and compactness stay assumed. E5 derives additivity but assumes that contacts can be switched by a cell: physical enforcement by OI isn't shown. The naming "energy" is justified as "what a system does back to its switch".

**Known from memory.** Energy observability (Barnum, Müller, Ududec) with an injective linear conserved assignment; there single systems with spectral premises. Fact L2=V only for d=3 is standard. I know no earlier version of E2 without local tomography, nor of E4 and E5; literature check needed.

**Lean (E.lean, clean):** coordinate form of E1 for any index set with a fourth element, and for two; the identity that a turn can't see the defect X.phi(Y)-phi([X,Y]); laws without energy move no energy reading. Not in Lean: representation types, T18, orbits. No sorry; axioms propext, Quot.sound, Classical.choice at most.

**Failures.** No premise found that gives reversibility or connectedness. Action/reaction at first order can't replace joint readability.

**Next step.** Find why the reaction on a switch should depend only on what joint local readings show; a fresh cell that feels a further number would itself be a new kind of reading. A critic should attack step 4 of T-E2 and the switch premise of T-E5.
