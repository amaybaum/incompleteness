# F1 · Independent design review of "What prepares the next measurement?"

2026-12-17. Private. Analytical design review on paper. No execution, enumeration, computation
or formalization. Nothing published and no repository file changed.

**Reviewed.** `research/h5-review-handoff/f1-memory-renewal/PLAN-revised.md` at commit
`0ee09c3fbc961079601ab379be8ab099d9672116`, SHA-256
`6f971ce0e042d5c397fc696e4b5270bfd4711fe664a7d132e4c947c63d85cf85` (matches). `READ-FIRST.md`,
`Sources.md` and `SHA256SUMS` read; all four checksums verify. I did not seek or read the
internal assessment.

**Prior involvement.** The pendant path 2 – ℓ – ℓ′ and the claimed 4/5 bit are mine, from
section 2.5 and section 7 of my A/B review. I am reviewing a design that uses my own sketch.
The short derivations below marked **mine** have had no second check.

**Sources I could not use.** The plan's relative links (`../records/sequence.json`, the
`Assessment.md`, `SYNTHESIS.md` and `Reconciliation.md` files, directions C, D and F) point to
the author's workspace and are not in the package. I read D's result only through its
criterion, and the cumulative-access table for L5 and L6, not their proofs. I did not read
H1–H4. None of the blocking findings depends on these.

***

## Verdict: REVISE

The question is the right one. It is the question A left open and the one my A/B review
pointed at: what supplies a usable apparatus state, and can a held record give one back. This
exact design will not answer it. Four findings block it; each is independent of the others.

***

## 1. Blocking findings

### B1. The implication quantifies over a class that is not defined, and its truth is set by that choice

The theorem is stated "for every installation I". An installation "fixes the autonomous
deterministic update … apparatus, physically available controls", and "the class allows
different installations satisfying this local rule" at the actuator. Everything except one
contact is free.

* If the class is that wide, the implication is false for a reason with no physics in it.
  Take any installation satisfying R, E₀, E₁ and S₁ in which S₁ works by using the extra
  symbol as a second carrier written at the contact, and give the hardware no operation after
  the contact that combines two held values. Hardware outside the one contact is
  unconstrained, so such installations exist by stipulation. Then S₀ fails by construction.
  The return is delivered and unused. This is a statement about omitted hardware.
* If the hardware is closed under ordinary processing, the implication is true for an equally
  generic reason: by L2 below the second write is a code of y keyed by x, the archive holds
  x, and any combiner with a free output computes y or y + x after the choice.
* If the class is the native one (every site obeys the same rule, product preparation), the
  antecedents have no known member. See B2.

In none of the three readings does the outcome depend on the contact under test.

### B2. Admission will stop, and the plan forbids the only remedy

Admission needs, by minute 15, "a single explicit installation and supported histories
witnessing that R, E₀, E₁, S₁ can coexist". The service asks for fresh acquisition of two
symbols with vacancies, a first act, a persistent archive, paid read challenges with replies
one tick later, silence windows, a fair late command with no leakage, a final act and a
reread. The only native apparatus analysed so far is A's two pendant readers, which have no
archive, no selector and no command input. No installation with these parts exists in the
record I have seen, and the plan says "no extension of admission to build a missing
apparatus". The predictable result is a stop for an unspecified essential input. If an
installation is instead granted abstractly, the unit repeats B: a result about supplied
contacts.

### B3. R does not isolate the archive, and the causal test cannot be run

