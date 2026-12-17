# Independent review of A (autonomous readers) and B (successive capabilities)

2026-12-17. Analytical review on paper, within the owner's 60-minute authorization. No
computation, no search, no formalization, no new trial.

**Evidence reviewed.**

| | Pull request | Commit | File | SHA-256 |
|---|---|---|---|---|
| A | #1979 | `87f9f07e11132082c7ed6878ac817bc31ea634d2` | `verification/programmes/oi-qm/reconstruction/autonomous-readers-914/RESULT.md` | `b27b920c61eda28f47b17fd6e42c721a505211d1f8e8eb6f44988cb1a5db1177` |
| A | | same | `…/autonomous-readers-914/SCOPE.md` | `d994ccbc795ed68ac1a0a4830429f14323f89ab5df04060c650b0d3cd8206f1e` |
| B | #1980 | `e44b8967393f9add8fb4c1ce73cbc66e349e9ea0` | `verification/programmes/oi-qm/reconstruction/successive-capabilities-914/RESULT.md` | `c56b955c2064fc1b4573a65a15bcc3bb481bd242eb0962bb8d569bd3d64247f1` |
| B | | same | `…/successive-capabilities-914/SCOPE.md` | `b95f52201e4703f102351d9b89a4092545e3c94adda8584c464a00e2dff963ee` |

**Order of work.** I read the two scopes and results, reconstructed both, and wrote down my
verdicts before opening either internal review comment (#1979 comment 7801732835, #1980 comment
7801389951) or the summary on #914 (comment 7801841311). Section 4 compares afterwards.

