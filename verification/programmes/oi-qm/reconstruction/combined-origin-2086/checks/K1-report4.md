# K1, fourth round: Theorems T and T'
**Verdicts.** T is right. T' is right, with laws defined carefully. **But if "sharp" means *boundary state*, as in Lean, T' needs neither the decision nor (4).** Paper only.

## T from the bare statement
1. For an extreme state k=Ta take e_k=e∘T⁻¹, opposite k'=2c−k by (4). So K is symmetric about c. LT gives "a certain extreme state is unlinked".
2. Take an extreme k≠a, a'; E=e(k), p=e_k(a); both lie strictly between 0 and 1. The filter of Theorem D with control k needs no E=½. It sends a→a, a'→pE·a', and w→p·w for **every** w with e(w)=0, u(w)=0.
3. Repeating it from c±εw gives states whose step sideways, p^n, beats their loss (pE)^n. So a has only one supporting plane, that of e. The same holds for every extreme state.
4. A flat piece of the boundary contains an extreme state x. Its plane must be that of e_x, which touches K only in x. So **every boundary state is extreme**, and R1 holds everywhere.
5. D(a'⊗z)=a'⊗g(z), and D⁻¹ keeps e, so g can be undone. Turning by T gives undoable records for all boundary states. With LT, S2 (my first report) gives n quantum bits. ∎

The growth argument of DECIDE.md isn't needed. *Wording:* a record contact may turn the recorder (r→Ur) even for a. Then D leaves a trace. Repair: run D⁻¹ with the same control on a helper in a; this takes U away.

## DECIDE2, sections 3 and 4
- **Lemma:** right. φ(c)=0 by symmetry, φ(v)=2(1−q), and p^j ≤ (qp)^j is false.
- **e∘T⁻¹:** "apply T⁻¹, then read e" is a reading in any sensible frame. In Lean `Read` isn't closed under laws: this must be a hypothesis or a field.
- **Symmetry:** right; T a'=2c−Ta lies in K.
- **Boundary = extreme:** right; k≠x', as c would lie in the flat piece.
- **Table:** all rows right. Three levels: T moves c; even classical three-state cells do. "Nothing there": block matrices have LT, and (4) holds.

## T'
**The chain works** if "sharp" is read as *extreme*: steps 1 to 4 need no LT, R2 for extreme states becomes R2 for all boundary states, then `bits_of_gradual` applies. To build its hypotheses:
- **One-cell laws** must be `Law Z .leaf`: undoable when linked, not moving other cells (`move`, `part`). `Change` isn't enough.
- **`H.G`:** turn the contact with `wide`, `comp`, `inv`; `Law.toContact` returns a `Coherent` contact.
- **`X.e a` must be e itself**, otherwise `Gradual` and `Record` speak of another question.
- The decision must be a `Law` on three cells, since it is undone while the control is linked.

**Does it avoid LT? Yes.** Real quantum bits meet every hypothesis of T' except the gradual contact, `CountAlike` included, and have no LT.

**Is (4) needed?** With "extreme": yes. Three-level quantum systems meet all the rest, with gradual contacts and a quiet start.

## The stronger T'
`Unlinked` in Lean is about every *boundary* state.:

**Lemma.** If every boundary state is unlinked, every boundary state is extreme. *Proof.* Let b=½(x+y), x≠y. Then ½(x⊗a+y⊗a') has first part b and isn't a product. ∎

**Theorem T''.** Frame; every boundary state unlinked; one exact question e, K no segment; undoable one-cell laws take a to every extreme state; one undoable record contact for e with a quiet start that arises gradually; `CountAlike`. Then n cells are n quantum bits.
*Proof.* The closure of the laws is a compact group; it keeps a scalar product about a fixed centre. All boundary states are extreme, so they lie on one sphere: **K is a ball**. e is largest only at a and smallest only at a', so a'=2c−a, c the centre: (4) is a conclusion. Turned questions and contacts give `Common`. Then `bits_of_gradual`. ∎
Three-level systems are no counterexample: their mixed boundary states can be linked.

So the decision's true role is to **derive** "boundary = extreme" from R2 for extreme states. Say which R2 is meant; the headline changes with it.

## Strongest objections
1. T assumes LT. T' puts gradual contacts, a quiet start and `CountAlike` in its place; these need reasons too.
2. Connection by undoable laws is a strong, familiar axiom. In T'' it does most of the work.
3. All is exact.
4. T'' is new and has no critic yet.
