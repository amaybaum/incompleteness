# Can an ordinary mechanism replace the lost copy? (B3; sections B6, B4, B7)

**Answer.** *Yes in practice, no as a law; and it shouldn't become a law.*
- **The ban can be replaced by a circumstance that makes failure unlikely**, as long as nobody builds a shield. Let only *places* switch contacts. What makes an arm a switch also makes it visible: whatever passes by reads its place. Then a deciding fact has copies under way without anybody forbidding anything. A kept note does the same work as long as it is only read, now and later; that is a weaker clause, but still a clause.
- **A switch needn't leave a legible trace.** Copy the fact into the arm, switch, copy it back: the arm's *place* is as before. The recoil sits in the record's partner quantity and also in the arm's, where nobody can read it if the arm's partner was even [Lean]. An inhabitant with a shield against onlookers can do this. Then seven tests come out with certainty (T = 7) where protected matter allows T ≤ 3.
- **The true general statement runs the other way round.** In two-valued matter, take an act that loses nothing and after which what is known is again given by sums. It can't be a switch at all [Lean, any number of bodies]. So protection and switching together *need* loss. How much is now known exactly.
- **This need is a weakness of two-valued matter, not a hint of quantum theory.** Quantum theory has a lossless switch, passes its own seven tests with certainty, and exposes nobody. A lost copy as a law would forbid that switch.

Tags as in the common brief. *Body*: quantities q and p, each two-valued; reading q kicks p. *Half-known*: of every body, or group of bodies, only questions that fit are known; at most half of all. *Exposed*: q and p of one body both known. *Lean b* of an unknown p: one value occurs with chance (1+b)/2; *even*: b = 0. *Blank*: q known, p even. *Junk*: both unknown.
*Order of work:* I read the coordinator's hints before writing my first account (noted there).

## 1. Broad search
| Candidate | Replaces the ban? | Deciding test |
|---|---|---|
| redundant copies | practically: every copy must come back | T = 3+4V, section 2 |
| dispersal into surroundings | exactly, if one carrier never meets anything again; whoever stands in its way can get its p | the same |
| amplification (arm of many parts) | practically, like copies | the same |
| heat (unknown kicks) | **exactly, if strong enough**: the noise does the same as losing, in each run, a copy of one of the facts u, v, w, u+v+w, or of a pair of sums | section 4 |
| used-up blanks | not needed: junk protects as well | arms.py 3 |
| separation of records | no: a holder needs only to read p and send an ordinary message | section 2 |
| finite power of recovery | practically; those who know they have everything can sort | section 4 |
| **the note itself** | exactly, as long as it is only read; a weaker clause about the whole future | section 3 |
| carrying the fact into the switch | no: it can be carried back | Lean `copy_switch_copy_back` |

## 2. An explicit law: only places switch
**Contents.** Record c, bodies a and b, an arm (place x, partner y), carriers e, each two-valued. Start: blanks, or turned blanks.
**Contacts**, all reciprocal; none is forbidden:
- *Move:* x += q_c, and p_c += y. The record moves the arm.
- *Gate:* if the arm is near, a receiver r reads a source s: q_r += x·q_s, p_s += x·p_r, y += q_s·p_r.
- *Being seen* is the same gate: a passing carrier reads a mark with q = 1 if the arm is near. So q_e += x and y += p_e.

**Decision "b reads a if q_c = 1".** Move, carriers pass, gate, move back. Result: q_b += q_c q_a, p_a += q_c p_b, **p_c += q_a p_b + Σ p_e**. The arm's place is back whatever y was, and y has taken up the same amount [Lean, any number of carriers]; without carriers y changes in ¼ of the runs [finite]. Instead of moving back one may read p_c and y together [finite].

**Who can undo it, and at what cost.** Everybody who holds a copy must give up his knowledge of q_c: read p_e instead of q_e. The values can be told in ordinary messages, at any later time. Nobody has to bring bodies together. N copies need N such readings; one missing even p ruins all. So the protection ends *in sorted runs only*, and only when all cooperate. Each group alone, and the unsorted counts, show nothing.

**What protected matter shows.** Let u = q_c, v = q_a, w = p_b be open, and k_u = p_c, k_v = p_a, k_w = q_b be known before. Nothing lost means k_u = vw, k_v = uw, k_w = uv afterwards. Seven short experiments test k_u, k_v, k_w and their four sums, each against facts read in the same run that fit it. The seven expected answers are the *matter's list*. Let T be the sum of the seven averages.
> **T = 3 + 4V**, if only k_u is kicked, independently; V is the product of the leans of the partners *not* fetched back [finite: 0 to 3 carriers, leans 0 and ½; proof]. Half-known matter: **T ≤ 3** [finite, all 1,080 half-known spreads of three bodies; mixtures follow].