**Standing.** I wrote the earlier H5 evidence, and the six-site graph A studies is the instance
I proposed in my revision-4 review. I am therefore not a disinterested reviewer of A's design;
section 8 corrects that proposal. I had no part in B. I did not reconstruct H1–H4; where
section 5 refers to them it uses only their accepted one-line scopes (#914 comment 7786409195).
Items marked **new** are mine in this review and have had no check by anyone else.

Notation follows A: five symbols, L = log₂ 5, rule y_i(t+1) = g(sum of neighbours at t) −
y_i(t−1), Z_t, V_t, M_t, F_t the currents of sites 0, 2, m, ℓ, U_t and D_t the sum and
difference of sites 1 and 3.

***

## 1. Verdicts

| # | Claim | Verdict |
|---|---|---|
| A1 | The six-row table of currents (§2) and the two independent uniform triples | **Confirmed.** Every entry re-derived from the rule. |
| A2 | History: target law through tick 3 unchanged, target changed on 4/5 of paired starts, tuple (Z₃, X₃, S, T) uniform, distance 24/25 | **Confirmed**, with every row of the pairing table. |
| A3 | Acquisition at tick 4: each reader at chance (1/5, jointly 1/25) on its tick-3 statistic, with current or own pair | **Confirmed.** |
| A4 | Reference-task optima 2/5, 9/125, 66/625 | **Confirmed.** |
| A5 | Relay at tick 5 succeeds on 1/5; no reliance on a new record shown | **Confirmed.** |
| A6 | Return at tick 6: 9/25 and 13/25 for the cube, chance for the additive drive; 17/25 from (w, j) | **Confirmed**, including both cube tables. |
| A7 | Same-time score ≥ L in every tested cell, both assignments, currents and pairs; partial values I_J, P_J, I_R, P_R | **Confirmed** (k = 0 in full; for k = 1 the `o` row, the `o = 0` count row and both totals). |
| A8 | Physical reading of A3 and A7 | **Scope too narrow to carry the headline.** See 2.2–2.5. |
| B1 | Fixed bijective write C has optimal loss exactly q(C)/2 | **Confirmed.** |
| B2 | Any write and decoder: L ≥ δ and Δ/2 ≤ L + δ, hence Δ/4 ≤ L\* ≤ Δ/2 | **Confirmed.** |
| B3 | Zero loss iff one legal bijection satisfies A_d C = C B_d for both d | **Confirmed.** |
| B4 | Stop at admission | **Justified.** |

I found no arithmetic or logical error in either document. My objections concern what A's
comparison was able to show, not whether its statements are true.

***

## 2. A — reconstruction and challenge

### 2.1 What I re-derived

All 36 entries of the table from the update rule, using only g(0) = 0, g(g(z)) = αz and
g(2g(z)) = 3z. The change of variables to (S, b, n) and (u, T, d). The isolated-ring values
Z₃⁰ = 2a + 3b, S⁰ = −Z₃⁰, T⁰ = ψ_k(u), and each pairing condition (c = 0; c = f = 0; q = 0;
c = b = 0; c = b = q = 0; c = b = f = u = 0). The cube table of §4 from x/S =
2((1+β)³ − β³)³ with β = b/S, and the direction table of §6 from λj = t³ − 1,
λ(B+k) = 2 − (t+1)³, λR₄ = 2t³ − (t+1)³, w/λ = 2(λR₄)³ − t, λr = (w/λ)³ − λj. From these the
multisets {0,2,2,3,3}, {0,1,3,3,3}, {0,1,1,3,4}, {0,1,2,4,4} and the successes 9/25, 13/25,
17/25, 9/25. Every cell of the status table of §7.

### 2.2 The two triples are the two parity subsystems, for all time (**new** as a statement)

The graph is bipartite with classes P = {0, 2, m} and Q = {1, 3, ℓ}. For a second-order rule on
a bipartite graph the variables {P at even ticks, Q at odd ticks} and {P at odd ticks, Q at
even ticks} never interact, for any g. With a product preparation they are independent at
every tick, not only through tick 6. A's two triples are these two subsystems. The bare
four-ring is bipartite too, and the same decoupling applies there.

Consequences that hold at every tick:

1. Z_t and X_t = Z_{t−1} always lie in different subsystems.
2. A reader current F_t lies in the subsystem of X_t, and M_t in the subsystem of Z_t.
   The **primary** current assignment, H(Z_t | F_t) + H(X_t | M_t), therefore conditions each
   target on a variable independent of it by construction. It equals H(Z_t) + H(Z_{t−1}) at
   every tick. It cannot detect anything.

### 2.3 Sites 0 and m are twins, and that fixes most of the remaining cells (**new**)

Sites 0 and m have the same neighbours, {1, 3}. A notes that e_t = Z_t − M_t obeys
e_{t+1} = −e_{t−1}. Two further facts follow for any g:

* Sites 1 and 3 see only Z_t + M_t. Nothing outside {0, m} ever depends on e.
* e_even = ±k is known. e_odd = ±(a − c) is uniform and independent of Σ_t = Z_t + M_t and of
  every variable outside {0, m}, at every odd tick.

So at even ticks m is an exact duplicate of the target's current. It did not acquire it by a
read: it is driven by the same inputs and started from a known current. At odd ticks the
target's current is Z = (Σ + e)/2, and no data outside the joint pair (0, m) carries any
information about it, ever. For m alone, H(Z_t | M_t) = H(Σ_t) at odd t.

Applied to the status table of §7, for every tick and not only those tested:

| Column | Value | Why |
|---|---|---|
| Primary, currents | H(Z_t) + H(Z_{t−1}) ≥ L | 2.2; odd-tick Z is uniform |
| Reversed, even t ≥ 2, currents or pairs | exactly L | duplicate gives Z_t; e hides Z_{t−1} from ℓ |
| Primary pairs, odd t ≥ 3 | exactly L | m's lag gives Z_{t−1}; e hides Z_t from ℓ |
| Reversed, odd t | H(Σ_t) + H(Z_{t−1} \| ℓ data) | not fixed by symmetry |
| Primary pairs, even t | H(Z_t \| ℓ pair) + H(Σ_{t−1}) | not fixed by symmetry |

In the last two rows Σ at an odd tick is independent of m's other slot by parity, so a deficit
needs Σ at an odd tick to be non-uniform. Through tick 5 it is a + c, b and 2g(A) − b, all
uniform. Hence no cell through tick 6 could have
shown a deficit, and the first tick at which this graph can test the bound at all is 7, which
was outside the declared window.

A's statement "the proposed entropy bound survives at every tested tick" is true. Its
evidential weight for the question it was built to answer is close to nil: of the 30 cells, 5
are trivial at tick 1 (X₁ = k), 15 are decided by the two symmetries for all time, and the
other 10 are decided by the uniformity of Σ through tick 5. The comparison did not fail to find a deficit; it could not have found one.

### 2.4 The readers do acquire, exactly, at tick 2 (**new** emphasis)

From the table, F₂ = g(V₁) − F₀ = g(b) and M₂ = g(U₁) − M₀ = g(u). Both are exact records of
the tick-1 statistics, because F₀ and M₀ are the readers' known slots. A uses this in passing
(m's lag p gives X₃ at tick 3) but its headline does not say it.

For any reader, F_{t+1} + F_{t−1} = g(V_t). Hence

    F_{2n} = g(V_{2n−1}) − g(V_{2n−3}) + … ± g(V₁) ∓ F₀ .

A permanently coupled two-slot site holds the alternating sum of everything it has read on
that parity. The first read is clean because F₀ is known. Every later read is masked by the
earlier ones. The loss at tick 4 is therefore not a failure of acquisition under reciprocal
coupling as such. Each reader was given one known slot, the first contact spent it on a
tick-1 statistic, and the statistic of interest arrived two ticks later. "Each write loses
the value needed to decode it" is accurate for writes after the first and should be stated
with that qualification.

### 2.5 The disturbance is the apparatus's own unknown slots

A's pairing table already contains this: the whole ring matches the isolated ring through
tick 2 exactly when c = f = 0, and the target through tick 3 exactly when c = 0. Here c and f
are the readers' uniform previous slots. The change on 4/5 of starts and the distance 24/25
measure the noise the readers were prepared with, injected at first contact. They are not a
measure of the back-action of a read.

**Sketch, new, unreviewed, outside A's four settings.** Replace the two readers by a pendant
path 2 – ℓ – ℓ′ with all four apparatus slots known and equal to zero, the ring prepared as
in N1. Then F₁ = 0, so the subsystem carrying X₃ and T is exactly the isolated one and
T = ψ_k(u). In the other subsystem F₂ = g(b), ℓ′ copies it as G₃ = αb, and
F₄ = g(S + αb) − g(b). At the single cut t = 4 the apparatus {ℓ, ℓ′} determines b, then S,
then X₄ = Z₃ exactly, while the previous slots of sites 1 and 3 give T and hence
H(Z₄ | T) = 4/5 bit for the cube with k = 1. The score is 4/5 bit, below L, with disjoint
sites, permanent reciprocal coupling, no switch and no conditioning. For the additive drive
the same construction gives exactly L. If the apparatus is instead prepared with one known
slot per site, the read of Z₃ needs the two apparatus slots of one parity subsystem to be
known (ℓ's current and ℓ′'s previous slot). The two slots of the other subsystem are then
uniform and randomize V₂, which removes the relation between T and X₃. For that preparation
the score with the same regions is exactly L at t = 4 and at least L at t = 3. I did not
follow the other three one-slot preparations beyond noting that each leaves a uniform slot
in the path of the read or of the kick.

I offer this as the reason for the recommendation in section 7, not as a result. If it
stands, A's negative finding is a statement about readers holding one known slot each, and
the governing variable is the number of known apparatus slots in each parity subsystem.

### 2.6 Wording

* The title and the first bullet read as general. The tested statement is: two readers with
  one known slot each, on this graph, for statistics at tick 3 and later.
* "History" should say that the change is produced by the readers' uniform slots (2.5).
* "Same-time comparison" should say that the primary current column is independent by parity
  and that the reversed even column and the primary-pair odd column are fixed by the twin
  symmetry (2.2, 2.3).
* A's §8 already limits the result correctly ("extending memory, providing a selector,
  changing timing, changing preparation or choosing another graph changes the test"). The
  summary lines should carry the same limit.

***

## 3. B — reconstruction and challenge

**Upper bound.** For a bijective C and fixed d, the word y has exactly two equally weighted
sources, x with h = 1 and u = C⁻¹A_d C x with h = 0. Both carry the z of y, so their targets
agree iff T_{d0}u = T_{d1}x, that is A_d C x = C B_d x. A disagreement costs one of the two
rows whatever the reply; answering for h = 0 loses exactly one. Loss q(C)/2. ✓

**Lower bound.** For any write E, members of one fibre of E share z and give the reader the
same word, while T_{dh} is injective and keeps z, so their targets differ. At most one member
of each fibre succeeds, for each (d, h), so L ≥ δ. Keeping one preimage per used word and
matching discarded inputs to unused words inside each (z, b) block gives a legal bijection C
that differs from E on δN inputs, so Δ/2 ≤ q(C)/2 ≤ L(C, D) ≤ L + δ ≤ 2L. ✓ The count
"discarded = unused" in a block is correct because E keeps (z, b).

**Zero loss.** δ = 0 forces a bijection, then q(C) = 0 forces both equalities. ✓

**Challenges.**

1. The factor between Δ/4 and Δ/2 comes only from merging writes. Whether a merging write can
   beat every bijection is not decided, and nothing in the document depends on it.
2. |R| ≥ 3 and |Z| ≥ 2 are in the scope but are not used by the proof.
3. Equal orientation weights matter. With weight η on one orientation the loss of a bijection
   is min(η, 1−η)·q(C). The document says so in substance.
4. The result is a property of the supplied permutations. Δ = 0 says that one encoding
   intertwines, for both choices at once, the hidden orientation's action on the stored word
   (A_d) with its action on the reference (B_d). The interesting quantity is the commitment
   cost Γ = Δ − ½(Δ₀ + Δ₁), where Δ_d is the minimum for choice d alone. Γ can be positive,
   for example when B₀ = B₁ and A₀ ≠ A₁ are each conjugate to it by a legal write. But P_{dh} and T_{dh} are
   free inputs. No step uses the update rule, a graph, a preparation class or a two-slot site.
   The bound would be the same for any classical system.

The stop at admission is the right outcome. The more useful question is why the comparison
reached execution: an inequality between an optimum and a minimal mismatch over an
unrestricted family of supplied maps could only ever be a statement about those maps.

***

## 4. Comparison with the internal reviews

Read after my verdicts were fixed. Both internal reviews pass their result, and I agree on
every numerical and logical point they list. Neither mentions the parity decoupling, the twin
symmetry, the tick-2 acquisition, the origin of the disturbance in the readers' own slots, or
the absence of any dynamics in B. These are design observations; the internal reviews checked
that the stated calculations are right, which they are.

***

## 5. Combined implications

**H5 (the trilemma).** Unchanged. N1 and N2 stand as regional facts on the bare ring. A does
not show that reciprocal coupling restores the bound, because its same-time test had no power
(2.3). It does not show that an embedded apparatus can hold the excess either. The physical
arm of H5 is exactly as open as before A.

**Physical measurement sourcing.** Remains NOT PASSED; I agree. A makes the missing ingredient
countable. A clean read at tick t+1 needs the reader's value at t−1 to be known. Keeping the
key that decodes a later read needs a second known slot. A reader with one known slot gets
one clean read at a time fixed by its preparation. What has to be sourced is therefore known
apparatus slots at the right parity and time, and a preparation law must say how many an
observer may have.

**Memory accessibility.** A's catalogue rows give a score of zero for both drives, at tick 6
in one assignment and tick 5 in the other. For the
additive drive this bounds what can be built: if the bound holds for affine rules on every
fixed graph with one known slot per site, as in the H5 record, then no such apparatus can
realise those catalogues under the additive rule. For affine rules the inaccessibility of the
archive is a consequence of the preparation class being preserved. For the cube nothing
comparable is known, and 2.5 suggests the answer depends on the apparatus's known slots.

**H1–H3 as scoped.** A gives one more instance of each distinction, and adds no new one:
retention (the key is overwritten), fresh input against retained correlation (a reader's
later currents are correlated remnants of its earlier reads, not blank slots), delivery
against pooling (the two pairs at tick 4 jointly give T and X₃; neither does alone). H4 is
not touched.

**Successive observational compatibility.** B supplies a criterion (a common intertwiner) and
a quantity (Γ). It has no content for OI until the contacts are derived from the rule. A
suggests the natural instance: the hidden orientation is a reader's uniform lag, and the
committed write is F_{t+1} = g(V_t) − F_{t−1}.

**Emergence of quantum restrictions.** No progress, in either direction. Every restriction
seen in A follows from two inputs: a site holds two symbols, and each site starts with one of
them known. A free catalogue removes the restriction for both drives. In these results the
restriction is put in by the preparation class and is not produced by the dynamics. The one
place where the record contains a dynamical distinction is closure: affine rules keep the
preparation class under evolution and under reads, the cube does not.

***

## 6. Is the method maximizing progress?

In my assessment, no. The work is careful and I found nothing wrong in it. The problem is
what is being selected for.

1. **The gating status has not moved.** A, B and the units they cite each end with the same
   line: sourcing not passed, P-C unresolved. A series in which no outcome can move the gate
   is measuring care, not progress. I know the earlier units only by their scopes, so this is
   an observation about A, B and the pattern of their closing lines.
2. **Instances are computed before their invariants are examined.** A's scope says to examine
   symmetries first, and the author used the parity classes to organise the algebra. The
   consequence, that two symmetries decide the outcome of the same-time test for all time,
   takes a few lines and was not drawn. Some 380 lines of exact values followed. The useful
   content of A is three structural facts (2.2–2.4).
3. **Design is reviewed less sharply than arithmetic.** B's plan was independently reviewed
   and then stopped at admission by a pairing argument. A's instance was mine and was
   degenerate (section 8). In both cases a design question would have caught it: *which
   feature of this setup is specific to OI, and which outcome would differ from that of a
   generic classical system?* If the answer is "none", the unit should not run.
4. **Internal review shares the author's frame.** Both internal reviews confirmed correct
   calculations and missed the same structural points. A reviewer from the same session
   family, given the result to check, will mostly check the result. Independent review is
   cheapest and most valuable at the plan stage, before the hour is spent.
5. **Units are small and sideways.** Sixty- and ninety-minute boxes with protected review
   time produce many conditional records and a large preservation load per unit of science.
   AGENTS.md §A.12 asks for one avenue driven to a wall. The avenue with a wall in sight is
   the affine dichotomy, where a theorem (M2a) already exists.
6. **Private scopes weaken the public record.** Both scopes say the private scope and
   criterion were fixed before analysis. An outside reviewer cannot check that, and A's public
   scope says it is not a claim of independent registration. Publishing the decision rule
   before the analysis costs nothing.
7. **The prose slows verification.** B in particular uses bespoke vocabulary (bookings,
   banks, paid lines, loads) for what is a three-line pairing argument.

Changes I would make: require a symmetry and invariant section before any table; require the
design question of item 3 in every plan review; bring the outside reviewer in at the plan;
prefer one theorem-directed unit to several scenario units; state in each plan which outcome
would change the sourcing gate, and do not run a unit where neither outcome would.

***

## 7. Smallest decisive next investigation

Formed without sight of any successor recommendation.

**Question.** On the N1 ring with a pendant path of at most two sites attached to site 2,
under permanent reciprocal coupling, with no switch and no conditioning: for which apparatus
preparations does a single-cut score with one region inside the apparatus fall below L?

**Why this one.** It isolates the variable that A and the switched calculation of the H5
record leave uncontrolled, the number and parity of known apparatus slots. It is the smallest
change from A that removes both of A's degeneracies (no twin of the target, a reader that can
keep its key). The parity decoupling halves the algebra: each subsystem is followed
separately through tick 4.

**Cases.** Path length 1 (two preparations with one known slot, one with both known) and path
length 2 (four preparations with one known slot per site, one with all four known). Cube and
additive control. Cuts t = 3 and t = 4. Paper only.

**Decision rule, stated before the work.**

* If a deficit occurs with one known slot per apparatus site: an embedded observer obeying
  the preparation rule holds the N1 excess as a record. The cube rule then gives no
  restriction of the quantum kind to embedded observers, and the physical arm of H5 closes
  against nonlinear rules of this type.
* If a deficit occurs only when some apparatus site has both slots known: the bound for
  records is protected by the preparation rule applied to the apparatus, for a nonlinear rule
  as well. "Sourcing" then has a precise meaning, a limit on known slots per site, and the
  next step is a theorem attempt for general pendant apparatus by parity accounting.
* If no deficit occurs even with all slots known: section 2.5 is wrong, and A's negative
  reading is stronger than I credit.
* Controls: the additive drive must give at least L in every case; the bare ring must
  reproduce 4/5 bit at tick 3.

The sketch in 2.5 predicts the second outcome. It is one reviewer's unverified hand
calculation and should be treated as a hypothesis to refute.

**Not recommended as next steps:** extending A to tick 7 on the same graph (the twin symmetry
still hides half the target for ever, so the instance stays degenerate); instantiating B on
abstract contacts; further scenario units whose outcome cannot move the gate.

***

## 8. Correction to my revision-4 review

That review proposed, as the smallest physical question, the ring with a pendant on site 2
and a bridge on {1, 3}, scored on two single apparatus current slots. The proposal was
defective in two ways I should have checked before making it:

* by parity, the pendant's current is independent of Z_t and the bridge's current is
  independent of X_t at every tick, so the assignment I had in mind is vacuous;
* the bridge has the same neighbours as the target and is its twin, which fixes the other
  assignment by symmetry.

A executed the proposal faithfully. The weakness of its same-time test is in my design, not in
its execution.

## 9. What this review did not do

No enumeration, numerical trial or formalization. No reconstruction of H1–H4 or of the units A
cites. For k = 1 I checked the `o` row, one count row and the two totals of §7, not all five
count rows. The sketch in 2.5 follows two cuts and five preparations by hand and has no
second check.
