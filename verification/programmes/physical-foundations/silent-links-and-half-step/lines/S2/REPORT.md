# S2: secrets spread over the whole world

**First return, kept as it came.** Review [`../../review/OA`](../../review/OA/REPORT.md) (E8, E9) narrows two sentences: a team learns nothing if it holds *fewer than the stated number of places*, which is less than "not nearly the whole world"; and T1 holds for uses at different places in one tick.

**Fixed before computing.** *Proposition:* every answer is a parity of cells all over the world, and every act changes cells. Then a team that lacks enough cells sees frequencies independent of every far act. *Smallest example sought:* two pairs, one tick, both S = 4, one rule for all sites. *Smallest counterexample sought:* a few uses whose secrets cancel, or an old note.

## 1. Answer
**Yes for pairs asked in the same tick, with a precise limit. Later asks need a different, stronger device. The silence is explained; the correlation isn't.**
- An explicit deterministic law gives S1 = S2 = 4 in every run. Settings come from cells. Teams with full knowledge and control of k cells and q uses in one tick stay exactly silent if k + q is below a number d. On a ring of 29 sites d = 12. [Lean for the theorem, finite for d]
- So a restriction can follow from "the team isn't nearly the whole world". Nobody is forbidden to act anywhere.
- **What breaks it:** an autonomous finite world has finitely many unknown digits. After more uses than unknown digits, silence is impossible [Lean]. On a ring of 5 sites B then reads A's setting every time.
- **The main obstacle is time.** If A asks first and B later, a note of A's answer can arrive before B asks. From then on no far cell may influence B's answer [Lean]. A plain spread parity is influenced by every cell, so it fails.
- **Late pairs, exact limit** [Lean]: if all places could be read and reset by inhabitants, late pairs have S ≤ 2 or somebody signals. Spreading by an error-correcting code escapes for small teams. That is a hidden, protected memory of the whole world, written in by us.

## 2. The law (`check.py`, ring of p sites, p prime)
Each site has: two dust digits g, h with their previous values; a mark (empty, left half, right half); an address symbol (0, 1, end, none).
- **Dust**, reach one site, reversible: new h = old h + left h + right h + g·h; new g = old g + left g + right g + h (sums mod 2).
- **Secret of place s:** R(s) = sum of h over all z with z − s a square mod p, 0 included.
- **Partner:** each half reads the address digits beside it up to the end mark. Two halves are linked if they point at each other.
- **Answers:** a left half shows R at its place. A linked right half shows the partner's R plus y·x. An unlinked one shows R at its own place. The settings x, y are the g digits at the halves.
- **Start:** all dust digits independent and fair. Marks and addresses are laid down. The law keeps this start law, since it is one-to-one.

The term y·x needn't be a separate interaction. "The same parity, with or without A's own cell" gives it, with that cell as A's setting [Lean]. Then A's setting is an ordinary change of A's own cell.
One start, 20,000 ticks on 101 sites: S = 4 for both pairs. B's four digits deviate by at most 0.0074 from 1/16, within noise. [finite]

## 3. Theorems
**T1. Embedded team** [Lean `silent`, `team`, `embedded`]. U
Hypotheses: cells outside a set K are independent and fair at that tick; the team knows and chooses all of K; it makes q uses; its plan may depend on earlier answers; anyone may flip any cells or add far settings to answers, in a way that doesn't depend on the unknown cells. Every non-empty combination of uses, counted with the cells left in it, has size at least d.
*If |K| + q < d, each list of answers occurs for exactly the share 2^(−q) of the unknown contents, whatever anybody does.*
**Converse** [Lean `leak`]: a combination of uses that cancels all unknown cells shows the combined shift in every run. So the threshold is exact once a team holds the cells of the shortest combination.

| Ring | 13 | 29 | 37 | 101 |
|---|---|---|---|---|
| d [finite] | 6 | 12 | 12 | 10 to 44 |
| cells to hold for 1, 2, 3 uses in one tick | 7, 6, 3 | 15, 14, 9 | – | 51, 50, 41 |

