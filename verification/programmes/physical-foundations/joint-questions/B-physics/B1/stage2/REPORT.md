# Living with the mark (B1, stage 2)

*Mark:* what the hidden contents of a body show about the question by which it was prepared. Like bodies, odd sign, three questions throughout. Tags as in the common brief.

## Answer
1. **Exact trade-off** [Lean `mark_trade`]. ε: average error of the three comparisons for bodies prepared by X, Y or Z with random sign (error: the comparison contradicts the two prepared signs). Ω: overlap of the contents after the three questions (0: a complete look always names an unused question; 1: the contents show nothing). Two like bodies are prepared independently and the contact depends on their contents. Then

   **Ω² ≤ 6ε.**

   Best possible: a small law reaches it at Ω = 0, ¼, ½, 1 [finite]. If the contents show nothing, comparisons are wrong in at least **1 run in 6**.
2. **Whoever reads the mark makes a message** [Lean `mark_message`, `look_message`]. A far act prepares the body by X, Y or Z. A near reader names an unused question, wrongly with chance only ⅓ − δ. Then for some two far choices one of his answers changes its chance by at least **3δ/2**. A complete look gives at least (1 − Ω)/2 ≥ (1 − √(6ε))/2: with exact comparisons ½. If a far act can prepare these bodies in all three ways, silence forbids every contact in the near reader's reach that names an unused question better than guessing. (1 − √(6ε))/2 is for a reader with full access to all contents the comparison uses; no inhabitant need have it.
3. **A deterministic law with exact odd sign and an unread mark, for a reason beyond a list of contacts: yes.** Pilot waves are the best-known deterministic example, not the only kind. Their wave law, on all bodies together, is the quantum one, put in whole. What they add is a reason for unread marks: linearity and evenly spread lumps. For linked bodies the mark belongs to the pair wave and the far lump, not to the near body, and the theorem for separate bodies doesn't apply. Why the lumps are evenly spread: `stage3`.

## Shared surroundings
- A background evades the bound if it makes the two bodies opposite partners: then the odd sign is exact and no mark exists anywhere (example by the opponent BX: one fair bit c; one body holds settled x, y, z with product c, the other with product −c) [finite, BX]. The bound holds if the bodies are alike for each value of the background [Lean `background`]. Prearranged partners are needed: in a stock of n unmarked bodies, any two of which may be compared, the three errors sum on average to at least 1/3 for n = 3, rising towards 1/2 [proof; finite to 12, BX]. So *free choice of partner* does much of the work of independence, and an inhabitant can test it.
- A background can also hide an existing mark from whoever sees one body alone (overlap 1 without the background digit, 0 with it). But comparing with n of one's own X-bodies lowers the overlap to ¾, ⅜, 3/32, 3/512 for n = 1, 2, 4, 8 [finite].
- With no independence at all only this is left: the joint states after like preparations X+X+, Y+Y+ and Z+Z+ (signs fixed) overlap at most by the sum of the errors [Lean `joint_mark`]. That isn't a mark of the question when signs are random.

## Destruction
**Explicit law with six contents:** last question and answer. Another question is answered by a fresh digit and overwrites the content; a comparison uses both bodies up. All 36 pairs get the right odd chances [finite]. It is the ledger for single bodies, written by hand, without a link (S ≤ 2).

Destruction isn't enough: one reading before the loss already gives the message. **What must be missing:** for these contents a contact shows nothing of a far choice exactly when its chance is linear in (x, y, z) [Lean `silent_iff_linear`]. The simplest forbidden one is "do these two hold the same question?" In this law neither the 48 relabellings nor reversibility alone forbids it [finite]; a kick after the reading comes too late. Combinations, and reciprocity between paired quantities, weren't tested. Capacity and silence do forbid it, but they describe what is found, not why.

## Waves with a background
A simple change that stops noiseless amplifying is an unknown wave of energy ν per way in *every* channel, also in the partner's empty one.

| ν | error ε | least ε by Ω²/6 | unused question named wrongly: complete look / through an amplifier (guess: 0.333) |
|---|---|---|---|
| 0.05 | 0.09 | 0.000 | 0.003 / 0.035 |
| 0.10 | 0.16 | 0.002 | 0.03 / 0.13 |
| 0.25 | 0.31 | 0.04 | 0.17 / 0.26 |
| 0.50 | 0.41 | 0.10 | 0.26 / 0.31 |

