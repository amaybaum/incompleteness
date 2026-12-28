# F2: one physics, two observers

**Answer.** Yes. One uniform, local, finite, one-to-one law gives ordinary observers exact quantum tables, and gives another observer both complementary answers without trace. They differ only in what is known of their apparatus at the start. The protection is a conserved form plus a balanced start; OI supplies neither.
**Warning:** a local classical world satisfies R1–R6 *as worded in THEOREM.md*. A hypothesis seems missing there (section 4).

## Set-up
A *cell* has two bits (q,p). Question Q reads q, P reads p. *Knowledge* V: the linear functions of the cells whose values are certain; the rest is fair. Form: ω(z,z')=Σ(qp'+pq'). V is *balanced* if ω=0 on V. ρ = half the rank of ω on V, the number of *fully known cells*.
**Contact:** recorder q_R += q, back-action p += p_R. The P-contact swaps q and p. Both conserve ω.

## 1. The model (computed exactly, `rail.py`)
Ring of 6 sites. Carriers (occupied?,q,p) move one site per tick. Each site has a station (choice none/Q/P, q_R, p_R), which makes its contact if a carrier is present. Reversal checked.

Linked pair: q_A=q_S, p_A=p_S, otherwise fair. S passes two stations of observer F, then O. O' reads A.

|F's stations|O, O' ask the same: agree|ask differently: agree|F knows O' answer|
|---|---|---|---|
|absent|1|1/2|–|
|p_R fair|1/2|1/2|Q: 1, P: 1/2|
|p_R=0 known|**1**|1/2|**Q: 1, P: 1**|

Rows 1 and 2 equal the quantum tables (separate state-vector calculation). Row 3 is impossible for quantum bits: a pair perfect in both questions tells nobody else anything.

*Any size:* with Q- and P-contacts only, all readings agree with n quantum bits, because Z-type and X-type products transform separately, without signs. **Proved on paper.**

*Objection:* F was given special knowledge. Under this law it must be (T1).

## 2. What protects the restriction
**T1 (all further apparatus). Proved on paper.** Any number of cells, starting knowledge V. Allowed: all ω-conserving linear steps plus constants, chosen by programme bits or by the q of written memory cells, whose p is never used again. Then at every time, given all memory, at most ρ(V) of the remaining cells are fully known. A balanced V stays balanced for ever.
*Proof.* Within one branch of choices the law is one fixed ω-conserving map. A known function of the rest is f = v + (sum of memory q's), v in V. Memory q's have ω=0 with each other and with the rest. So ω(f,f')=ω(v,v'), and the rank cannot grow. ∎

- F can't be *made* from balanced beginnings. F's excess is a stock that never grows.
- Knowing both answers of a linked pair without trace needs **exactly two** fully known cells (all four bits known, rank 4; the model attains it).
- If the whole starts fair and an observer has only the q's of their memory at one date, their knowledge is balanced.

**Just outside, two examples.**
- *Start:* a recorder with known p_R, or a helper holding a copy of p_R.
- *Law:* one copy without back-action (q_R += q only), itself local and one-to-one. Record q, copy the record this way, undo the contact, read p. Both are known, from balanced beginnings.

**T2 (which pair laws protect). Computed exactly (`sym.py`).** Of the 16! one-to-one laws on two cells, exactly 11,520 map the 60 sharp pair states to themselves: the ω-conserving linear maps plus constants. The fraction is 5.5·10⁻¹⁰. OI alone does not protect.

**Verdict.** Law *and* start protect. Reach matters only through helpers.

**Relation to CI.** V is balanced iff no conserving steps ever produce a fully known cell or a sharp cell linked to another. (If ω(v,w)=1, some conserving map sends v to q_1, w to p_1+q_2.) So **R2, required after every contact, is the protection**; the hidden tag that breaks it is F's helper. CI and W alone don't protect: the world where everything is readable satisfies both.

**The programme's own rule (conservation proved; checked for sides 3–5).** The XOR wave conserves ω with q=current, p=previous slot, so T1 holds for it when readings act back on the previous slot.
- In the side-5 return experiment, j at tick 2 and h at tick 3 on *one* site are complementary. An ordinary reading of j leaves h+(fair bit) there; a reader without back-action sees both. The other site still shows h.
- "Both slots readable" (CONE.md) describes an F-type observer.

## 3. Strong links in a local classical whole
**T3. R4 statistics are possible, with no loophole. Proved.** One contact from p=0, q_R=0 gives E(QQ)=E(PP)=1; separate cells give E(QQ)+E(PP) ≤ 1. No Bell value exceeds 2. R4 presupposes the cell's restriction; Bell's bound does not.

**T4 (sharp limit). Proved.** Take such a pair, free choices, no signal in time. Add to *one* cell a question b=αQ+βP. A local classical whole can supply it iff |α|+|β| ≤ 1, that is, iff b is a random choice among ±Q, ±P and noise. *Proof:* {Q,P} against {Q,b} gives a Bell value 1+|α|+|β| after sign changes; the random choice gives the converse. Example: (3Q+4P)/5 gives **12/5**.

So R4 is harmless, but *one sharp question between two complementary ones* is fatal. A local one-to-one whole then needs a signal in time, choices tied to the hidden state, or selected runs.

## 4. A challenge to the reconstruction as summarised
Give the cell three questions Q, P, R=q+p; K is the octahedron. R1–R6 hold (R2 and the contact checked on all 60 sharp pair states; R5 with others exactly 1/2; R6 because single-cell readings fix every state). CI, W and records hold too.

Yet it isn't quantum. For three cells with equal q's and p's summing to 0, the product PPP·PRR·RPR·RRP is +1; quantum mechanics gives −1. Renaming answers can't help: each appears twice.

So THEOREM.md and Claim U need a further hypothesis. **My guess:** every conceivable yes/no question on K may be asked, also of linked cells. Two opposite face questions of the octahedron would then have chance **−1/2** on the linked pair, which excludes this world. If so, that hypothesis rules out the classical whole and needs a physical reason. I did not read ACCOUNT.md; someone must compare the exact words.

## 5. Is F stable?
- *Unprotected:* if each known cell is swapped for a fair one with chance η per tick, the expected stock is ρ₀(1−η)^t.
- *Protected:* F can survive. One fully known cell stored in seven, with six ordinary ready cells, survives any damage to one cell (28 of 28, `code.py`). At 1% damage per cell, failure is at most 0.0021 per round, with perfect checks.
- *Selection* of long-lived observers makes F dearer (an ordinary record needs three cells) but doesn't exclude them. T1 does: they never form.
- *Test:* name the partner's answer to a random question, Q or P. Without stock the chance is at most 3/4; F always succeeds.

## Status and objections
- Derived from OI: nothing. Extra premises: ω is conserved; the start is balanced; memory is only q.
- ω may secretly assume the result: it writes complementarity into the law. But the XOR wave has it without that aim.

**Rejected on paper:** a ring without the "occupied" bit (empty carriers write into stations); three questions on bits as an exact quantum model. No Lean.
