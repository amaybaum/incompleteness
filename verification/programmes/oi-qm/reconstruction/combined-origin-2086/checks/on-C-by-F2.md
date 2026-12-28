# Check of REPORT2 by C

**Verdict.** The machine works. T1 and T5 are correct. The conclusion "only if consulted records are never undone" is not proved as worded: two counterexamples below. I wrote my programs (`C/crit/`) from the prose before opening the author's code.

## 1. The machine

**Confirmed exactly**
- All 4, 16 and 64 data sequences of 1, 2 and 3 runs. For one run, all 2^18 hidden values too.
- Every letter is one-to-one, and the law is the same at every site.
- The proof for any number of runs is sound.
- The table of 14 q-readings equals my integer state-vector calculation (4 of 4).
- Form rank 0 at every tick; 2 with one fully known cell. Pulses dropped one at a time: 4 to 8 of 16 right.

**Nothing recorded**
- No R' (nothing records S's q): O=h for both j.
- No j-pulse: exactly the j=0 result. Say that the two cannot be told apart.

**What the start really supplies.** "None fully known" is true of the *cells* only. Each pulse also carries a decision bit g=0 and a five-letter word, both fully known. With g=1 at the start, the decision is reversed. Supplied per run: eight half-known cells, one known g (the other eight are idle), nine known instruction words, exact order, and **fair, independent partner bits**. That last item is the restriction itself: the machine preserves it but does not explain it, as the author's known-partner spy shows.

**Compared with my cross rule**

| | Cross rule | F2 machine |
|-|-|-|
| State per site | 5 bits | cell, tag, plus a pulse carrying a program |
| Control | positions and times of identical pulses | words on pulses, fixed tags |
| Apparatus | empty sites; mirror made by pulses | five tags put in by hand |
| h leaves and returns from outside | yes | no: h stays at S, concealed, then revealed |
| Protects against reading q and h | no | yes, for fair supplies |
| Matches quantum tables | no | yes, in this experiment |

The cross rule is the better *autonomous dynamics*, F2 the better realisation of *restricted knowledge*. Neither does both; both write the timing into the start.

## 2. The theorems

**T5: correct.** Every line holds. Two steps deserve a sentence more:
- *l=0:* one gets l(x)y = l(y)x for commuting x, y. If l(x)=1, choose y commuting with x, y ≠ 0, x. This needs n ≥ 2.
- *Last step:* over two elements, a one-to-one A keeping "ω=0" must keep ω.

*Exhaustive, two cells:* exactly 11,520 = 16·720 maps keep all 60 sharp balanced states; all are additive and conserve ω. For one cell all 24 maps also satisfy the claim, so only the proof needs n ≥ 2.

**T1: correct.** Every line holds. Two hypotheses should be explicit: g starts known, and W omits the memory cells entirely. In 250 random trials (three cells, one memory cell) the rank never rose; with the memory cell used again it rose in 114.

**Section 3, partnerless g.** Right for g starting *known*; an always-unknown partnerless bit is not covered.

## 3. "Compatible only if consulted records are never undone"

**Proved** (class: at least two bit cells, one-to-one maps, *every* sharp balanced start allowed, optional partnerless bits with known start): no deciding step keeps all balanced states balanced. T1 proves the proviso *sufficient*.

**Not proved:** that it is *necessary*. Counterexamples:
1. *Harmless undoing.* In the machine, let a pulse remove j from M after the consultation. All four data come out right and the form rank stays 0, because j was already known.
2. *Another way out.* When consulting, add a fair coin e to the cell's partner and never use e again. The author's attack then fails: q of S is known, h is not. The coin must stay lost, not the record.

**Suggested wording:** "In this class, no deciding law protects against every later use. Something must stay out of reach: the partner of the consulted record, or a coin that scrambles it." The same change is needed in "no one-to-one world of bits can drop this proviso": additive worlds need none.

Open question: can that loss be derived, for example from waste that cannot be overtaken?