T is one number: **T = 8·P(no miss) − 1**, where a miss is any departure from the lossless recoil [proof; finite]. So T ≤ 3 says only "no miss in at most half of the runs". *It is necessary for protection, not sufficient:* no miss in half the runs, k_u and k_v kicked together in the other half, gives T = 3 and breaks protection [finite]. The full condition is in section 4. For kicks on k_u alone, T ≤ 3 and protection coincide (V = 0).

*Exposure:* sort by k_u = 1, then read k_w. Then q and p of body a are both named rightly in up to (1+V)/2 of these runs. Protected matter allows ½. At V = 1 it is certain, in a quarter of all runs [finite].

**Exact against practical loss.** With even carriers, each caught with chance r, full success has chance r^N. Loss is exact for a given observer if one carrier never meets anything he controls. It is exact for everybody only if it never meets anything again. That needs open space and is a statement about circumstances.

## 3. The weakest clause
**Theorem** [finite; proof]. The lossless switch takes a half-known spread of three bodies to a half-known one exactly if one of these is certain beforehand: u, v, w, u+v+w, or both u+v and u+w (376 of 1,080; the other 704 all fail). Likewise, losing a copy of u, *or* of v, w or u+v+w, *or* of both u+v and u+w, makes the rest a linear act. So the lost copy needn't be one of the deciding fact.

**A kept note is enough** [proof; finite: T = 3]. If q_d = q_c is a note with unused even p_d, then given q_d the act is linear, and p_d covers the recoil. So the clause *"one copy is lost for good"* may be replaced by *"one note of the fact still exists and is only read"*. Whoever decides by what he knows, and still knows it, never breaks the protection. It is broken only by deciding through something of which no note is left.

**The same condition says which facts last** [finite, 514 × 63 cases; proof]. If something reads a fact f and never comes back, exactly the known facts that fit f survive. Nothing changes exactly if all fit. So a deciding fact is safe once the world is as if it had already been seen. In this matter *ordinary* means: seen, and not unseen again.

**Theorem** [Lean `no_switch_without_loss`]. *Bodies of two two-valued quantities, any number. An act on what is accessible has definite results and is one-to-one. Take any spread in which exactly one of q, p, q+p of every body is known: afterwards its possible contents are again fixed by sums (closed under a+b+c).* Then flipping anything on body c never alters what flipping anything on another body a does. So c switches nothing. The theorem speaks of the act as a whole; an inhabitant who decides isn't in it. It doesn't assume that contacts are linear or reciprocal. A lossless switch keeps the *amount* of knowledge; what breaks is that the known questions fit. Plain reading meets the assumptions [Lean `reading_keeps`], the switch doesn't [Lean `switch_breaks`]. *Consequence:* protection and switching need an accessible result that depends on something inaccessible. Not covered: matter with more values or continuous quantities.

## 4. How much must be lost? Heat as a substitute
Let the recoil (k_u, k_v, k_w) miss the lossless one by e, independently of everything else and afresh each time.
**Theorem** [finite, proof]. The switch keeps half-known matter half-known, for all later plans and however often it is used, exactly if, with S = P(e has an even number of ones) − P(odd number), each e of the commoner kind has P(e) ≥ |S|/4.
*Why:* the 1,080 half-known spreads give 83 laws of e with 18 corners. Each corner is one or two lost copies (section 3) and perhaps a fixed kick. Mixtures of such acts keep mixtures of half-known spreads. Conversely the switch, used on blanks and turned blanks, would show its law. The step from three bodies to any number holds because each corner is, for given lost values, a linear act on all contents, links included.
- **Right in at most half of all runs:** P(e = 0) ≤ ½ always [Lean `at_most_half`: no five of the eight lossless contents lie in one half-known spread].
- *Independent noise* with leans V_u, V_v, V_w: (1+V_u)(1−V_v)(1−V_w) ≥ 2V_uV_vV_w, and the same with the letters exchanged.
- *If only the decider's recoil is noisy, or one partner stays clean:* no tolerance. Some V must be exactly 0.
- *If the three kicks are independent and equally strong:* V ≤ 0.5437, that is a wrong kick in at least 22.8 % of runs for each, and some miss in 54 %. Then protection is exact, and no sorting brings anything back. The figure belongs to this noise model only; what holds in general is some miss in at least half of the runs.
- **Such noise isn't an alternative to loss.** Each allowed law is a mixture of acts that lose one or two copies. Only *which* fact is lost stays open.
- *Weak general noise δ = 1−V_v = 1−V_w:* V_u up to about δ²/2. For δ = 0.1: 0.0062. So about 2·ln(1/δ)/ln(1/b) lost copies of lean b are enough.

*Limits.* The noise must be unknown to everybody. An observer who knows that all carriers came back sorts out these runs and has V = 1 there; the tolerance doesn't help against him. Noise of this strength is supplied. Colder equipment removes it.

## 5. What happens to an unused fact (the seven cases, for q_c)
The protection in the rows with T = 3 comes from a lost or unread copy (section 3); T only shows it.

