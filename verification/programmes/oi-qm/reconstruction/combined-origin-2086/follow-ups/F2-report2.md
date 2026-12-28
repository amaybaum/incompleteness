# F2, second report: a protected experiment

**Result.** One uniform one-to-one law runs the whole cycle untouched, repeats it with fresh supplies, and matches quantum tables. The restriction holds for everyone who leaves the partner bits p of *consulted* memory alone. By T5 no one-to-one world of bits can drop this proviso.
**Correction accepted:** with "sharp" = every boundary state, the octahedron fails R1. I withdraw the challenge.

## 1. The machine (`machine.py`)
*Law.* A *pulse* has a cell (q,p), a decision bit g and a fixed five-letter word; it moves right one site per tick. A *rest site* has a cell (Q,P) and a fixed tag (X, K, M, S, O, none). Where they meet, the pulse's letter for that tag acts:
w: swap cells; a: Q+=q, p+=P; b: q+=Q, P+=p; P: q+=P, Q+=p; c (*consult*): g+=Q, no back-action; u: b if g=1.

Each letter undoes itself, so the law is one-to-one (reversal checked). Tags stand at sites 1–5.

*One run: nine pulses, period 9 ticks.*

|Pulse, start (rest fair)|Action|
|---|---|
|1: p=h|loads S; h is S's P-answer|
|2: p=0|R is parked at X|
|3: q=0|R' is **linked** with R at X, then **records** S's q; this conceals h|
|4: q=j|K records j|
|5: q=0|**another reads** K and tells memory M|
|6: unknown|takes R away; consults M; **if j=1, R meets S and undoes the back-action**|
|7: q=0|asks S question P; leaves the answer at O|
|8, 9: q=0|fresh cells for K and M|

*Computed exactly* (bits as sums of coins, covering all hidden values):
- j=1: O=h always. j=0: O is a fresh fair coin.
- Right for all data sequences of 1, 2, 3 runs. **Any number of runs (proved):** a run ends with K and M ready; the next swaps out X, S and O, whatever they hold; waste never returns on an infinite line.
- The joint table of all 14 q-readings equals a separate quantum calculation (h, j: 4 cases).
- Form rank 0 at every tick, given M and all g.
- **Special observer:** a spy recorder with q=p=0 known learns S's q while O still shows h, so both answers are known (rank 2). With fair p the spy learns q, but h never returns.

*Controls* (of 16 two-run sequences). Any one pulse dropped: at most 8 right. Unlinked pair, no consulting, always undoing, or someone recording S's q: 4 each. Flipping M reverses the decision.

*The start must supply:* five tags; K, M ready; nine timed pulses per run, eight half-known and one unknown, none fully known; independent fair partners; empty lanes.

*Objections.* The schedule is written into the pulses. For j=0, h is concealed, not lost: catching R and S recovers it.

## 2. Theorems
**T1.** *Hypotheses.* N cells of bits; the start is uniform where the linear functions in V have given values. Each step is linear plus a constant, conserves ω, and may depend on programme bits and on q of consulted memory cells. After consultation a memory cell's q is unchanged and its p unused. *Claim.* Given the memory at any time, let W be the known linear functions of all cells except the memory cells. Then rank ω|_W ≤ rank ω|_V.
*Proof.* Fix memory values m. The runs with memory m are exactly those runs of one fixed ω-conserving map S_m that end with memory m. Without conditioning, the known functions after S_m are V'=S_m V, with the same rank. The state is uniform on an affine set, so conditioning on the memory q's makes known exactly V'+span(memory q's). For f in W write f=v+μ, v in V', μ a sum of memory q's. Since ω(μ,μ')=ω(f,μ')=0, ω(v,v')=ω(f+μ,f'+μ')=ω(f,f'). Choose v linearly in f on a basis of W. The form on W is a pull-back from V', so its rank is no larger. ∎

**T4.** *Hypotheses.* A hidden state λ, independent of the choices; each answer ±1 depends only on λ, the local choice and local coins. Cell 1 is asked Q or P, cell 2 Q or b, with E(QQ)=1, E(PQ)=0, E(Qb)=α, E(Pb)=β. *Claim.* This is possible iff |α|+|β| ≤ 1; then E(PP)=1 is possible too.
*Proof.* Only if: by sign changes let α,β≥0. For each λ, with mean answers in [-1,1], b(Q+P)+Q₂(Q−P) ≤ 2. Averaging gives α+β+1 ≤ 2. If: use the linked pair q₁=q₂, p₁=p₂. To answer b, ask ±Q with chance |α|, ±P with chance |β|, otherwise toss a coin. ∎

**T5.** *n≥2 cells. A one-to-one map g sending every sharp balanced state (uniform on a translate of a maximal subspace with ω=0) to such a state is linear plus a constant and conserves ω.*
*Proof.* Let g(0)=0. If ω(x,y)=0, then {0,x,y,x+y} is the intersection of the maximal subspaces containing x and y, so g(x+y)=g(x)+g(y) and ω(gx,gy)=0. The same holds from every base point. So mixed second differences vanish in commuting directions, which leaves g=Ax+Σc_i q_i p_i; the directions q_i+q_j, p_i+p_j make all c_i equal, say c. Put l(x)=ω(Ax,c). Comparing base points z gives l(x)ω(z,y)+l(y)ω(z,x)=0 for all z, hence l=0. If c≠0, the image of A lies in c^⊥. For g to be onto it must equal c^⊥; but c^⊥ contains c, so g misses points. So c=0, and A keeps "ω=0", hence ω. ∎

**Known** (from memory, no search): restricted knowledge on bits and its link to stabiliser states (Spekkens; Gross), decisions on records there (Gottesman–Knill), the Bell bound (CHSH, Fine); T5 resembles Chow's theorem. Perhaps new: the rank bound with memory, the exact limit in T4, the use of T5 below.

## 3. Can a law that protects also decide?
Not unconditionally, in a one-to-one world of bits. By T5 a law protecting against *every* later use is additive on cells, and additive laws can't decide (C1). A partnerless bit g doesn't help: a sharp state has 2^n equally likely points; if g learned something, some value of g would leave fewer, but balanced knowledge leaves at least 2^n. So every deciding step can be misused. `ranks.py` shows it: from balanced supplies, consult R and R', then let R undo; q and h are both known. The two are compatible once consulted records are never undone. Here the waste flies away for ever: a condition on reach, not on the law. In quantum mechanics a controlled step acts back and always protects, but leads to sharp states outside the balanced set. So, with T4, unconditional protection *with* decisions seems to need more sharp states than bits offer (a guess).
