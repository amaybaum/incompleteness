# K1, third round: Theorem D
**Verdict: Theorem D is right.** I found no gap, only wording to add. A stronger form also holds (below). Paper only; no program run.

**How independent.** From the bare statement I built the same kind of filter and saw the ellipse at p=½. I was stuck at one unknown number (their τ') and at p=½ when I opened the proof. The rest is a check.

## Line by line
**Step 1: right.** The chances of "cell 2 not a" and "recorder not r" are ≥0 and add to 0 for n and n', so both are 0. Hypothesis 4 gives By⊗a⊗r. The same argument for D⁻¹ gives B'. f̂ is a legitimate reading of *any* control: put it beside fresh a⊗r, run D⁻¹, read f. *Add:* D and D⁻¹ must also be laws when the control is linked, acting there as on free cells. f̂(a')=1−p follows from (1).

**Step 2: right.** Table rederived. The step in question: D(n⊗a'⊗r)+D(n'⊗a'⊗r) = a⊗a'⊗r + a'⊗a'⊗r'. So "r" occurs only with the control in a and cell 2 in a'. Its chance is e(n)=½, *because D keeps the control's chances*. f̂ then gives p: (p/2)a'. τ'=0 is right: its part of the a'-coefficient grows like p^k against (p/2)^k, with opposite signs for n and n'.

**Step 3: right**, p=1 included.

**Step 4: right.** Rederived: F_v multiplies a, a', v by ½, 0, p/2, which gives A, L, M. Gain p−½ per unit of ln(A/L) to first order, so fix one large k. Loss: M/√(AL)=√(2q). The inequality holds. *Whole numbers:* the filters commute; choose i for each j so that ln(A/L) stays within one step. Then A/L stays bounded while v/a grows without limit, against compactness (v≠0 since f(n)≠f(n')). Write "bounded A/L", not "A=L".

**Step 5: right.** Outside the ellipse M²>AL. *Add:* α>0 there (α=0 means a'), and A=0 is impossible (then M=0). Filters of both signs exist on the ellipse: n has A/L=4, F_n(n') has A/L=¼. *Density:* right; σ=2^{−k} gives products that fill [½,1], σ=−½ doubles, ρ=−1 gives the signs.

**Corollary: right.** *Caution:* there R1 is asked for every *boundary* state. That already excludes finite lists. Only Theorem D derives the continuum.

## Stronger form
Undoing enters only through f̂. So replace "D is undoable" by:
> **(4')** After D on y⊗a⊗r (nothing is recorded either way), n and n' can still be told apart with certainty by some reading f̂ of the control.

Put p=f̂(a). All steps go through, and the disc follows. Then f(a)=½, because the disc's tangent at n is parallel to aa'. D may be lossy elsewhere. Also never used: undoing of g, and that f is certain *only* at n and n'. What counts is **no trace when nothing happens**. This is closer to a laboratory test.

## Counterexamples
- *Finite:* none can exist under 1 to 4. The triangle world shows that (1) is needed.
- *Six toy states:* the claim is right. "Read the control's e, forget, act" is a law, keeps the chances and obeys 3. It breaks 4, and 4' too: n and n' both become ½(a+a').

## Is it independent of local tomography?
**Yes.** Only states of one cell after readings are compared. Real quantum bits obey everything and have no LT. But two frame assumptions do real work: equal mixtures stay equal beside other cells (bilinear products), and laws act on linked cells as on free ones. Both are marked "reason needed" in ACCOUNT. The control and cell 2 must be of the same kind; the recorder may even be classical.

## Literature (from memory, not searched)
- *Nearest in content:* the doubly controlled flip with one basis-changing gate is universal for real quantum circuits (Shi; Aharonov). Theorem D is a version without Hilbert space.
- *Nearest in spirit:* Krumm and Müller (reversible circuits, "bits are balls"); Müller and Ududec (reversible computation and self-duality); Lee and Selby (controlled laws in general theories).
- *Nearest in method:* filters in the work of Araki and of Alfsen and Shultz.

I know of no derivation of the disc from one controlled record. Search before calling it new.

## Strongest objections
1. (1) is the non-classical input: two questions with one mixture. The theorem explains the *continuum*, not why complementary questions exist.
2. Exactness: the argument repeats filters without limit. Nothing is shown for errors.
3. Whether an observer inside can make such a decision, leaving no trace, is open.