R asks for an injective code of x at the input A_w. The service also requires a copy of x in
the actuator's lag F_{w−1}, and the contact is reciprocal. A neighbour of the actuator with a
known lag satisfies R by echo: A_w = g(F_{w−1}) − A_{w−2} is an injective code of x that
never touched the archive (**mine**). The plan asks to "trace reverse influence", but its
test, "vary x at fixed Y_w, B_i(w), allowing the old copy to vary", cannot separate the two
routes, because archive and copy are functions of the same x on every supported history. For
the same reason the intervention required for causal use ("substituting the delivered code
with competing inputs and old copy fixed") is not reachable on the support. That attribution
is fixed at "open" before any work. A found the same thing at its tick-5 relay.

There is also no necessity control. R ∧ E₀ ∧ E₁ ∧ S₁ ⇒ S₀ cannot show that the return did
anything unless the same installation with the return route removed fails S₀. The plan
concedes that a working S₀ "supplies no evidence that the return did the work" and lists
comparisons after admission, but the theorem as stated has no such clause.

### B4. The pendant contrast is decided by parity before any calculation

The plan fixes two preparations and one statistic: all four apparatus slots zero, against
only ℓ's current and ℓ′'s previous slot zero, scored by H(Z | T) + H(X | R) at tick 4.

The graph is bipartite, P = {0, 2, ℓ′} and Q = {1, 3, ℓ}, so the two parity subsystems never
interact. Z = y₀(4), T and y₀(2) lie in one; X = y₀(3), site 2's odd currents, ℓ's even
currents and ℓ′'s odd currents lie in the other. The score is a sum of one term from each.

* H(X | R) = 0 in **both** preparations. The two slots that are zero in both cases are exactly
  the apparatus slots of X's subsystem. They give F₂ = g(b), then ℓ′ holds αb at tick 3 and
  F₄ = g(S + αb) − g(b), so R gives b, S and X.
* H(Z | T) is the bare-ring value 4/5 bit when F₁ is known, because with F₁ = 0 that subsystem
  of the ring is the isolated one through tick 3. It is L when F₁ is uniform, because a
  uniform symbol added inside a permutation makes V₂, and then T, independent of y₀(2).

So the contrast returns 4/5 bit and L (**mine**, same sketch as before, now with the reason).
It tests one fact: uniform noise injected into a subsystem destroys a relation in that
subsystem. The read and the nonlinear relation live in different subsystems and never meet.
The contrast cannot show a trade-off between acquiring and disturbing, and it cannot
distinguish "back-action restores the bound" from "supplied zeros decide". By the plan's own
rule ("skip calculation if the outcome cannot discriminate") it should be skipped as
specified.

The informative cases are the ones the plan excludes. With one known slot per site there are
four apparatus preparations. In the mixed one (both currents known) the noise injected into
Z's subsystem is F₁, and ℓ′ records it exactly as g(F₁) at tick 2, while the read in X's
subsystem is masked by ℓ′'s uniform lag. Whether pooled site regions then fall below L is not
decided by parity, and I do not know the answer. The plan's fixed statistic and "no matrix,
extra tick" rule keep that case out.

***

## 2. The four conditions, separately and together

**Three local facts about the stated contact (mine, short proofs).** Let g be a permutation
of 𝔽₅, the lag be c(x) with c injective, the return A(x), the load s = Y_w + ΣB_i(w).

* **L1. Cancelling the old copy at the write is possible iff g is affine.** If
  g(A(x) + s) − c(x) does not depend on x, then for x ≠ x′ the shift h = A(x) − A(x′) is
  nonzero and g(s + h) − g(s) is a nonzero constant in s. Iterating over the prime field gives
  g(nh) = g(0) + nδ for all n, so g is affine. For the doubling rule A(x) = c(x)/2 works. For
  the cube nothing works, even for two occupied values of x.
* **L2. Nothing is lost at the write.** For each x the map s ↦ g(A(x) + s) − c(x) is a
  bijection. The new current is a code of the load keyed by x. Whoever holds x and the
  current holds the load.
* **L3. One parity step earlier, the return resets the actuator for any permutation g.** If
  the return arrives two ticks before the load, with the competing inputs known, the code
  A(x) = g⁻¹(κ + c(x)) − (known inputs) sets the lag to the constant κ. The second read is
  then clean.

Consequences for the conditions:

1. **The schedule decides the answer.** The plan fixes the return at the same tick as the
   load and requires the copy still in F_{w−1}. That is the one arrangement in which the cube
   cannot cancel (L1) and the affine rule can. Allow the return two ticks earlier and every
   permutation succeeds (L3). The plan gives no reason for the simultaneous schedule. As
   written, the affine and cube outcomes at the contact are known in advance.
2. **R.** Neither necessary for S₀ (bypass, conceded) nor shown relevant (B3). It also carries
   a hidden cost: for a route site to present a clean code of x at a given tick, that site's
   own lag must be known or itself a function of x. The route needs its own ready slot.
3. **E₀, E₁.** These are near-consequences of S₀ (a strategy that tolerates a late command
   tolerates an early one, given a place to hold it), so as antecedents they only exclude
   trivial failures. They are not redundant with S₁. Under L1 and L2 both early strategies for
   the cube already need a keyed decoder with a ready output, so E₀ and E₁ presuppose the same
   resource S₀ is about. If the witness installation supplies that decoder for the early
   cases, S₀ follows by ordinary processing; if it does not, E₀ and E₁ fail and the
   installation does not qualify.
4. **S₁.** The plan's definition is good and should be kept: the same inlet with one slot
   known instead of uniform. It makes "one extra calibrated symbol" a preparation statement.
   Note what it implies for S₀: the unprepared carrier is then an independent uniform symbol
   in permanent contact, and it will kick its neighbours as the readers' uniform slots did in
   A. S₀ must hold for every value of it.
5. **Jointly.** I could not exhibit an installation meeting all four, and I could not show
   none exists. That is the content of B2.

**A missing necessity condition, which is also the generic classical answer (mine).** In a
closed installation the global update is a bijection. With N slots, U of them uniform and
independent and K = N − U known, the state at every tick is uniform on 5^U states. If a
service requires, at some cut, b slots in fixed ready values and r slots that are functions
of other slots (copies), then b + r ≤ K. Replacing a calibrated symbol by an unprepared one
lowers K by one. So:

* S₁ can hold and S₀ fail exactly when the service's peak demand for copies and ready slots
  uses the whole stock. No return can beat this count.
* A return can only help reach the count, by uncopying a redundant copy and freeing its slot.
  That is reset with side information, a standard result of reversible computing, and the
  cumulative-access table already has a result of this shape for L6.
* The service requires an archive of x, a copy in the actuator and a reported first act:
  three carriers of one symbol. Two ready slots were spent on redundancy before the second
  contact. "Zero extra symbols" therefore depends on whether those two are in the declared
  stock.

***

## 3. Hidden physical assumptions in the return path

| Question | Finding |
|---|---|
| Extra calibrated memory | Yes. The archive is a third carrier of x; the route site needs a known or x-determined lag to deliver a clean code (2.2). |
| Holding | Under permanent reciprocal contact a site does not hold a value. It holds one only while its neighbour sum is known, and then as an alternating ±value. A persistent archive that is also reachable is an unstated configuration requirement. |
| Synchronization | The return must arrive on the right parity and tick. One step early or late changes the outcome (L1 against L3). The clock is in the "common stock" and is doing real work. |
| Copy against move | For the cube, g∘g is the identity. A ready pendant reading a site with no other input takes the value and leaves the source at a known constant: the first read moves the record instead of copying it (**mine**, two-site case only). A persistent archive plus an actuator copy needs a further ready slot. |
| Delivery independent of recovery | Not with the stated tests (B3). Archive and copy are the same function of x on the support. |
| Continuous availability | Not established and unlikely in a native installation; challenges at w and c and the reread at v each need the archive undisturbed by its own contacts. |
| Restore or redistribute | Redistribute, always, in a closed installation (the count above). A slot becomes ready only because a redundant copy elsewhere is given up or because the dependence moves to another site. |
| Repetition without replenishment | Impossible if each cycle archives an independent symbol: each needs a slot from a finite stock. With an unbounded exterior the question becomes the inflow of known slots, which is the sourcing question itself. |

***

## 4. Scientific significance

**Can it advance sourcing?** The question can. This design cannot: B1 and B2 make its likely
outcomes a stop at admission or a result about granted hardware, and B4 makes the pendant
contrast a confirmation of a parity argument.

**What would be a genuine restriction or a closed route?**

* A proof that, in the native class, every route delivering a clean code of x to an
  actuator consumes at least one known slot of its own. Then return relocates the requirement
  and cannot replace a calibrated symbol. That would give the sourcing gate a conservation
  law.
* A native installation, however small, in which an actuator is reset from a held record
  with no net loss of known slots while the record survives. Then renewal exists for every
  permutation rule and sourcing reduces to the supply of the first ready slot.
* A deficit below L with one known slot per apparatus site in the mixed pendant case. That
  would close the physical arm of H5 against the cube.

**What separates it from generic classical information processing?** As designed, nothing:
the count in section 2 and reset with side information answer the service-level question for
any reversible system. The part specific to OI is narrow and real: additive inputs inside g,
the lag subtracted outside, two parity subsystems, and one known slot per site. Whether those
four features let a native apparatus *attain* the generic count is the question worth an
hour.

***

## 5. Programme alignment

* **A.** The plan correctly takes over the timely key and the late clue. It does not use A's
  structural lesson: fix parity and symmetry first, then choose the statistic. B4 repeats A's
  defect in a smaller instance.
* **B.** Without a native witness F1 becomes B again. L2 is the physical map the plan says
  would be needed to relate a lag to B's hidden orientation: the lag is the key of a keyed
  code.
* **H1, H3, H5.** L1 is the contact-level form of "affine copy allows release". L1 against L3
  is "timely information is decisive" at a resolution of one tick. H5's physical arm is
  touched only by the excluded mixed pendant case.
* **D.** I see no load-bearing connection. D's obstruction is about one coherent description
  of two ordered returns in a model with supplied phases. F1 is classical throughout and the
  plan says so. A pointer is fine; no outcome of F1 can bear on D.

***

## 6. Smallest substantive change

Keep the question, the definition of an extra calibrated symbol, the paper-only limit and the
stop rules. Change four things.

1. **Fix the class.** Native installations only: a finite graph, the same second-order rule
   at every site, product preparation, "calibrated" meaning one named slot known instead of
   uniform. Drop vacancies, challenges, silence windows and costs from this unit.
2. **Replace the service implication by three statements.**
   (a) L1, L2, L3 for the contact, proved. They take minutes and remove the predetermined
   part.
   (b) The count b + r ≤ K as the necessary condition, proved, with the service's peak demand
   stated.
   (c) Attainability on the smallest native instance: actuator, source, one route site. Can a
   held record reset the actuator with no net loss of known slots while the record survives,
   and at which tick relative to the load?
3. **Add the necessity control.** The same instance with the return route removed.
4. **Pendant.** Either drop it, or state the parity decomposition first and examine the mixed
   one-slot preparation with pooled site regions. The two cases now named should not be
   computed.

**Decision rule, stated before the work.**

| Outcome of (c) | Meaning |
|---|---|
| Every route in the instance needs its own known slot | Return relocates the requirement. A native restriction; sourcing gains a conservation statement. Next: a general proof by parity accounting. |
| Some route resets the actuator at no net cost, record intact, return before the load | Renewal exists for every permutation rule. Sourcing reduces to the first ready slot. The affine and cube rules differ only when return and load coincide (L1). |
| Reset possible only when return and load coincide and only for the affine rule | The affine rule is distinguished at the contact. This joins M2a as a second affine-only property. |
| (b) alone settles the service | Stop. Record the count as the result; it is generic. |

**Stop criteria.** Stop if L1–L3 or the count turns out to be in the corpus already; stop if
the smallest instance needs a part that is not a native site; stop at the first outcome in
the table. No graph search.

***

## 7. Nonblocking suggestions

* State which outcome would change the sourcing gate in the plan's first paragraph.
* Publish the decision rule with the public checkpoint, before analysis.
* The plan is 88 lines of dense requirements for a 15-minute admission. Most of them
  (challenge loads, silence, costs, fair-bit independence) can only be checked against an
  installation that does not exist yet. Defer them to the unit that has one.
* "Known to a named recipient" is a good definition. Add the parity and tick at which it is
  known; L1 and L3 show that this is where the content is.
* Give the witness installation as a graph and a preparation table, not prose.

***

## 8. What this review did not do

No installation was constructed and no case was enumerated. L1–L3, the count, the echo and
the two-site move are short hand arguments of mine and are unchecked by anyone else. The
pendant values in B4 rest on the same sketch as before, with the parity reason added. I did
not establish whether the mixed pendant case shows a deficit, and I did not determine whether
a native route can reset an actuator at no net cost.
