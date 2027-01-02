# Line S, second stage: loss or export, the conjecture, and world Z with a reader inside

*Tags as in the first report. World Z: contact K leaves (qᵢ, pⱼ) on both carriers; qⱼ and pᵢ are gone.*

## A. Loss or export? Export protects only where nobody can reach
**Answer.** A one-to-one law can replace the loss in Z by export, at S = 4, if (a) every contact gets a **fresh cell** and (b) that cell **never again meets ordinary matter the inhabitants control**. Condition (b) is the ban on used digits, moved to the cell. Stations prepared in advance can defeat it, but only for the experiments they surround.
1. **A sector that never influences ordinary matter can't take anything away** [Lean `untouched_means_no_loss`]. Assumed: finitely many ordinary contents, and a joint law that is one-to-one *and onto* (every state has a predecessor). For a finite second sector one-to-one is enough; for an endless one it isn't [Lean, audit]. Endless space: Garden-of-Eden theorem [memory]. Something must come in. It needn't be empty; unknown noise will do.
2. **Noise is enough** [Lean, critic's `k_one_to_one`, `sink_ok`; own check finite]. Source (q,p), target (q',p'), cell e → source (q,e), target (q'+q, p'), cell p. One-to-one. Whatever e is, the mark is copied exactly onto a blank of known mark, repeatably, and S = 4. For everybody who can't touch the cells this obeys the one-bit condition of the first report, so it is silent for every finite plan. Who has note and cell knows A's setting for certain.
3. **What is exported can be caught** [Lean `caught`]. Let the contact be one-to-one on (ordinary matter) × (flying thing), both with finitely many contents. If two ordinary contents end alike, some row of ordinary stations on the path shows their difference; at most (contents of the flying thing − 1) are needed [proof; 20,000 random laws, sample]. *Conditions:* what first came in is known and the same in both cases; station contents are known and can be read completely; the waste enters a station's contact as the incoming thing did; free path. The row may differ for q = 0 and q = 1, so one row gives some message, not always a certain one. For several directions a tree of stations [proof in outline].
4. **Two examples where one station suffices, even with unknown contents** [finite]: the noise cell, and Z with empties: i' = (qᵢ, pⱼ+e₂), j' = (qᵢ+e₁, pⱼ), and (qⱼ,pᵢ) flies off.

**What this means.** Waste that leaves at top speed can't be overtaken, only awaited. Pairs measured without stations keep S = 4 and silence for ever. So this world isn't silent for *every* plan, yet no inhabitant without a catcher notices. A station d cells away helps B only if out and back is shorter than the way from A.
**Ways out** for known contents that we found: endless contents (L's past layer, a stack; opposite control), or cells really out of reach. I haven't compared this with #2147/#2148.

## B. The conjecture
**Theorem for known instruments** [Lean `one_of_two_shows`; rest proof]. Any finite contents, any one-to-one contact K that copies the mark, no linearity. Instruments of *every* known content must be at hand, usable in either role, before any test. If some test tells two contents of a half apart, then after one contact with an instrument of known content a test of *one of the two carriers alone* still does. Both carriers hold the mark. So the other one is the note. Hence q is noted and p is read: a message from one half. Check: 48,696 cases with 4 to 10 contents, none lost; lossy control 2,873 of 50,200 lost [random sample].
**Consequence: S = 4 is excluded** in such worlds, if all matter is in reach and a half's content is fixed by its two answers. Instruments of known content needn't be supplied: they are halves that *nobody at B has touched*, whose partners were asked and whose notes have arrived [proof].
**Also S > 4 − 2/(4k+1),** if the test needs k such instruments and shows both answers for either q [proof, critic]. An instrument sorted by A's setting and answer is wrong with chance at most d/(1 − d/2), d = 4 − S. So all k are right with chance above 1/2, and a wrong guess can't outweigh a right one. If errors are equally frequent for all settings and answers, S > 4 − 2/k suffices.
**Earliest step that fails for smaller S:** *known*. With an unknown instrument the difference is still there for each of its contents, but which test shows it depends on that content, and the signs may cancel in the mean. Twins (two instruments of equal unknown content) repair this (`twins`, first report). Whether every such world can make twins, or can purify partly known halves, I couldn't prove. Two-bit carriers: decided, always a message. Larger contents with 2 < S < 4: open. No counterexample found.

## C. Join with line O
**Which abilities exist inside?**

| Ability | Z | Z with T | Law L\* |
|---|---|---|---|
| late choice by a mark | no: H must be done from outside | yes | no: who stands left is chosen outside |
| joint record of question and answer | answer only | yes, used for any function | answer only |
| reuse | yes | yes | yes; each decision costs a fresh carrier |
| copying | yes | yes | needs a plain copy of used values (harmless only if the copy counts as spent) |
| undoing | no | no | no |
| adaptive plans | only from outside | yes | only from outside |

Z alone only moves old bits about, so it can't compute [proof]. **T(c,i):** if the mark of c is 1, q and p of i change places; c's hidden bit is set to 0. With constants this gives every function. Z with T stays silent for every finite plan [Lean `World2.lean, one_bit`; 71,025 comparisons, finite]. If T spares c's hidden bit, B gets a certain message [finite].
**One history** (`stage2.py`; all settings and all 32,768 starts in `../recheck.py`): a diary mark is read and copied. A mark decides B's question; the answer goes to a note; the question stays on its carrier. Both are copied. Two later contacts compute "question AND answer". That bit chooses B's question to a second pair. The diary is read and copied again, unchanged. S = 4 for the first pair; the second has the right answers too.

**Is one contact responsible for copying, disturbance and protection? Yes, in this sense:** K copies q and overwrites p in one act. Overwriting *is* the disturbance and *is* the protection (one bit of a carrier goes on, not two). But they are two clauses. Leave out the second and copying remains, S = 4 remains, and the message comes back. In one-to-one laws with all matter in reach the second clause isn't possible at all.
**Put in separately:** the link and its twist (all of S > 2); the unknown r of each pair; the unreadable state of the link; the turn H; the one-bit condition once more in T; motion and timing.
**So** protection and plain records have one source in Z. The ability that exceeds the ordinary limit has another.

**Files.** `Export.lean` (Mathlib), `World2.lean` (core), `stage2.py`, `check.py`, `check.log`.
