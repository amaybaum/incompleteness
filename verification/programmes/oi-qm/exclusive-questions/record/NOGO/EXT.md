# NOGO, third report: SM's ring with state-dependent links
WIP / UNVERIFIED. Law: next(i) = now(i−1) + r(i) − before(i) mod *q*, where r(i) = now(i+1) if that isn't 0, otherwise now(i+2). Ring of *L* sites, a help. Record: cell 0, *x* = now, *p* = before. "Never" means: in no pair of regions without common cells.

**Verdict: this extension doesn't give T5. It joins the two worlds and thereby loses the protection.** For one-digit starts (no outside cell known twice) *x* and *p* are a joint fact after two steps, for **every** *q* ≥ 2 and every *L* ≥ 6. Under the additive law the same starts never allow that (*q* prime).

## 1. All outside starts allowed: joint fact
ALL CASES of completely known outsides: *q* = 2, *L* = 4, 5, 6 (64, 256, 1,024 starts) and *q* = 3, *L* = 4 (729): **every** one gives the pair as a fact at some time within 8 or 12 steps, the earliest at T = 2. For longer rings and every *q*, section 2 gives such starts; that *every* known start works there isn't claimed.

## 2. One-digit starts: joint fact with four known digits
**Theorem (PROVED, every *q* ≥ 2, *L* ≥ 6).** Known: now(−1) = 0, now(1) = 1, now(−3) = 0, before(−2) = 0. Nothing else outside need be known. At T = 2 the regions {0, −2} and {−1, 1, 2, 3} each fix (*x*, *p*).
*Proof.* Let v be cell 0's value at time 1 and w cell −2's. Since now(1) = 1: v = now(−1) + 1 − *p* = 1 − *p*. Since now(−1) = 0, cell −2 reads its *second* neighbour, cell 0: w = now(−3) + *x* − before(−2) = *x*. At T = 2 cells 0 and −2 hold v and w as "before": first region done. In the second region cell 1 has the new value v + r(1) − now(1). r(1) comes from the values of cells 2 and 3 at time 1, which the region holds as "before". So it knows v, hence *p*. Cell −1 has the new value w + r(−1) − now(−1). r(−1) is v, or cell 1's value at time 1 if v = 0; the region knows both. So it knows w, hence *x*. For *L* ≥ 6 the six cells are different (at *L* = 6, −3 is 3). ∎
*Check, all values of all unknown digits:* *L* = 6, 7, 8 with *q* = 2; *L* = 6, 7 with *q* = 3; *L* = 6 with *q* = 5. *Control:* additive law, same starts and regions (*q* = 2, 3): only *p*.
*Why it works:* a zero makes cell −2 skip cell −1. So *x* gets out without using the digits that *p* needs.

**Counts for all one-digit starts (every cell known in exactly one digit), all pairs of regions:**

| ring | starts | *x* a fact | *p* a fact | pair | additive: *x* / *p* / pair |
|---|---|---|---|---|---|
| q 2, L 4 (T ≤ 16) | 64 | 44 | 12 | 0 | 48 / 48 / 0 |
| q 2, L 5 (T ≤ 16) | 256 | 177 | 58 | 0 | 208 / 208 / 0 |
| q 2, L 6 (T ≤ 12) | 1,024 | 706 | 252 | **24** | 896 / 896 / 0 |
| q 3, L 4 (T ≤ 12) | 216 | 135 | 45 | 0 | 189 / 189 / 0 |
In the short rings the pair also stayed away longer: *L* = 4 up to T = 20,000 and *L* = 5 up to T = 2,000 (*q* = 2), *L* = 5 up to T = 12 (*q* = 3). The act needs six cells. All times: not shown (the whole ring of 4 returns only after 263,340 steps).

## 3. Yes, asking for x now changes p's answer
*q* = 2, *L* = 8. Fixed in both cases: now(−1) = 0, now(1) = 0, now(3) = 1, before(2) = 0. **Before the act:** now(2) = 0, all else unknown. Then at T = 2 *p* is a fact (cell 0's "before" = *p*, cell 1's "now" = *p* + 1), and *x* is no fact at T = 1 or 2. **The act for *x*:** now(2) = 1, before(1) = 0, before(−1) = 0, now(−2) = 0: A-digits only. Then *x* is a fact at T = 1 and 2 (cells 1 and −1), and **both carriers of *p* are turned over** (*p* + 1 and *p*). *Reason:* now(1) = 0, so cell 0 reads cell 2, whose digit belongs to *x*'s family. *Control:* additive law on the same ring of eight: the same act makes *x* a fact and leaves both carriers of *p* unchanged. ALL CASES of the unknown digits. So T2 is met. **But it's a disturbance that can be corrected:** whoever knows the act still reads *p*; the pair isn't excluded.

## 4. Reciprocity: for some states only
| Pair | first cell acts on second | second acts on first |
|---|---|---|
| i, i+1 | always, one-to-one | one-to-one if now(i+2) = 0. Otherwise the values 0 and now(i+2) of cell i+1 look the same to i; for *q* = 2 there's **no** influence at all then |
| i, i+2 (*L* ≥ 5) | never | only if now(i+1) = 0, then one-to-one |
So neighbours act on each other fully only in some states, and second neighbours are **never** mutual. The theorem in section 2 uses just such a one-way link. The additive law is mutual in all states.

## 5. What it means and costs
- **T5:** fails for "any region" (first report), and for facts with all starts and with one-digit starts if *L* ≥ 6. Only for *L* = 4, 5 was no pair found, in the times tested: conditional exclusion there is **unresolved**.
- **Price in OI's assumptions:** linearity and fixed links are given up. Mutual influence is lost, with it the kept pairing that carried the additive limit. The example treats left and right differently; SM asks only for symmetry on large scales. Center independence and reversibility stay. **Gain:** the worlds touch, so *x* and *p* can really disturb each other. That is needed for a genuine exclusion, but not enough.
- **Not shown:** other state-dependent links, cubic lattices, links that are mutual by construction. The obvious next question is whether a rule can join the worlds *and* keep the pairing. (With nearest neighbours only, an earlier Lean theorem forces mutual laws to be linear.)