**T2. Unfair cells** [Lean `bias`]. Independent cells with mean sign ε: a combination with n unknown cells has mean sign ε^n. With ε = 0.9 and 51 cells that is 0.0046. The sum of ε^(2n) over all combinations bounds the squared signal [memory: Vazirani's lemma].
**T3. Neighbouring ticks** [proof; finite for 5 sites]. Over three ticks a combination has mean sign 0 or ±2^(−n), n = unknown cells left in its latest part. If the latest parts cancel, use T1. Reason: the new secret contains a sum of n separate products g·h of fair digits.
**T4. Uses are limited** [Lean `used_up`]. For dust that runs by itself: if the unknown contents number fewer than 2^m, some choice of m far settings changes the frequencies of m answers. Here m is at most 4p + 1. Ring of 5: all secrets were known after about 20 uses with y = 0. Then B read A's setting in every case, when it came from an independent source. [finite]
**T5. Unbounded line** [proof; flips checked in 240 cases; Lean `flip_hides` for the last step]. The secret uses fixed weights within range e of the left half, both ends included; independent fair start. *Two links used at common ticks give fair, independent secrets for any number of ticks, also given everything in the ordinary past of any place that A's ordinary news hasn't reached, if e exceeds distance plus waiting time.* The number and equipment of the readers don't matter.
Reason: dust from beyond the range flips the new secret with certainty. No earlier secret and no reader's past has met it. Limits: no team may reset dust beyond both ends (two walls would close the region, then T4 applies). A finite range e is a finite speed, so S ≤ 2 beyond it.
**T6. Old note** [Lean `note`]. Someone holds a note that predicts B's answer with error share δ. An act elsewhere changes neither the note nor any joint frequency of note and answer. *Then this act changes B's answer in at most 2δ of the runs.*
**T7. Late pairs** [Lean `late_pairs`]. After A's ask let the world be M and W. M can be collected at a place A's ordinary news hasn't reached. Resetting W to fixed contents moves each correlation by at most η, all steps of the resetting together. The contents of M depend on x by at most ε in total. *Then S ≤ 2 + 4η + ε.* In two or more dimensions M can be chosen as the part near the straight path between the two asks, W as all the rest: each part of W lies outside the past of some place where both records meet [proof].
**T8. Links with finite memory fail** [Lean `same_secret` for the core]. Suppose the secret is found by scanning a line or ring of dust with a fixed finite memory. *Then a team can fill its own region so that two places have the same secret, whatever the rest contains.* Two uses there show x1y1 + x2y2. A bigger world doesn't help. So such a law must count distances without bound.
**T9. One general reason for silence** [Lean `act_permutes`]. If a far act maps the unknown contents one-to-one onto themselves and these are evenly spread, it changes no frequency.

## 4. Mechanisms

| Mechanism | What is silent | Who breaks it, and how the preparation is obtained | Verdict |
|---|---|---|---|
| 1. Plain parity of the world | one pair | two pairs at one tick: b1 + b2 = x1y1 + x2y2; no preparation needed | dead |
| 2. Scan with finite memory | one pair | team repeats a pattern in its own region (T8) | dead |
| 3. Place weights, linear dust | all uses in one tick (T1) | four uses at (s, t±k), (s±k, t) cancel exactly for k = 1, 2, 4, 8; nothing to know | dead |
| 4. **Place weights, dust with g·h** (section 2) | same tick exactly; three ticks up to 2^(−n) | a team holding d − q cells; or more uses than unknown digits | **survives below these limits** |
| 5. Same on an unbounded line (T5) | two links, all ticks | walls beyond both ends; pairs farther apart than e have S ≤ 2 | survives, but has a finite speed |
| 6. Partner found by matching brackets | as 4 | C puts a bracket between the halves; a team with both halves sees the pair break | dead; mutual addresses repair it |
| 7. A's half keeps answer and setting for later | B alone | A rewrites its own half to a known value | dead |
| 8. World parity kept for a later ask | B before the note arrives | C flips one far cell after the note (T6) | dead |
| 9. World register in an error-correcting code | asks outside the reader's past, all orders up to 3 per side (30,465 cases) | a team reading or resetting too many cells within one tick | survives as an abstract model, not built as a site law |

**Other attacks on mechanism 4.**
- *Same link asked twice:* a fresh secret each tick, so no signal. Asking again doesn't repeat the answer; only the note does.
- *C changes a far cell:* this can flip B's answer in that run. B's frequencies and B–C correlations stay the same. A's answer flips too, so a + b keeps its value. It isn't a signal unless B could predict the answer (T6).
- *Quiet world:* a team must hold at least d − q cells at that tick. Dust moves in from outside, so a cleared region doesn't stay clear by itself.
- *Comparing halves:* the law offers no contact that shows both "same x?" and "same p?". So the limit 2 + 2/√N of #2125 isn't met, but joint tests as in quantum theory are missing. That is a gap, not a success.
- *Sorting by records, typical start:* T1 covers any fixed contents of K. Old answers from other ticks are covered by T3 for three ticks and by T5. For 14 ticks on 13 sites, two and three uses show no mean sign above noise 0.02 [numerical]. A proof for long times on a ring is open, and T4 shows that it must fail in the end.
- *Irreversible dust:* it lowers the number of unknown digits and doesn't keep the fair start; not pursued.

## 5. Mechanism 9 in short
The first ask, from either side, draws a fresh world secret r, answers r and stores (who, r, setting). Further asks by the same side get coins. The other side's ask gets r + x·y and clears the store. With a seven-cell code, two readers learn nothing, one reset does nothing, three readers can learn [finite]. Codes with a fixed share of the world for both limits exist [memory: random linear codes]. It also needs new random shares every tick, or readers collect them one after another.
This doesn't contradict T7. Resetting all of W takes nearly the whole world within one tick. So T7 marks the exact boundary: complete inhabitants of all places, or teams below a fixed share.

## 6. What is derived and what is written in
- **Derived:** no team lacking enough cells can know the secret or use its flips; evenness of a parity from many uncertain cells; the fair start is kept by the dust.
- **Written in:** both halves show the *same* secret; B's answer is that secret with or without A's cell; mutual addresses; place weights; the common tick; an independent start. The register of mechanism 9 is entirely written in.
- **Not selected:** S = 4 here. Added noise gives 2.83 or the control table 1, 1, 1, ½ just as silently. Nothing prefers quantum values.
- **Fine-tuning?** Partly. The act enters only as an addition to the secret. Among all rules (x, secret with m values) → answer, the share C(2m, m)/4^m is silent, about 1/√(πm) [proof]. T9 is a reason for this balance if the far act is one-to-one on the unknown cells. The law of section 2 has that form. Why nature should have it isn't explained.

## 7. Strongest objection to my own result
The delocalised secret works only for simultaneous asks. Real pairs are asked at any delay. For delays the world must keep a memory that every inhabitant neither reads nor damages. Mechanism 9 does this only as a hidden device with its own code, repairs and fresh randomness. That is secrecy by construction in new clothes. Also, the threshold concerns *teams*. Nothing in the law prevents a very large team; it is only expensive.

**Smallest missing assumption:** *no team can read or reset more than a fixed share of the world's cells within one tick, and the law itself keeps a pair's secret in a form that survives smaller damage.* The first half is plausible for embedded observers. The second is new physics.

## 8. Recommendation for depth
1. **Exact proposition.** *A site law with finitely many values, whose links read the whole world, can keep, repair and refresh pair secrets so that late pairs have S > 2 and every team below a fixed share stays silent, for any number of uses.* The opposite: the supply of fresh digits (T4) runs out in every closed finite world, with a bound on S × uses per unknown digit.
2. **Stopping rule.** Stop with a working law for two pairs and three readers, or with such a bound. Stop also if the only solution is a written-in register for each pair.
3. **For the exclusion line:** use T7. It needs neither definite digits nor comparisons of pairs. Its open point is whether "every place can be reset" is a fair demand.

**Files.** `Spread.lean` (T1, T2, T4, T5 last step, T6, T8 core, T9) and `Late.lean` (T7): no gaps, standard axioms. `check.py` with `check.log`; `dist.cpp` for d up to 101 sites.
