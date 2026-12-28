# Does an undoable decision force a continuum?
First attempt by A, alone. Paper proof, unread by others; `check3.py` checks formulas and the triangle world exactly.

**Answer.** As literally asked, no: a three-state classical cell is a finite world. Add one non-classical fact, two questions with the same even mixture, and the answer is **yes**: the states in the plane of the two questions fill exactly an elliptical disc. LT, a ball, links aren't assumed.

## The finite world
K=triangle with corners a, a′, n; e(n)=½ (a random answer). Contact and decision are permutations that act only if the control is in a′; V exchanges a and a′ and keeps n. Everything is undoable, n is a quiet start, LT holds. Missing: a partner for n. Hence (1) below.

## Hypotheses
Write *question e with answers a, a′*: e=1 only at a, e=0 only at a′.
1. **Two questions, one mixture.** e has answers a, a′; f has answers n, n′; e(n)=e(n′)=½; **½(a+a′)=½(n+n′)**.
2. **Record.** g(a⊗r)=a⊗r, g(a′⊗r)=a′⊗r′, with r, r′ answers of a recorder question s; g keeps the chances of e.
3. **Decision about the record.** D(a⊗z)=a⊗z, D(a′⊗z)=a′⊗g(z) for z=x⊗r; D keeps the control's chances of e.
4. **D is undoable**, and a cell certainly in a, or r, is unlinked.

The frame: laws are linear; after a result the rest is in a possible state. No quiet start is needed.

## Theorem D
**Under 1–4: f(a)=½, and the section of K by the plane through a, a′, n, n′ is exactly the elliptical disc with these four points on conjugate axes. So K has infinitely many sharp states.**

**Proof.** Put v=n−½(a+a′).

*Step 1: nothing either way.* On y⊗a⊗r nothing happens for y=a, a′. "Cell 2 not a" and "recorder not r" have chance 0 there, hence for n, n′ too: their chances are non-negative and add up to 0. So D(y⊗a⊗r)=By⊗a⊗r. By undoing, B has an inverse law B′. Let f̂=f∘B′; then f̂(Bn)=1, f̂(Bn′)=0, f̂(a)=f(a)=:p. We may take p≥½ (else exchange n and n′).

*Step 2: filters.* For a state y of cell 1, let F_y(x) be cell 2 after D(y⊗x⊗r), if f̂ says yes and the recorder shows r. F_y maps states to multiples of states. The adding-to-zero argument shows that recorder and answers agree also for n, n′. Hence
- F_a(x)=p·x; F_{a′}(x)=(1−p)e(x)·a;
- F_n: a→a, a′→(p/2)a′; F_{n′}: a→0, a′→(p/2)a′.

F_{n′} leaves only a′. So F_{n′}(v)=−τ′a′ for some number, and F_n(v)=pv+τ′a′, as F_n+F_{n′}=F_a+F_{a′}. Repeating F_n on n and n′ gives a′-parts ±const·p^k beside terms (p/2)^k; both must be ≥0, so τ′=0.

*Step 3: no corner at a.* F_n^k(n) is proportional to **a+(p/2)^k a′+2p^k v**. The deviation from a shrinks like p^k, the chance of a′ like (p/2)^k. In a body with finitely many corners the deviation is at most const·(chance of a′), as only a has e=1. So finitely many sharp states are impossible. (p=1 would give a+2v, with e=1: excluded.)

*Step 4: p=½.* For y=αa+βa′+2γv (unnormalised), F_y multiplies a, a′, v by
A=pα+(1−p)β+γ, L=pα, M=p(α+γ).
Repeating and mixing filters, v must not outgrow a and a′: no product of filters may have A=L<M. Let q=1−p<½. For y=F_n^k(n), k large, M/√(AL) gains (p−½) per unit of ln(A/L). For y=F_n(n′) the loss is ½ln(1/2q)/ln(2/q) per unit of ln(L/A). It is smaller, as (1−q)ln2+q ln q>0 for q<½. Balanced repetition lets v grow without limit: contradiction.

*Step 5: the disc.* For p=½, M²−AL=(γ²−αβ)/4. A state outside the ellipse γ²=αβ would give M²>AL; balanced with filters from the ellipse (M²=AL), again unlimited growth. So nothing lies outside. On the ellipse write states as ρ, meaning a+ρ²a′+2ρv. Then F takes ρ to **ρ/(1+σ)**, σ the control's number. From ρ=±1 this reaches a dense set (below). K is closed. ∎

## When is it a ball?
**Corollary.** Assume R1, R2 and hypotheses 2–4 for *every* sharp question. Then K is a ball. Proof: every plane through the centre and a holds a sharp n with e_a(n)=½, whose question has the same centre. So all plane sections through the centre are ellipses, and a norm with this property comes from a scalar product (Jordan and von Neumann). ∎
The dimension isn't fixed: real quantum bits satisfy everything (m=2, no LT).

## What forces it
|Ingredient|Without it|
|---|---|
|Common mixture (1)|triangle world|
|Undoing|six toy states: read the control, forget, act accordingly; a legal law, but lossy|
|Decision about the contact|six toy states with their contacts (known case ii)|
|LT, links|not used|

Undoing is used once, in step 1. A weaker premise would do: the control keeps n when nothing happens either way.

## How fast
ρ=2^{−k} costs k decisions, from n. Multiplying by 1/(1+2^{−k}), k=1,…,K, each at most once, reaches every ρ in [½,1] up to relative error 2^{1−K}, since ∏_{j>k}(1+2^{−j})≥1+2^{−k}. Cost: at most K(K+3)/2 decisions. So **N decisions give an error about 2^{−√(2N)}**. Signs come from n′. The states arise only when readings succeed; each decision needs fresh cells.

## Physical sentence
*If evenly mixing the answers of one question looks the same as evenly mixing those of another, and a cell can decide, without any lasting trace, whether a record is made, then no finite list of complete cell states is possible.*
Not shown: that OI has such decisions. With finitely many hidden states they can only be approximate.

## Strongest objections
- (1) is already non-classical.
- OI doesn't make D undoable for *visible* cells.
- The quantum case is known; I haven't searched for the general statement.
