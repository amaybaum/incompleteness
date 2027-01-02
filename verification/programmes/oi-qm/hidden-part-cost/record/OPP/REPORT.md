# OPP, task 1: attack on the linked pair
**In short.**
1. **What an observer knows about the shared digits is exactly the ceiling of what he can receive:** bits received per run <= bits known per run (PROVED, reached). Knowing everything, a noise-free signal exists in at least a share (S-2)/2 of the runs: 0.414 quantum, 1 for the stronger rule. Both sharp.
2. **"No signals" isn't given by the link. It needs four bans by hand** (section 2). In my explicit world three simple acts of the receiver signal with chance 1, 1 and 1/2.
3. **The link hands observers the non-linear contact.** If a record's digit may serve as a setting, ONE use of a link opens the record with chance 1 (ALL CASES) once the two ends meet again. Cure: the exception of last round (each setting digit is first copied onto a new cell that never returns).
4. **This does not separate the quantum rule from the stronger rule**, in this digit model. The quantum numbers only make it rarer.
5. **OI's premises don't separate them either**; the paper says so itself. One condition it lists as open would (section 4).

## 1. Knowledge against signals
World: hidden digits z, definite answers A(z,a,b), B(z,a,b); z doesn't depend on the settings; no signals if z is distributed as usual. "Signal of strength s" = difference of the chances of a result between two settings of the other side (1 = noise-free).

**(a) Complete knowledge, PROVED.** A z whose answers don't depend on the other side gives S(z) = 2 or -2; any z gives S(z) <= 4. So chance(z non-local) >= (S-2)/2. In a non-local z at least one end, for one own question, gets a noise-free signal.
- *Least:* (S-2)/2. Reached: with chance (S-2)/2 the pair follows the stronger rule with only B's end reacting, else the ordinary rule. This is Pironio's 0.4142 (what must travel on average), read from the other side.
- *Most:* 1, for any S, even S <= 2: a masked influence need not show up in S.
- Check: ALL 256 tables: 16 local, all with S = 2 or -2; all 32 with S = 4 or -4 are non-local.
- *No lasting gap between the rules:* with n questions per side the same argument (chained test) gives, for quantum numbers, at least 1 - 2n sin²(π/4n): 0.41, 0.60, 0.70, 0.88, 0.96 for n = 2, 3, 4, 10, 30. It tends to 1, the stronger rule's value.

**(b) z known with chance e, otherwise nothing** (same as a guess among N equally likely z, right with chance g: e = (gN-1)/(N-1)). In a revealed non-local z the strength is e (`admixture_sig` in BELL/PostQM.lean, Lean). So the average strength, best question, both ends added, is **at least e(S-2)/2**, and at most e per end. PROVED, both reached. For one mask digit: e = 2g-1.

**(c) k bits known, of any kind. PROVED:** with K what the receiver knows, b the sender's random setting, Y the receiver's result (his own question fixed):
 I(b;Y|K) = I(b;Y,K) <= I(b;Y) + I(b;K|Y) = 0 + I(b;K|Y) <= I(z;K) = k.
 (First step: b is chosen independently of K. Then: no signal without K. Last: K depends only on z.) The same proof covers any number of pairs and settings together. So strength s obeys 1 - h((1+s)/2) <= k, h = entropy of a yes/no digit; hence s <= sqrt(2 ln2 k). Reached for every k <= 1 by one mask digit: B shows m + ab, m known with chance (1+s)/2.
- *Least:* 0. He may know digits that don't matter. No formula in k and S alone can give more.
- Check: 4,000 random no-signal worlds with random partial knowledge: 0 exceptions, largest ratio 1.0 (CALCULATED).
- **So the shared digits work like a one-time pad.** Consequence: every run needs new unknown digits. At least (S-2)/8 bit per run follows from (c) and (a) (crude: one of four end/question cases has that share).

## 2. Ways to the knowledge
Explicit world (q=2, by hand). Link contact: x_B += x_a·x_b, kicks p_a += x_b·p_B, p_b += x_a·p_B. The pair starts as x_A = x_B = m, m unknown, made by an ordinary copy. Settings are cells. Normal use: S = 4, all single chances 1/2; without the link S = 2 (ALL CASES).