| Case | T | Remark |
|---|---|---|
| ignored in the analysis | 7 in the right sorting | not lost |
| still in the arm | 3, or 7 if p_c and y are read together | |
| copied | 3 while one note is only read | 7 once every note's p is read and told |
| in the surroundings | 3+4V | |
| lost to this observer | 3 for him | others may have 7 with him |
| lost to all | 3 | exact; circumstance, not law |
| destroyed by the law | inapplicable | contacts are one-to-one |

That the switch acted at all is no secret: b and a show it.

## 6. Records and blanks
- **Does a record arise by itself?** In this law yes, *given cold surroundings*: each blank carrier that sees a place becomes a legible copy. Junk carriers protect equally (T = 3) but show the fact in only half of the runs. So loss costs nothing, legibility costs a blank. From a start with everything unknown no record ever arises [proof, last round]. That surroundings see *one* quantity, the place, is part of the law (contacts depend on places). If they read q and p alike, nothing about the body lasts [finite, section 3].
- **Can blanks be renewed from inside?** Not in a closed part of a one-to-one world [proof]: n bodies with s known independent facts give at most s certain values, and contacts don't raise s. A legible copy of an open fact ties up one blank until it is undone; if it is lost, s falls by one. Renewal needs blanks from outside. The price in heat of a reset isn't treated.
- **Is the half-known state kept by the law?** No. Blanks, an arm and a shield for the time of one switching expose a body. With looks at rate λ and switching time τ the unseen chance is e^(−λτ).

## 7. Five answers, origins, likeness
1. *Outside:* the recoil q_a·p_b exists in every run and sits in p_c plus the partners of all copies. 2. *Inside:* T, and the chance to name q and p. Who holds a note sees T = 3. 3. *Step:* all plans, by the theorems of sections 3 and 4. 4. *Supplied:* half-known start, carriers, that only places switch, the strength of noise. 5. *Better equipment:* a shield or complete cooperation breaks the protection; noise of section 4 survives both if nobody knows its values.

| Protection of q and p | Origin |
|---|---|
| in the law before the contact | **excluded**: T = 7 is allowed |
| hidden from inhabitants | **supported**, given a note, a lost copy or enough noise |
| made by the contact | supported in part: the recoil carries the danger, the carriers' kicks the cover |

*Kind:* finite resources and dependence on preparation; physical restriction only where a carrier never meets anything again. *Constitution:* one make of body throughout; the arm's place is such a quantity too. *Likeness:* this matter has none in the protocol's sense, because averages of all sums can be counted and they fix the spread. What is hidden is the joint value, not the spread.

## 8. Control: quantum theory
The same switch acting on quantum bodies passes seven tests of the same kind with certainty [proof: each product only shifts phases by facts that can be read beside it]. But its list of expected answers isn't the matter's. The two lists must be kept apart:

| | matter's list | quantum list |
|---|---|---|
| lossless two-valued matter | 7 | 3 |
| half-known matter | at most 3 | at most 7/2 |
| quantum bodies | at most 4.36 [numerical] | 7 |

So each lossless switch scores 7 on its own list only, and half-known matter reaches 7 on neither [finite]. Quantum theory's simplest certain states aren't kept by the switch either, but quantum theory has others, and no quantum body is ever exposed. So:
- the clause "a deciding fact has a lost copy" isn't needed where matter is quantum;
- **as a law it would forbid the lossless switch that quantum theory has.** As a mere circumstance it does no harm;
- the better question for the main line: which richer matter can take up the recoil of a lossless switch without exposing anybody? Two-valued half-known matter can't [Lean].

Known relatives [memory, not looked up]: noise limits for "magic" states, classical control of stabiliser circuits, the quantum eraser, redundant records in surroundings. I claim novelty for none.

## 9. What fell
My expectation that the clause is a condition on facts clashing with q_c alone: u+v+w or the pair u+v, u+w do as well. "Used-up blanks" as protection: junk is enough. "A switch must leave a legible trace": false. That partial loss of the *decider's* copy must leave a gap: strong general noise closes it, because it loses one fact or another in every run.

## 10. What an opponent should attack first
1. Section 4: the step from three bodies to all bodies rests on "each corner is a linear act once the lost values are given". Noise correlated with contents isn't covered.
2. "A kept note is enough" assumes the note is never turned, rewritten, or used as a reader.
3. Is the law of section 2 really free of a ban? "Only places switch", and that carriers see the place as the gate does, are choices.
4. Section 2's four supplied things (only places switch, passing carriers, no shield, half-known start): is any of them natural?
5. The Lean theorem's premise covers spreads with one known question per body. Does a weaker, still useful idea of protection allow a lossless switch?

*Reproduce:* `check.sh` (`switch.py`, `arms.py`, `switch_core.py`, `Switch.lean`), log `check.log`.

*Attacked by BX. Corrected: the arm's recoil, noise as loss, the two lists, the meaning of T ≤ 3, the scope of 22.8 % and of the Lean theorem, and how far the ban is replaced.*
