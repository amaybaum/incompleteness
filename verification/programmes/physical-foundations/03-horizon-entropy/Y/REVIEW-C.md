# Review of C (merging). Reviewed: REPORT 915fd2c6, PROOFS 34c16c82
**Verdict: main result stands. One claim about law 6's weights fails as stated; four sentences are too wide.** Own rewrite of law 6 (y2.py), controls green: one-to-one without repair, weights then all 1, energy and violations kept.

**Finding 10, law 6 as example of λ = 0 — holds narrower.** C computes the mean basin of a *whole shell* (1539/35). GR's P(i) needs the mean basin among survivors *showing i*. These differ. N=4, one energy unit, visible = energy at place 0: 44.71 if empty, 41.76 if full. So the ratio of the two weights is off by 0.934.
*Corrected:* "λ = 0 for law 6 if the whole ring is hidden and runs alone. If the visible part is some places of the ring, the mean basin depends on what they show."

**New: law 6 breaks the premise 'P depends on energy only'.** Visible = charge at place 0, zero energy: survivors with charge 0 have mean basin 73.8, with ±1 only 21.6, although charge costs no energy. A slope b_W exists only if visible weights depend on energy alone [X]. C should say so.

**Finding 12 — holds; stronger example exists.** Rate imbalance appears in law 6 itself: one energy unit, visible charge 0 ↔ 1: averaged flows 390.8 against 435.2. Add "on time average" to "two visible states: equality always holds". The 7-state example is right, and seven **is** minimal: a failure needs two reversed cycles of length ≥ 3 and unequal basins, so 3+3+1. (All maps up to 5 states: no failure.)

**Finding 5 — holds narrower.** Hypothesis missing in the report: Ng ≡ 0 mod M with g ≢ q. It fails when N and M share no factor (N=4, M=3). *Corrected:* "no such law heals all neutral starts on **every** size."

**Finding 2 — holds narrower.** M2 needs overwriting within a **fixed** time T. Its own near miss (time ~N/2) shows that slow overwriting escapes.

**Findings 1, 4, 8, 9, 11 — hold.** Finding 4 needs shift symmetry *and* conserved charge; for whole numbers it is only "a non-neutral ring can't be healed".

**Finding 6 — holds.** I rechecked the flow argument step by step; steps are in my Lean file. Full law with energy needs N even and has shift symmetry by two places only; the report omits this.

**Finding 7 — holds**, but energy there is a separate idle layer. By the seal ("energy acts") it is no member of the wanted class, only a counterexample to the sentence.

**Finding 3 — argued, not proved.** M3 proves that E′=E−J keeps violations. That this is *the* natural form is judgement. "All proved" in 2a should read "proved for the stated formal versions".

**De Sitter remark (10) — argued.** It needs λ to stay bounded as the region grows; the one example doesn't show this.

**Hidden constraint?** In law 6 it is open and declared. In the near miss, "register := own occupancy" was picked among possible labels because it fits; C says so. No smuggling.