| What B does | strength of A's signal to B |
|---|---|
| normal use, once | 0 |
| asks the same pair twice (b=0, then b=1) | **1** |
| shows his digit first, then uses the link | **1** |
| shows p_B first, uses a setting cell with known p | **1/2** (the kick of the link carries A's setting) |
| the same, settings covered by new cells | 0 |
| asks twice, settings covered | **1** |

All rows ALL CASES. The others by argument:
- *Old results are the key.* In a one-way link the far answer IS m. Once A's result reaches B, m is known; if m serves again (returning digits), B receives everything.
- *A helper sent along* with a copy of m: strength 1. *Looking at the link's cells:* a link that carries a when used shows a.
- *Cutting a link:* safe only if nobody can tell beforehand; it turns S into 2. *Joining links:* not calculated.

**Must be forbidden by hand:** (i) a second question to the same end; (ii) any contact with the pair before the question that leaves the link alive; (iii) a second use of m, or m within reach; (iv) settings that aren't covered.
(i)+(ii) = "the link dies at the first touch". In a reversible world the mark "dead" is itself a cell. Whoever resets it has the link back. So this mark, too, must go where nobody returns: the same supply as in the last two rounds.

**Is "no signal" the earlier limit in other clothes?** One way yes, the other way no.
- *No signal and S > 2 give a limit (PROVED; known type of argument, Fine).* If B could read both his answers from one pair, their joint chances wouldn't depend on a, and S <= E|B0+B1| + E|B0-B1| = 2. With errors e0, e1 in the two readings: **e0 + e1 >= (S-2)/4**: 0.10 quantum, 0.5 for the stronger rule (reached there: one right, the other a pure guess).
- *The limit doesn't give "no signal".* In "twice, covered" a cover protects every record digit used as a setting, and yet B receives. "No signal" is a demand on the LINK, more than the limit on records. And S = 2 worlds without links have no signals and need no limit at all.

## 3. Does the pair hand over the non-linear contact?
**If settings are always facts, no (PROVED, one line):** everything the pairs give back is then a function of facts and of digits independent of the records, so it says nothing new about any record.
**If a cell's digit can be a setting without being registered, yes.** Record R, helper b (x known). Plan: copy R onto b; part; use the link once with settings R and b; meet; undo the copy; compare the two results; turn R and show it.
| | certain opening | best guess of both digits |
|---|---|---|
| link used once | **1** | 1 |
| no link | 0 | 1/2 |
| settings covered by new cells (tested with two uses) | 0 | 1/2 |
| ends never meet (tested with two uses) | 0 | 1/2 |
| link acts only with hidden chance 2/5 | 1/5 | 7/10 |
Why: x_B gains x_R·x_R = x_R, and the kick on R cancels. It is last round's free copy; the mask m drops out when the ends compare. Every pair used this way is a contact across a distance.
**Quantum rule against stronger rule: no difference in kind.** With link chance w (w = 0.414 gives the quantum S) the record opens with certainty in w/2 of the tries. Real quantum pairs don't allow this at all: a half-known quantum cell has no finer state (N11). So copying quantum NUMBERS by a digit world doesn't bring quantum protection with it. The cover does, for both rules.

## 4. OI's premises (QUOTED from Main)
- 356: the general construction "also realizes PR-box behavior" (= the stronger rule); "The selector in a Bell experiment is therefore causal locality, not representability."
- 386-392: that selector, kept pointwise, gives S <= 2; so the paper drops it (option a). **After option (a), nothing named there picks 2.83 out of (2, 4].** 407: without the spatial structure one is back at a class "including PR, which is the mandatory negative control".
- 394: what remains is H-Bell: the prepared links "must preserve operational no-signaling". The stronger rule does that too.
- 380-384: the Barandes-Hasan-Kagan bound limits the visible law under their condition. Whether links laid at preparation meet it isn't shown there; I didn't check their paper.
- 562: the same machinery "can realize non-quantum finite instrument families".
- **What would separate them:** the condition kept open in 630 and 758, one common family of local quantum contacts for composites. It brings the quantum bound in as an assumption.
- Hints from the literature, from memory, not checked: in a world with all stronger-rule pairs, no reversible contact at the visible level can make such pairs, and they can't be joined into longer ones. So "visible contacts are reversible and make and join pairs" would be a candidate. I found no such premise in the lines I searched.

## Limits of this report
The link contact is my own choice; another link may open fewer doors. What holds for every link are 1(a)-(c) and the limit from "no signal". (ii) and (iv) are shown necessary for this link only. No noise, no distances in steps. No statement about OI as a whole.
Files: SHEET.md (hashed before each run), bell.py, b2.py; 0.7 s. Deviation: I had expected two link uses to be needed for opening; one is enough.
