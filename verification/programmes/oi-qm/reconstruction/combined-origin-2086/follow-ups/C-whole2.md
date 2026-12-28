# The repaired whole

**Result.** There is a one-to-one law on (amplitudes ψ, actual records r, one outside number w) in which kept records never change, records can be undone in any order, and inside chances are exactly those of n quantum bits. No supply is used up, nothing need be carried away, and ψ itself can say what is a record. **It explains nothing about quantum mechanics: ψ, its law and the chances are inputs.**

## 1. The law

State: ψ of all cells; the present records with their values r; w in [0,1). P_r projects ψ on these values. For a new record k let p₀, p₁ be its quantum chances, *given all records present now*.

- **Make k:** if w < p₀, the value is 0 and w' = w/p₀. Otherwise it is 1 and w' = (w−p₀)/p₁.
- **Drop k:** the inverse map, with the chances given by the *remaining* records.
- **Contact U:** first drop the records U would disturb; then ψ → Uψ; then make the new ones. Kept records commute with U.

Which ones, depends only on ψ and U, in a fixed order.

**Theorem (paper).** Let ℛ(ψ) be *any* rule that names commuting questions as records. Then:
1. The law is one-to-one, and kept records keep their values.
2. **Evenness E is conserved:** r has chance |P_rψ|², and w is evenly spread and independent of r.

*Proof.*
ψ' and U give ψ, hence the lists of dropped and made records. "Make" is a one-to-one map from [0,1) to pairs (value, w'); "drop" is its inverse. Kept values are untouched. A kept question commutes with U, so |P_rUψ| = |P_rψ|. "Make" takes an even w to value v with chance p_v and an even, independent w'; "drop" reverses this. ∎

**Consequences**
- *All chances are quantum:* records present at any time have the chance |P_rψ|², whatever was made or undone before.
- *Undoing, gradual contacts, quiet starts* hold for inside statistics, since ψ obeys them. Make, then drop, returns w.
- *Nobody foresees more.* Whoever holds only present records gives each new one its quantum chance, by E; so no usable signal either.

## 2. What is a record?

**Rule T.** *A fact is an uncertain value held by at least three cells:* each is perfectly correlated with the others in ψ, in some question.

**Lemma.** A cell can't be perfectly correlated with cell 2 in question a and with cell 3 in a different question a'. *Proof.* A⊗B and A'⊗C both leave ψ unchanged. Products in either order give (AA'−A'A)ψ=0. But AA'−A'A is invertible if a ≠ ±a'. ∎

So three holders fix the question, different facts have different holders, and all their questions commute. No cell or basis is chosen by hand. A contact touches two cells, so every fact has an untouched holder; the fact is kept if this holder stays in a triple with the same question. Two holders aren't enough: a fully linked pair is perfectly correlated in every question.

**Price.** A fact disappears when only two holders are left. Any small error destroys perfect correlation, so a tolerance would have to be put in by hand. The theorem doesn't depend on rule T.

## 3. Tests (`whole2.py`, exact fractions)

|Test|Outcome|
|-|-|
|Four cells, records named by hand, 720 random steps, 332 undoings|E exact and one-to-one each time; the other record changed 0 times|
|Rule T, four cells, 962 random steps|same; 72 facts kept, 42 dropped, 46 made|
|Six cells, two facts, first undone (D's case)|second unchanged|
|Control: value forgotten|not one-to-one|
|Control: draws ignore other records|E fails|

34 of 90 rule-T sequences stopped early, at irrational questions.

## 4. What becomes of an undone value?

It is folded into w. Later draws use w again: harmless, by E. The law gives w no other effect, so "never returns" isn't needed.

It is harmful only if a *person* still has the value. Example, linked pair: a near record c is undone after the far answer. For someone who still knew c=0, the next near answer is 0 with chance **0.9 or 0.3**, depending on the far choice: a signal. With a fresh number per draw: 0.74 or 0.26. Without c: ½ both times. But whoever keeps a copy of c inside hasn't undone it.

The trace that D's F1 demands is there: a near record, undone later, changes the far answer for 20 % of all w.

## 5. Put in by hand

- ψ, its laws U, and the choice of contacts;
- the chances |P_rψ|²;
- w, even and independent of everything inside, at the start;
- one global order of events (chances use all records everywhere);
- rule T, with exact correlation, and an order for drawing.

A finite w is only approximate and runs dry if all records are kept (W5).

**Known relatives (from memory).** Bell's actual values with jumps; modal interpretations; uniqueness of threefold correlation (Elby, Bub); redundancy of records (Zurek). Perhaps new: the one-to-one fold with one number.