[sample; ε = ½ is guessing]. By the time the reading is stopped, the comparisons are nearly useless. This doesn't rescue the wave route, and it does nothing about the divided body (opponent, BX).

**Second formula** [Lean `singles`]. If two bodies each have means (u, u, u) after somebody has read all three singles, and each comparison misses the product by at most 2e, then **3u² ≤ 1 + 6e**. Exact comparisons: u ≤ 1/√3. The sum rule must hold for bodies sorted by such a reading.

**What an inhabitant can count:** wrong comparisons (ε), and how often an uninformed friend names the used question as unused (η). If 3η > √(6ε), the contents show more than the friend finds.

## A wave that steers one indivisible lump
A splitter divides the wave; the lump goes with one part; the answer is where the lump is. Its place inside the wave is the hidden digit. A known kind of theory (de Broglie, Bohm) [memory]; counts here are exact toys (`lump.py`).

| | Waves in ordinary space, one per body | One wave for the pair |
|---|---|---|
| divided body | cured: always exactly one answer [finite] | cured |
| amplification | **not cured.** The mixing that makes comparisons also gives a partner a copy of the wave, and the partner has its own lump. Two copies per question: naming error 1/12 instead of 1/3; five: 1/768 [finite, ideal copies] | cured: waves only add, so a⊗b can't arise from a and b by contact |
| comparisons, separate preparations | exact, odd, by mixing | exact, odd |
| after swapping, against far answers | with exact far agreement in X, Y, Z: at least one of three comparisons wrong whenever the two far triples have equal product [finite; BX: total error ≥ ½]. XX and ZZ alone fit | fit, by the rules of the pair wave [memory] |
| S | ≤ 2 (local contents) | 14/5 with flat directions [finite]; 2√2 [memory] |
| silence | nothing to hide | only while the lump's place is unknown. Known place: the far choice changes B's chance from ½ to 0 [finite] |
| single runs | – | who was asked first matters in 9 of 20 [finite] |

**Who carries the mark?** The wave. The lump's place carries none.
**Can a contact read it?** With the place unknown and evenly spread, each answer has a chance linear in (x, y, z), so bodies with equal averages can't be told apart. Devices made of waves and lumps stay linear [proof for linear waves]. With the place known, the same X-question reads the mark: "+" in ½, 0, 0 of the cases after X, Y, Z [finite]. So the ignorance isn't a decoration; it holds up silence.

**The dilemma.** Comparisons need the product of two waves. Either it is made on the spot by mixing, then my law also copies (that *every* such mixing law copies is a conjecture), or the wave lives on pairs from the start, then product structure and far link are put in together.

**Records whose kick is lost.** They cure reciprocity (BX: a record-controlled contact stays linear for each record value; a look at a record must also renew its p or use it up). Here they have another task: the empty part of the wave must never meet the lump again. In ordinary space it stays where it is, and can steer another lump if lumps feel foreign waves. With one wave for all bodies, many displaced record lumps keep the parts apart [memory]. The loss is supplied in both cases.

| Derived | Put in |
|---|---|
| one answer per body; unread mark, *given* linear waves and even spread; odd sign from anticommuting reflections; 14/5 given the pair wave | linear waves; wave on pairs; lumps as the only records; the even spread; far steering at once; lost kicks |

## Outside, inside
| | Outside | Inside | Proved step | Supplied |
|---|---|---|---|---|
| Ω² ≤ 6ε | a mark exists | ε is countable, Ω isn't | ε bounds Ω | independence |
| 3δ/2 | – | both sides countable | reading gives a message | a far act preparing in three ways |
| linear chances | contents | answers | both ways, six contents | the contents |
| lumps | wave and place | lumps only | unread while the place is unknown | see above |

The formulas hold for every reader; longer use and more than two bodies weren't examined.

## What remains
Why should the lumps be evenly spread, and why should the wave live on pairs? The first looks like a question about equilibrium, the second is the far link itself. A mark with no effect needs contacts that feel contents only on average. I have no law in which that is a consequence of something else.

*Reproduce:* `check.sh` (`s2.py`, `lump.py`, `Mark.lean`), log `check.log`.
