# COMP: first independent assessment (WIP / UNVERIFIED)
T = #2117 round 8. O = #2123. Own programs: a.py (sectors, noise, sharing), b.py, d.py, e.py (exact algebra), f.py (separate forward check), c.py (inequality); 2.9 s. O's Lean files were read, not rerun. "Half-known" = O's premise: the start fixes at most one digit per outside cell, the rest is uniform. "Pairing" = O's product now·before' − before·now'.
## 1. Findings side by side
| Subject | T | O | Relation |
|---|---|---|---|
| No exclusion with free starts | paper + enumeration. Any exact contact with a sharp known partner is a joint reader. Rounded q=2 and additive examples | Lean. *x* = now, *p* = before of one site, both laws, Z³, chosen surroundings | agree; different pairs, different proofs |
| Additive law | paper, any modulus: controls that are known additive changes can be simulated from one record. Needs the same visible region, full history, notes | Lean: half-known, q prime, closed lattice, **one moment**: two separate regions never give *x* and *p* | complement. T's proof doesn't cover O's class: there the starts differ in *which* digits are known |
| Rounded law | enumeration, q=2: contact, ports; 4 bits by tick 7, or by tick 3 with two extra bits. I reran it: same numbers as `expected.json` | Lean, q=2: half-known start, pair is one fact after 2 steps. Lean, q≥2: known surroundings | agree |
| Exclusion for a time | paper + 32 cases: choice at one tick, fixed boundary, whole exterior seen | paper, small cases: edge of a known region, additive | complement; different mechanisms |
| Tiny world | - | enumeration: 3×1×1, q=3, all starts, *x* and *p* never both | O only; scarcity |
| Reciprocity | both laws, enumeration | additive, Lean, one link | agree on existence; see 3 on value |
| Bound α²+β² ≤ 1+δ | paper | no bound for blurred readings | T only; see 4 |
No contradiction in the mathematics. The words "joint" and "observer" differ: T allows histories and any decoder; O's amended test uses one moment and two copies.
## 2. Both judged by the same six notions
| Notion | T | O |
|---|---|---|
| (a) genuine incompatibility | not shown (T says so). Holds only inside the one-tick window, chosen by hand | not shown for free starts on the large lattice. Original test: fails half-known too (`overlapping_facts`). Only the 3-cell world passes it for all starts |
| (b) no two copies of both | not examined. For T's pair it **fails**, even half-known (section 4) | amended test: holds, additive, half-known, one moment. Fails for the rounded law, q=2. Fails with notes (section 5) |
| (c) limits of one observer | only deadline and ports; waiting or two bits lift them | none: one region without the record cell gives *x*, *p* and *x*+*p* at step 3 (CALCULATED, q=2,3; agrees with O's critic) |
| (d) restricted starts | named as open; not modelled | central premise, put in by hand; kept by the additive law, never created |
| (e) temporary, scarcity | yes, one tick | yes, both kinds |
| (f) disturbance, repeatability | selected readings differ by switch; no claim beyond that | asking *x* never changes *p*, since they lie in separate sectors |
## 3. Sectors in T's device
Sector = parity of (coordinate sum + tick). CALCULATED: data at tick 0 and 2, both biases, all contact ones, detector ones, switches, extra bits, and ports at ticks 3, 5, 7 lie in **one** sector (0). The one-tick experiment does, too. T's additive example is different: *x*,*u* in sector 0, *p*,*v* in sector 1, exactly O's pair.
- Control, CALCULATED: I filled the other sector with noise. 240 port readings, none changed.
- So O's reason for "hollow" (separate sectors) **does not apply** to T's rounded contact. It does apply to T's additive one.
- But that contact is separable in another way. PROVED: up to tick 2 the *X* transfer depends only on sites with first coordinate ≤ 0, the *P* transfer only on ≥ 0; the plane 0 between them is fixed in advance. CALCULATED: noise on one side changed the other transfer in 0 of 32 cases. It is two ordinary controlled flips, 4 sites apart. "Hollow" survives for a new reason. T doesn't mention this.
- O's sentence that exclusion "can only come from a ban on fixing certain digits of the two worlds together" holds for *x*,*p* of one site only. In T's one-tick choice the settings s=0 and s=1 are the same cell in the same sector. No mixing of sectors joins them.
## 4. The bound
**Re-derived, PROVED.** aG+bH ≤ 1+abGH holds in all 16 cases. E[abGH] = ½(E[GH|even] − E[GH|odd]) ≤ total variation distance ≤ δ. With G = c·(right X), H = d·(left P), product means and independence give αγ+βη ≤ 1+δ. The error term 2(εX+εP) is right. No gap in the algebra.
**Assumptions:** fair independent labels; two independent preparations; partner labels c,d readable; product rule for every pair of prepared states used; right X and left P readable in one run; α,β are scores of *these* readings, not best guesses; δ covers every procedure including partner, history, displaced records. The last carries all the weight: δ=1 makes the bound empty, since α²+β² ≤ 2 always.
**It has content.** PROVED: a square state space with parity hidden (δ=0, α=β=1) violates it, so it can't have such a contact. The value 3/4 looks like the known bound for parity-oblivious coding (GUESS, from memory).
**Does half-known limit δ or partners? No.** PROVED + CALCULATED:
1. T's whole device needs one digit per cell. Fix sector 0, leave sector 1 uniform. That start is half-known for every outside cell. The known partner still gives both bits: α=β=1, δ=1.
2. Two bits at two sites, same moment: half-known surroundings let two disjoint pairs of cells each show both after one tick, both laws (160 noisy runs, no error). So the pair is one common fact.
3. Even for O's own pair δ=1: the record cell holds both at the start; at step 3 a region without it does, too.
Reason: digits of one sector have pairing 0 with each other. The premise only restricts pairs whose pairing isn't 0.
**What does follow, PROVED (one start, additive, q=2, fair bits, one moment).** Expand a guess G of region R in parities. Only parities equal to *x*+known have a mean with *x*. So score α>0 needs R to give *x* exactly. Then a separate region S knows nothing of *p*, nor of *x*+*p*. Hence αβ=0 for two separate readers; for a publicly known mixture of such starts α+β ≤ 1. This closes O's open point about blurred readings for q=2. It bounds separate readers, not T's δ, which covers R and S together.
## 5. Mistakes and discrepancies
1. **O, REPORT line 26:** the rounded law is "divided by three and rounded down". Wrong: it is ⌊(S+1)/3⌋, rounding to nearest. PLAN, Lean (Worlds, Reads, Breaks) and all programs I searched have ⌊(S+1)/3⌋; `e.cpp` starts the sum at 1; NOGO/a.py uses a known offset. Only this sentence is wrong. T's rule (1 for 2,3,4) is the same rule for q=2.
2. **O, "In brief": "two separate observers can never both have *x* and *p*"; section 2: "at any time".** Lean covers one moment. CALCULATED: additive law, q=2 and 3, only the values "now" known. Two observers with disjoint sites, neither using the record cell, who keep notes over steps 0 to 4, **both** get *x* and *p* (9 random splits of 9; q=2 checked separately, decoders of 53/6 and 30/47 readings, 200 noisy runs, no error). From the last moment alone neither gets anything. So the protection needs notes to be cells of the same world, under the same premise. O lists "different moments" as unproved in Lean's report; its main report omits it.
3. O: the amendment weakened the decisive test during the round. Disclosed. "Conditional exclusion" must always carry "of two copies, at one moment".
4. O: "hollow" is shown for the additive law and *x*,*p* of one site; no wider.
5. T: the title result "one contact" hides two separate transfers (section 3). Its 16-history decoder needs notes outside the device; T says no autonomous decoder is shown.
6. T: rounded results are for two values only; no half-known start and no second copy were tested.
## 6. Strongest joint statement
**For these two laws an exact reciprocal contact gives no incompatibility. A one-digit-per-cell premise doesn't repair this: the known partner fits inside it (section 4).** What remains is narrow: additive law, now and before of one site, one moment, two separate copies. PROVED from the parts above and O's Lean theorem; T's side for q=2.
**A sharper reading.** If "an observer knows it" means "two separate groups of cells hold it at one moment", then O's theorem already denies *both* to every observer in its class. Notes made of cells are included.
**My best attack.** (i) Nothing forces that meaning; one region still holds both. (ii) The premise is chosen to match the pair: fix one sector fully and every pair inside it is open. (iii) With freely readable cells δ=1 in every such world, so the bound of T can never bite. (iv) The protection is lost as soon as notes are kept outside the law.
**Most important open point.** What can a reader do whose sensor, notes and decoder are cells under the same law? Is there a reading limit, not a start limit, that gives δ < α²+β²−1? First test: demand that notes and decoder be cells, then ask whether one such reader can *deliver* both answers. GUESS: under the additive law it can hold both, but not copy both; under the rounded law it can do both.
