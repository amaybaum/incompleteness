# F1: claim U attacked and rebuilt
Paper proofs, one author, no critic or Lean. `toy.py`, `dress.py` are exact; their controls fail. "Sharp" means *boundary* state, unless I say *extreme*.

## Verdict
- **U survives after two repairs.** Core: *tables of single-cell readings evolve by themselves.*
- **U breaks if "sharp" means "extreme".** A finite world of the lattice rule's kind then meets every premise and isn't quantum.
- **CI doesn't follow from OI.** Real quantum bits are the counterexample. Yet observers there who share a reference see full quantum bits.

## 1. Claim U
**Two gaps.**
1. *Settings.* With one law, the rest decides which contact happens, so "doesn't depend on the rest" is false as worded. Repair: the rest carries a setting s that the law keeps; CI holds for each s.
2. *W isn't "one-to-one".* If allowed states only stay allowed, φ(W)⊆W, equality follows for finitely many hidden states (φ has finite order) and finite quantum wholes (φ keeps distances). It fails for an endless supply of fresh cells: there loss and autonomy coexist.

**Theorem 1 (paper; uses E2 and Lean steps 1, 2, 6, 7, 11).** Assume the frame, R1, and for every sharp question a contact that keeps its chances and records it perfectly from one start. For each setting:
- (T) in every group, the tables of joint single-cell readings after a contact depend only on the tables before;
- (P) unlinked cells aren't touched;
- (W) φ(W_s)=W_s, and every group state occurs in W_s;
- (Id) states that no sequence of contacts, single-cell changes and fresh cells tells apart are the same.

Then local tomography (LT), undoing, m=3, and n cells are exactly n quantum bits.

*Proof.* Single-cell changes, fresh cells and relabelling act on tables; contacts do by T. So equal tables stay equal; Id gives LT. By LT and P a contact acts on linked cells as on free ones. By W it maps the states of each group *onto* themselves, so it can be undone. Then E2. ∎

**So AC needn't be assumed:** it is T plus Id.
**Consistent:** N quantum bits with a classical dial s, φ:(s,ρ)→(s,U_sρU_s†), all states allowed.
**Which W in quantum theory?** With all states of pair and rest, autonomy forces U=V⊗V′, as U†(A⊗1)U=A′⊗1. *If nothing comes in, nothing goes out.* With W={ρ⊗σ₀}, σ₀ ready, any loss is possible, but W isn't kept.
**Objection.** T is nearly LT.

## 2. Where could CI come from?
**Dichotomy: confirmed.** Tags never come out ⇔ T. Given Id, T ⇔ LT.

**No conflict with C4.** For *one* cell the past acts back through links. T speaks of the tables of *all* cells. Hidden from this observer, but not from a larger one. By A1, in a finite whole without renewal, a contact that loses anything shows memory within D uses: *no memory, no loss.*

**What can't enforce CI.** Real quantum bits have reversible laws, W, locality, P, formation from unlinked cells, gradual contacts and strong links. Yet σ_y⊗σ_y comes out. So no principle true there yields CI.

**What repairs it: a shared reference** (computed for two cells and one complex law; formula for all n). Give each real cell a reference cell, P± = (1±σ_y)/2:
> ½(ρ⊗P₊^{⊗n} + ρ*⊗P₋^{⊗n}).

- This state is real. So are the readings A⊗P₊+A*⊗P₋ of a cell with its own reference; they give exactly tr(ρ·A₁⊗…⊗Aₙ). Complex laws become real.
- The "dressed" cell has **three** numbers and meets all premises, LT and R5 included. Bare cells don't.
- Contacts can hand a reference on. Separate origins give wrong tables (control).

*Meaning.* A tag shared by all cells becomes a readable number once the observer's body carries it. Only one global sign stays hidden, and it never comes out. **Same physics, two kinds of observer.**
*Limits.* An extra premise in one model; tags of a single pair and world T aren't treated. *Open:* do frame, R1–R4, R6 and m=2 force real quantum theory? Then "observers share a reference" could replace R5.

## 3. Weakening (Q)
**Counterexample: toy bits.** A cell has two hidden bits (p,q). Allowed states: only commuting parities (symplectic form 0) are known. Contact: q₂→q₂+q₁, p₁→p₁+p₂. Computed up to 3 cells; short general proof.
- K is an octahedron.
- Every *extreme* state has an exact question and an undoable record. LT, T, P, W, strong link (correlation sizes sum to 3; separate cells reach 1), balanced questions and m=3 hold.
- Not quantum: hidden bits are local, so no Bell value exceeds 2.

**The lattice rule is of this kind:** (p,q)→(q,p+Aq) keeps the form for every symmetric A (proved; checked for sides 3 and 5). So observers who start with commuting parities only see toy bits for ever; whoever knows both bits sees classical bits. **Only the continuum of sharp states separates this OI world from the theorem.** One fully known register breaks this.

**Theorem 2 (paper).** Let *one* extreme state a have an exact question (R1), let the half turn about a be a law, let laws of one cell move any extreme state to any other, and let the extreme states be connected. Then K is a ball, and every boundary state has its exact question. One contact gives all others by turning.

*Proof.* The extreme states E form a compact connected manifold. For b in E near a, "half turn a, then b" turns only the plane (a,b), by twice the angle. Repetition and limits give all turns of each plane (a,t), t tangent to E. So E contains a great sphere of its own dimension, hence equals it. E spans, so K is a ball. ∎

**Exactness** can become "errors as small as wanted", if limits count: TΩ=Ω survives them.

## 4. Influence bounds loss
**Theorem 3 (paper).** Let φ(W)=W, and x⊗σ∈W for one σ and all x. If two states of the whole look alike on the part, chances on the part after φ differ by at most d. Let Tx=πφ(x⊗σ), and κ least with −(Ω−c)⊆κ(Ω−c) for some c. If η=(1+κ)d<1, an affine map R of states undoes T:
> every chance after RT is right up to **(1+κ)d ≤ D·d**.

A ball: 2d. n quantum bits: 2ⁿd.
*Proof.* Each y in Ω is πφ(w); with x=πw, y−Tx ∈ d(Ω−Ω). By support functions, TΩ ⊇ (1−η)Ω+ηc. Put R(y)=T⁻¹((1−η)y+ηc). Then RTx−x=η(T⁻¹c−x). ∎
- *Order d is best possible.* Rest: a cell and a coin of chance q; swap on heads. W: these starts, their images, mixtures. Influence ≤2q, undoing error ≥q/2.
- R needn't be a law; for linked cells, count partners in the part.

**Laboratory.** Vary the surroundings, never reverse: a different test. Trials bound d only from *below*, so can't certify undoing. But loss L predicts surroundings that change the result by at least L/(1+κ).

## 5. CI against the usual test of LT
|World|LT (joint device against tables)|History|Influence|
|---|---|---|---|
|Leaking quantum bits|passes|passes|**can fail**|
|Real quantum bits|**fails**|**fails**|passes|
|Idle tag|**fails**|passes|passes|

*History test:* make one table in two ways, use the same contact, compare tables. Real quantum bits: ½(Φ⁺+Ψ⁻) and ½(Φ⁻+Ψ⁺) have equal tables; after a controlled flip the x–z correlations are +1 and −1.

**Failed:** CI from locality, formation, supply or gradual contacts; (Q) from finitely many turns.

Toy bits and reference cells are known ideas (from memory).
