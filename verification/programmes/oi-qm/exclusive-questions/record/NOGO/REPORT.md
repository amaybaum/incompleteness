# NOGO: can the two laws exclude? First report
WIP / UNVERIFIED. *n* = record site, *x* = its value now, *p* = its value before. Family **A** is the world that contains *x*, family **B** the one that contains *p*. "Known" = fixed at the start; "unknown" = uniform and independent.

## Results
| # | Statement | Law | Label |
|---|---|---|---|
| 1 | **T5 as the plan words it (outcome = any function of any region) is impossible, for every class of starts.** | both, and every reversible local law | PROVED |
| 2 | If everything within distance 3 is known, *x* and *p* are together a fact after 2 steps, the fastest possible | both, every *q* ≥ 2 | PROVED; checked for *q* = 2, 3, 5, 8 |
| 3 | If every outside start is possible (such as uniform counting), no fact at all ever arises. A fact about the whole record (*q*² values) needs an outside start from at most 1/*q*² of all possibilities: two digits of knowledge at least | both, every reversible law | PROVED |
| 4 | **If the outside knowledge is "one-sided" (below), *x* and *p* are never together a fact.** So with *outcome = fact*, T5 holds there, conditionally | additive | PROVED |
| 5 | **The same kind of start doesn't protect under the rounded law:** exact joint fact after 3 steps, although no outside cell is known in both digits | rounded, *q* = 2, cubic lattice | PROVED by the construction; CALCULATED |
| 6 | Asking for *x* with A-digits changes nothing about *p*, ever. Two such separate procedures can be merged; only the class of starts can forbid that | both | PROVED |
| 7 | The laws never create, weaken or repair the needed restriction | both; see end | PROVED |

**In one sentence:** whatever exclusion there is comes from a ban, at the start, on combining two harmless preparations that live in worlds which never touch.

## 1. Without restricted readings there is no exclusion
Both laws have the form next = G(neighbours) − before. So they run backwards by the same rule: before = G(neighbours) − next. Hence the content of the ball of radius *T* round *n* at time *T* fixes the record's start exactly, whatever the outside was. Let two procedures have outcome chances P_x(a|r), P_p(b|r), where *r* is the record's start. (Outside starts are chosen independently of *r*; if the record is linked with a distant cell that a procedure uses, read that cell too and count it in *r*.) From the ball compute *r*, then draw *a* and *b* with these chances. Both distributions are right for every start, linked or not. ∎
**Each premise is needed:**
- *Reversible.* Law on a record and a cell *e* that keeps *x* if *e* = 0, *p* if *e* = 1 and erases the other: afterwards *x* or *p*, never both, in any region.
- *Any region may be read.* Let *e* decide reversibly whether *x* or *p* is added to a pointer, and let only this one digit be read. Never both. By the plan's tests this is only T4: another region has both.
- *Chance* is granted by the plan; without it noisy questions can't be drawn jointly, exact ones still can.

## 2. A known neighbourhood opens a cell in two steps
At time 1 each neighbour *m* holds G(*x* + known) − known, and *n* holds G(known) − *p*. At time 2 each *m* still holds the first as "before", and now also G(*n*'s value + known) − known. The five other terms contain neither *x* nor *p* (chessboard).
*Additive:* each of the six neighbours alone gives *x* and *p*. Only four combinations of outside digits have to be known for two such copies. *Rounded:* choose the known sums so that the offsets in three neighbours are 0, 1, 2 modulo 3. Then ⌊y/3⌋+⌊(y+1)/3⌋+⌊(y+2)/3⌋ = y gives the exact value; two triples, two regions. At time 1 *p* sits only in cell *n*, so nothing is faster. ∎

## 3. Copies cost knowledge
Two disjoint regions give the same answer with *A* equally frequent values. The final states lie in the union over *r* of G₁(r)×G₂(r)×rest, where the G₁(r) are disjoint, and so are the G₂(r). By Cauchy–Schwarz the smallest of these pieces is at most 1/*A*² of all states. A reversible law keeps numbers of states, so for the whole record (*A* = *q*²) the possible outside starts are at most 1/*A* of all. If all starts are possible, g₁(z₁) = g₂(z₂) for all z₁, z₂, so the answer is constant. ∎ (Finite lattice, or the finite part that matters up to *T*.)

## 4. Additive law: the exact border
*Pairing* of two digit combinations: ω = Σ over cells (now·before′ − before·now′). The additive law keeps it. **One-sided:** the known combinations of outside digits have pairing 0 with each other; everything else is unknown (or at least possible). *Example: of no cell are both digits known, no matter which one where.*
**Theorem (*q* prime).** Record start free, outside one-sided. Then at no time does one region fix *x* and a disjoint region fix *p*.
*Proof.* On the possible starts, a coset, *x* is some function of region 1. It is linear there, so it doesn't change along directions the region can't see; thus some linear combination of region 1 equals *x* + k, k known. Likewise region 2 has *p* + k′. Combinations of disjoint regions have pairing 0. But ω(x+k, p+k′) = ω(x,p) + ω(k,k′) = ±1 + 0. Contradiction. ∎ Regions of many cells and arbitrary functions are covered, which goes beyond the earlier result with fixed cells.
**Each question alone works:** A known, B unknown: *x* is a fact at time 1. B known, A unknown: *p* is a fact at time 2. So T5 *for facts* holds with this class. **Every premise is needed:**
- *One-sided:* section 2. The border is sharp in this sense: some non-zero pairing among the known digits is necessary for a joint fact, and a small known neighbourhood is enough. That *every* non-zero pairing suffices isn't claimed.
- *Additive:* section 5.
- *Disjoint regions, the same for both questions:* the record cell alone has both. And for pairing-keeping laws in general *x* and *p* can each be a fact, with different region pairs: four cells ij, known now₁₁+now₁₂−now₂₁−now₂₂ = 0 and before₁₁+before₂₁−before₁₂−before₂₂ = 0 (pairing 0). *x* = now₁₁+now₁₂ is in both rows, *p* = before₁₁+before₂₁ in both columns. Whether the lattice law itself ever does this is **unresolved**. So "at most one fact" is too strong; "never one joint fact" is right.
- *Record unlinked:* if a distant cell D is known to mirror the record in both digits, that knowledge also has pairing 0, and the pair is a fact from the start.

## 5. Rounded law: the restriction doesn't help (*q* = 2)
*Idea:* G(s) = ⌊(s+1)/3⌋ mod 2 is 1 for s = 2, 3, 4. With two known ones among *n*'s neighbours, one unknown neighbour has **no** influence; in a linear law nothing can be blocked like that.
Let e be a unit step. Known: the A-digits of all cells within 3 of 3e except *n*; the B-digits of all within 3 of −2e except *n* and e. These sets have no common cell. Then at time 3 cells 2e and 3e each hold *x*, cells −e and −2e each hold *p* (up to a known constant): *x* travels n→e→2e→3e with one known 1 beside it, where G(x+1) = *x*; *p* travels n→−e→−2e in the same way. The only unknown digit in reach is e's B-digit, and it is blocked. Regions {2e, −e} and {3e, −2e} are disjoint, and each gives (*x*, *p*).
*Check:* the four digits were the same functions in 100 random fillings of all unknown digits. *Control:* additive law, same knowledge, whole content of the regions, exact algebra: only *x*. On the 6-regular tree (a help) it already works after 2 steps.
**Open:** exact version for *q* ≥ 3. **What remains for the rounded law:** if nothing at all is known of B, *p* never becomes a fact (section 3 applied to B alone). That is plain ignorance.

## 6–7. Where would the restriction come from?
- **Two worlds.** State = (A, B), law = (law on A, law on B). An act on A-digits leaves every later distribution of B as it was, so there is no disturbance (T2). If procedure 1 uses only A-digits, procedure 2 only B-digits and both use the same two regions, the merged start gives both as one joint fact. It is forbidden only by fiat: A known is allowed, B known is allowed, both together not.
- **Not created:** each world's step is reversible, so independent starts of A and B stay independent, and any link between them keeps its exact amount. A ban that ties A to B must be there in full at the start.
- **Kept:** the additive law keeps the pairing of all known combinations, so one-sided stays one-sided and two-sided stays two-sided. For the rounded law no such protection exists (section 5). The number of possible starts never changes under either law.
- **Not explained:** uniform counting, OI's default, is one-sided, but gives no facts at all (section 3). To get facts, known digits must be put in, and nothing in the law says that they must be one-sided.
- **T6** holds (either law) if A is known and B fully unknown, but *p* was just as inaccessible before the question about *x*.
- **Reciprocity:** one contact carries *n*'s A-digit to *m* and *m*'s B-digit to *n*. Real, but two one-way streets in separate worlds.

**Verdict for the plan.** T5 literally: impossible in the class "any region". T5 for facts: *conditional exclusion*, additive law, premise "one-sided start", put in by hand. Rounded law, *q* = 2: fails even there. Used: 7 of 90 s.
