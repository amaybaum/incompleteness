# Independent review: S5 synthesis, S4 inputs and the correction proposal (#1694)

- **Objects reviewed.** Three files in
  `verification/programmes/gauge/oi-gauge-unification-1694-20261201/` at
  `3ac7681854a50453b0f669fb7525c968a749b9fe` (branch `research/gauge-unif-1694-20261201`):
  - `GAUGE-S5.md`;
  - `GAUGE-S4.md`, spot-checked;
  - `GAUGE-CORRECTIONS-PROPOSAL.md`.

  `GAUGE-S2.md` was also read, because S5 relies on it. Corpus references are to `main`
  `29e3f44b`.
- **Reviewer.** A non-author session, the same reviewer as for the plan, S1 and S3. It wrote none
  of these files. It worked read-only: no build, computation or GitHub write.
- **Owner records read.** #1694 comments 7309074522, 7309633108 and 7310007289.

## Verdict

- **S5 synthesis (with the S4 inputs): ACCEPT WITH NITS.** Finding 1 must be corrected before S5's
  class statement is reported to the owner. It is a narrowing of wording and leaves the class (c)
  assignment unchanged.
- **Correction proposal: REJECT (revise before it goes to the owner).** Two problems block it:
  - the F6 site list fails §A.25's corpus-wide grep;
  - F2, F3, F4 and F5 each contain a proposed wording that would introduce a new defect or change a
    meaning without evidence.

  All fixes are local.
- **Reading of "levels".** The plan supports S5's reading (QM, gravitational and SM levels). No
  owner decision is needed to apply it, but the owner should be told explicitly, because the
  headline class depends on it (finding 3).

## Part 1: GAUGE-S5.md

### Q5a: the seven maps

| Map | Check | Result |
| --- | --- | --- |
| M1 `F_dil` | S2 Prop. 4.2 checked. Conjugation transports the canonical dilation. `P_{σ∘τ} = P_σP_τ`, and S1 Lemma 4.2(a)'s normal form transfers. Faithful on (i)/(i′) because `P_σ = 1 ⇒ σ = id`. A unimodular diagonal permutation matrix is `1`, so the image meets the visible diagonal and scalars only in `1`. Not defined on (J). | correct; nit 6 (image incomplete for (iii)) |
| M2 | S2 Prop. 4.1: an assignment that factors through `D_I` is constant on S1 morphisms. | correct |
| M3 Prop. 9.5 | Restriction `D^coh →` one channel; `θ = id`; kernel everything. | correct |
| M4 nested restriction | `Tr_{V'∖V}Φ^{V'}_t(ρ⊗ρ_{V'∖V}) = Φ^V_t(ρ)` for product priors; composition by associativity of partial traces; non-injectivity by S1 E6. | correct ("kernel" is used loosely for a map of data) |
| M5 symmetry descent | `S_V⊗S_H ↦ S_V` is defined only up to a scalar (`λS_V ⊗ λ^{-1}S_H`). | nit 7 |
| M6 hidden `A6-cov` → (i) | Rests on S4 Lemma 3.1 / Prop. 3.2, checked below. Injective for a nontrivial alphabet. | correct |
| M7 → Theorem 5 stabilizer | Trivial, from S4 Prop. 5.1. Its scope is "observer-level objects built from `D_I`", which must be carried. | nit 8 |

### Q5b: the §19 table, in both directions

- **Substratum row.** Correct in both directions. Soundness is S1 Prop. 4.3. Completeness fails at
  `D^coh` by S1 Prop. 4.4, as corrected to non-exhaustion and now worded that way in S5 §7 item 1.
  Completeness holds for hidden unitaries at `D^bw` (`Sub:280`, K).
- **QM row.**
  - The soundness direction is correct: every C freedom is invisible at its own datum (S2 §3.4).
  - Completeness is conditional. At continuous time it holds from H-BG or (G4), and it fails at
    discrete time (S2 Prop. 3.2).
  - I checked S2 Example S2-1 by hand. The gaps `{1,2,3}` and `{1+2π, 3, 2π−2}` are distinct and
    nonzero, the propagators agree at integer times, and the gap sets differ. G1ₛ preserves gap
    sets up to sign, so `H'` is outside the orbit. Correct.
  - I checked S2 Prop. 3.3 (cycle structure of a permutation). Correct.
- **Gravitational row.** Correct in substance. "Fails" should read "no instance in the
  constructions tested" (nit 9).
- **SM row.** Overstated; see finding 1.

### Q5c: bridge conditions

The bridge conditions are accurate. They correctly record:

- the continuous-time interpolation, as not supplied;
- H-BG and (G4), as posited and independent;
- completion existence, as open and owned by #914;
- time-indexed descriptions, as excluded by the owner;
- H-ATT, as withdrawn;
- the A6 interface and Theorem 5's inputs, as posited and independent.

Nothing is introduced only to make a map exist. H-ATT is described as "judged not independently
testable"; S3's corrected §6 says "empty or contradicted for every record datum the plan defines".
S5 §7 item 8 uses the corrected wording, and §4 should match it (nit 9).

### P: the owner decision of 7309633108

The decision allows `P` after S1 if its justification, extra consequence and evaluation criteria are
fixed before testing on material not used to formulate it. S5 introduces none, gives reasons, and
states that class (a) "stays reachable … for any future `P`". This is consistent with the decision
and with 7310007289 ("Preserve all three overall outcome classes"). One phrase oversteps: "none
qualifies" asserts a negative over principles that were never formulated. It should read "none is
proposed" (nit 9).

### The ten obstructions

Each obstruction is scoped to its construction (S5 §7 closing sentence).

- **Checked earlier:** items 1, 3, 7 and 8 (S1 and S3 reviews).
- **Checked here:** items 4, 5 and 6 (against S2), and item 10.
- **Item 2.** Should read "do not in general preserve coherent data" (S1 E1 is one counterexample).
- **Item 9.** Should carry Prop. 5.1's scope (nit 8).

## Part 2: the class determination and the reading of "levels"

The plan supports S5's reading: in class (b), "levels" means the QM, gravitational and SM levels.

1. **Class (a)** in the same paragraph (plan §1.2) names "the QM, gravitational and SM levels".
   §0's goal link, Q5b ("level by level", in that list) and #1694's question ("quantum and
   gravitational gauge symmetries … as different manifestations of a single … observational-
   equivalence structure") use the same three.
2. **Class (b)** requires the freedoms to be fibre or orbit structures of maps *into one S1 datum*.
   The S1 structure is the common base of the comparison, not one of the levels being compared.
   Counting the substratum level would compare S1's structure with itself.
3. **Reachability.** S5's argument is correct. Under the wider reading, Structure Prop. 9.5 already
   meets (b) for G3ₛ/G4ₛ: restriction `D^coh →` one channel is a proved comparison map, and the
   inclusion of (i),(iii) in `∼_obs` is a transferred property. So (c) would be unreachable before
   any step ran. That contradicts plan §1.2 ("each reachable") and the owner's "Preserve all three
   overall outcome classes" (7310007289). The same applies to S2's `𝔅` link between substratum and
   QM.

**Owner.** No decision is needed to apply the reading. The plan's text, read whole, fixes it. Because
the headline class depends on it, the report to the owner should say so in one line, as S5 §6
already records ("under the other reading the class would be (b), resting only on Proposition 9.5").

## Part 3: GAUGE-S4.md spot-check

- **Q4a, Lemma 3.1.** Checked against the kernel definitions at the pin:
  - `siteAct g c i = g i (c i)`;
  - `gaugeLink g M i j = g_i ∘ M_ij ∘ g_j^{-1}`;
  - `A6Cov` is `linkF (gaugeLink g M) (siteAct g c) = siteAct g (linkF M c)`, proved for all `M` by
    `a6cov_all`.

  Conjugating the leap `λ_F(p,c) = (c, Fc − p)` gives `(c, gFg^{-1}c − p)`, using additivity of each
  `g_i`. That is `λ_{F_{gM}}`. Correct.
- **Prop. 3.2.** A hidden-supported `g` gives `siteAct g = id_V × σ_g`, which is Theorem 24(i)'s
  form, and the uniform prior is invariant. Correct. The converse is rightly not claimed.
- **Prop. 3.3.** The read-site pattern is unchanged since each `g_i` is invertible. For the
  constant-coupling exit with `M_0 = μ·id`: `g_iμg_j^{-1} = μg_ig_j^{-1} ≠ μ` iff `g_i ≠ g_j`.
  Correct. The identifiers `d4b_not_a6inv_of_nonconstant`, `d4b_symmetric_point` and
  `leap_siteAct` exist.
- **Q4c, Prop. 5.1.** Correct as scoped: S1 morphisms preserve `D_I`, so any object built from
  `D_I` is unchanged. The scope is load-bearing. S4's own Prop. 3.2 notes that hidden-supported
  transformations change the visible–hidden link data (`M_ij ↦ M_ij g_j^{-1}`). So an
  observer-level object built from the *rule* rather than from the data is not covered. S4 §7 states
  the scope; S5 must keep it (nit 8).
- **S4 status.** S4 and S2 are unreviewed. The plan requires reviews only of S1 and S5, so this is
  permitted. S5's dependence on them should be stated in its standing line.

## Part 4: GAUGE-CORRECTIONS-PROPOSAL.md

### Sites verified

- **F1.** `ch02:164` = `FULL:796` is the one unconditional site. `ch02:170` and `ch02:214` are
  already conditional. Of the three `FULL.tex` lines, only `FULL.tex:3552` mirrors the defect;
  `:3572` and `:3885` are the conditional mirrors. The wording is acceptable, subject to finding 11.
- **F2.** `Sub:393`, `Sub:395`, `ch02:200` and `FULL:832` are verified.
- **F4.** `Main:264` is verified.
- **F5.** The listed sites are verified.
- **F6.** The listed sites are verified: `Meth:473`, `477`, `479`, `485`, `489`, `359`; `ch19:234`
  (= `FULL:5306`); `Sub:300`; `ch02:136` (= `FULL:768`).
- **F7.** The ch09 sites are verified (lines 36, 44–80 and 139 use G1–G4 with ch09's meanings).

### Claim/evidence direction

F4's wording narrows correctly, and F6's narrows correctly where applied. F3 and F5 change meanings
(findings 12 and 13).

### F7 as an identifier migration

The flag is correct and conservative. §A.48 item 3 lists claim, posit, hypothesis, condition and
kernel identifiers. Level labels are not named there, so it is arguable whether item 3 strictly
applies. They are manuscript-facing and are cited by records on `main` (for example
`verification/audits/foundations/a1-main-roots-20261118/AUDIT.md` and the unified-ledger coverage
audits cite G-levels). So treating the relabelling as a migration that needs advance owner approval
and an old → new map is the safe course. The record citations must be checked for which scheme they
use before the migration.

## Findings

### S5

**1. (Required correction.) The SM-level negative is stated beyond its evidence: "not shown" has
been turned into "false".**

- **What S5 says.** S5 §6(b) says: "The SM gauge freedom is not a fibre structure of a map into S1's
  data at a fixed interface. It is L at the coordinate datum …". The Q5b SM row says it "fails for
  the SM gauge freedom at S1's data".
- **What S4 actually classified.** Finite-alphabet substratum transformations (`A6-cov` with
  transport is L; global commutant is Y). The SM gauge freedom proper is local transformations of
  the observer-level complex lift with link transport (`cx2_unitary_gaugeLink`). S4 places that
  freedom outside S1's realization class, and no map from that lift to `D_I` is constructed. So its
  kind (C or otherwise) relative to S1's data is not established either way.
- **The fix.** "No factorization of the SM gauge freedom through S1's data is proved: S4 classifies
  the substratum `A6` transformations (L, Y), and the observer-level local transformations lie
  outside S1's realization class with no map to `D_I` constructed." Make the same change in the
  Q5b SM row ("not instantiated at S1's data; observer-level classification open"). Class (b)
  still fails, because it requires a *proved* structure, so (c) stands.

**2. (Nit.) Standing line.** State that S5 rests on the unreviewed S2 and S4. The plan permits this.
The S2 and S4 items S5 uses were spot-checked here and hold.

**3. (Owner information, no decision needed.)** Report the reading of "levels", and the alternative
result (b) via Prop. 9.5 alone, in one line with the class (Part 2).

### S5 nits

**6.** M1's image column lists only hidden permutations in `𝔅`. `F_dil(p_A)` is removal of a
decoupled tensor factor (S2 Prop. 4.2), which is not an element of `𝔅`. State both, as S2 §1 does.

**7.** M5 is well defined only modulo scalars, because `S_V⊗S_H = λS_V ⊗ λ^{-1}S_H`. State it as
`Ad_{S_V}`, or as a map into `PU`.

**8.** §7 item 9 and M7 should carry Prop. 5.1's scope: observer-level objects built from `D_I`, and
the canonical dilation. Objects built from the rule are not covered.

**9.** Wording:

- Q5b gravitational row: "fails" → "no instance in the constructions tested".
- §4 H-ATT row: use S3's corrected "empty or contradicted for every record datum the plan defines".
- §5: "none qualifies" → "none is proposed".
- §7 item 2: "not coherent data" → "not, in general, coherent data".

### Correction proposal

**10. (Blocking for the proposal.) The F6 site list is incomplete under §A.25.**

`git grep` for the phrase family at the pin finds further completeness-reading sites, beyond the
nine in the F6 table. In `papers/Methodology.md`:

- `:43` ("the uniqueness and gauge-classification theorems");
- `:323` ("a gauge-classification theorem");
- `:357` ("The gauge-classification theorem concerns a finite substratum");
- `:427` ("The reconstruction and gauge-classification theorems say there is no such further fact
  … provably");
- `:433` ("gives its representatives by enumerating the relevant transformations, whose
  completeness is open"), which is internally qualified and needs at least a check;
- `:453`;
- `:479`'s second occurrence ("in a way the gauge-classification theorem makes precise");
- `:571` ("the classified gauge freedom").

In the book: `book/ch03-structural-realism.md:84` (= `FULL:947`, "the equivalence class of
substrata defined by the observability condition"), the same phrase as `ch02:136`.

The proposal renames the theorem at some Methodology sites and leaves the name
"gauge-classification theorem" at others. Either propose one name everywhere, or keep the name and
correct only the completeness readings. List every site with its surviving-use count.

**11. (Required.) F1/F2 wording omits premises that the most careful statement carries.**

- `SM:344`, `SM:1394` and `SM:1400` state that the reduction from the stabilizer to the SM group
  "carries the amplitude-scale-gauge and background-independence premises of §4.6, a specified
  charged matter action and the further physical input of Proposition 14a". The F1/F2 wording names
  H-link, H-cust and the charged action only.
- §A.25 step 2 makes the most careful statement the authoritative anchor. Either add the §4.6
  premises, or cite `SM:344` and say why `Sub:294`'s shorter form suffices.
- A further F2-type site is missing: `book/glossary.md:75` (= `FULL:6568`), "Conditionally on
  H-link, the framework derives this gauge group from the stabilizer of a cubic-equivariant
  condensate". It omits H-cust and the charged action.

**12. (Required.) The F3 deletion is not supported by the evidence cited and would remove a true
statement.**

- **What the three sites say.** `Sub:395` says hidden relabelling has "no analog in the emergent
  description". `Sub:292`'s list begins "includes", so its omission of hidden relabelling asserts
  nothing. `Str:662`'s counterpart is at the minimal pure-reference *dilation* level.
- **What S2 shows.** Prop. 4.2(e): S1's hidden permutations meet G1ₛ's visible diagonal only in the
  identity. So at the emergent visible-sector level (G1ₛ, G2ₛ), family (i) indeed has no analog. It
  has a counterpart only in the dilated representation (`𝔅`, hidden factor).
- **The fix.** Scope the phrase rather than delete the item, for example "with no analog among the
  emergent visible-sector freedoms (its dilation-level counterpart is a hidden unitary, [Structure]
  Proposition 9.7)". Check whether `Sub:292` then needs the same scope for consistency.

**13. (Required.) F5's definitional sentence changes what the quotient means.**

- **The proposed sentence** defines `[(S,φ)]/𝒢_sub` as the classes of the relation *generated by
  the families*.
- **What the existing uses mean.** `Sub:300` ("defined by the condition that all observables are
  preserved"), `ch02:136` and `ch03:84` ("defined by the observability condition"), and the Layer-0
  statements `SM:1394`/`SM:1400` ("properties of the equivalence class") read the class as
  observational equivalence `∼`.
- **Why the two differ.** By S1 Prop. 4.4 the generated relation is strictly finer than `∼` at
  `D^coh`. So the proposed definition silently changes which statements the Layer-0 claims make,
  and "partitions … into equivalence classes" no longer denotes the same partition. §A.48 item 2
  says clarity never licenses a changed conclusion.
- **The fix.** Define the quotient by `∼` at the specified interface (Sub:249), with the families as
  exhibited generators whose completeness is open. That is also consistent with F6's corrected
  wording. Otherwise put the choice of reading to the owner explicitly, with the affected Layer-0
  sites listed.

**14. (Required.) F4 leaves the next sentence unsupported.**

- After the replacement, `Main:264` would read "… act as symmetries of `Ĥ_eff`. Gauge degeneracies
  correspond to physically equivalent states and do not affect the phase-locking argument, which
  operates on gauge-inequivalent transition data."
- With the gauge identification removed, "Gauge degeneracies" no longer refers to anything the text
  establishes. The degeneracies these symmetries protect are physical-symmetry (Y) degeneracies.
- **The fix.** Include the following sentence in the minimal change, for example: "The degeneracies
  they protect do not affect the phase-locking argument, which operates on the transition data."
  Grep for "gauge-inequivalent transition data" elsewhere.

**15. (Nit.)** F1: say which of the three `FULL.tex` lines carries the defect (`:3552`); the other two
are the conditional mirrors. All three are regenerated.

## Overlap and scope

- **S5 §9 reporting.** It routes Prop. 4.4 to #914 row 19, S2's interpolation points to
  O-PHASE/LIFT, and classifications to #1049 without decision. Nothing goes to #873.
- **No action on others' questions.** Nothing in S5, S4 or the proposal acts on #914's, #873's or
  #1049's questions.
- **No manuscript edits.** The proposal edits nothing and defers each item to the owner, as the
  instruction "No manuscript corrections are authorized yet" (7309074522) requires.

***

## Re-check: correction proposal revision 2 (`8737c8ff4fb4b98f85fd323c529565821e0c3fc8`)

Same reviewer and limits as above. Only the proposal was re-checked, against `main` `29e3f44b`.

### Verdict: ACCEPT WITH NITS

All of findings 10–15 are resolved in substance. On F4, the writer's departure from my suggestion is
correct, and my suggested sentence was wrong. The remaining points (R-1 to R-5) are wording and
precision nits. None changes a proposed correction's direction, and none needs another review cycle.

### (a) F4: the writer is right

- **What the lemma assumes.** The phase-locking lemma assumes (G1), a non-degenerate spectrum, for
  both Hamiltonians compared (`Main:232`).
- **What `Main:264` already shows.** Its own argument is that factorization-preserving symmetries
  descend to `Ĥ_eff` and are *not* lifted by the partition. So a degeneracy forced by such a symmetry
  remains in `Ĥ_eff`. That happens when the symmetry is non-abelian and acts through an irreducible
  representation of dimension at least 2.
- **What follows.** Once the gauge identification is removed, those degeneracies are physical (kind
  Y) and violate (G1). My suggested sentence ("the degeneracies they protect do not affect the
  phase-locking argument") would have asserted something (G1) excludes. It is withdrawn.
- **The writer's text.** "The partition does not lift the degeneracies they protect, and for those
  degeneracies (G1) remains a hypothesis of the phase-locking lemma." This states exactly what the
  descent argument supports. The second replacement scopes "`Ĥ_eff` satisfies G1 … not by
  typicality" to the degeneracies of the broken spatial symmetries, which is the claim the partition
  argument makes.
- **Grep.** "gauge-inequivalent transition data", "gauge symmetries of the emergent" and
  "symmetry-breaking mechanism" each occur only at `Main:264` in `papers/` and `book/`; the `.tex`
  mirror is `Main.tex:1961`. Main stays self-contained (§A.25; Main-independence rule).

### (b) F5: the group and orbit claim is correct; two precision nits

- **The claim holds.** Fix the interface and take the set of representatives (finite carriers, up
  to isomorphism). The permutations `Π` of that set with `D(Πx) = D(x)` for every `x` are closed
  under composition and inverse, so they form a group. Every pair with equal data is exchanged by a
  transposition in the group, and no element leaves a class. So the orbits are exactly the
  `∼`-classes. The group is `∏_classes Sym(class)`, which makes the claim definitional; that is
  acceptable for a definition.
- **The quotient sites.** Each is correct as written under this definition:
  - `Sub:36`, `SM:1372`, `SM:1394`, `SM:1400`, `Str:56`, `Str:167`;
  - `ch02:126`, `ch02:132`;
  - "partitions … into equivalence classes" (`Comp:254`, `ch14:234`).

  No Layer-0 statement changes.
- **R-1 (nit): "transformations" against "permutations".** The proposed sentence says "the
  transformations of representatives … that preserve its data". Family (iii), as a map
  `x ↦ x⊗A`, is injective but not surjective on the set of representatives. If "transformations"
  admits such maps, the structure is a monoid, not a group, and the "group" sites fail. Write
  "data-preserving permutations of the representatives". Add one clause saying that the families
  are contained in `𝒢_sub` through the permutations their instances induce (for (iii), the
  exchange of `x` and `x⊗A`). That makes `Sub:251`'s "contains the independent families" and
  `Comp:254`'s "includes … decoupled ancillary enlargement" correct in a stated sense.
- **R-2 (nit): "constructively exhibited gauge group".** Under F5 the group is defined, not
  constructed; only its generators are exhibited. F6's proposed `Meth:489` (1) wording,
  "a constructively exhibited gauge group", should read "constructively exhibited gauge
  generators".

### (c) F6: the reversal is correct, but conditional on F5; the site list is not quite complete

- **The reversal is consistent with F5.** `Sub:300`, `ch02:136` (= `FULL:768`), `ch03:84`
  (= `FULL:947`) and `ch19:234` (= `FULL:5306`) define the class, or `𝒢_sub`, by observational
  equivalence. Under F5 that is the adopted reading, and none of them asserts that Theorem 24
  exhausts the class.
- **R-3 (nit): make the reversal conditional.** The proposal's own F5 owner question lists
  `ch19:234` among the sites that need review if F5 is not accepted, while the F6 table marks it
  "no change" without condition. Mark the four definitional sites as "no change, conditional on F5;
  otherwise revision 1's wording".
- **R-4 (nit): the "complete site list" misses three sites outside the stated phrase family.** All
  three are correct under F5, but they should be listed with a disposition:
  - `Str:330` ("OI's gauge group `𝒢_sub` classifies observationally-equivalent substrata within
    OI's structural class");
  - `Meth:435` ("up to a classified equivalence");
  - `Meth:437` ("the gauge group classifying its representatives"; the same paragraph says
    exhaustive classification is open).

  `Meth:333` and `Meth:357` are qualified in place.
- **R-5 (nit): the policy is applied unevenly to statements credited to the theorem.**
  - The proposal changes `Meth:473` (2), where the theorem "classifies". It keeps `Meth:479` (1)
    ("the gauge-classification theorem establishes that observation … cannot reach the substrate's
    gauge equivalence class") and `Meth:427` ("the reconstruction and gauge-classification theorems
    say … provably").
  - Under F5 the facts these state are true *by definition of the class*. Theorem 24 itself
    establishes them only for representatives related by its exhibited families. So the sentences
    credit the theorem with what the definition supplies, which is a residue of the same
    soundness → classification reading.
  - Either narrow them minimally ("… cannot distinguish representatives in the class; Theorem 24
    exhibits families relating some of them"), or state in the table why crediting the theorem is
    acceptable. The owner should see this choice.

### Findings 10–15 from the review above

| Finding | Status |
| --- | --- |
| 10 (F6 grep) | Resolved in substance. Every site I listed is now given a disposition, and the name is kept consistently. The surviving counts are plausible: `git grep -c` finds 10 lines in `Methodology.md` with two lines holding two occurrences each, so 12 occurrences, plus 1 in `Complexity.md`. Remaining: R-3, R-4, R-5. |
| 11 (F1/F2 premises; glossary) | Resolved. Anchored to `SM:344` (§4.4) and `SM:1394`/`SM:1400` (§8.3); I checked the section numbers at the pin. The full premise list is carried. `glossary.md:75` (= `FULL:6568`) is added. The book cross-reference "§2.5, Level 2" points correctly to `ch02:164`, which lies in §2.5. |
| 12 (F3) | Resolved: the phrase is scoped, not deleted, and `[Structure] §9.3` is the correct section for `Str:662`. Nit: the parenthetical "their dilation-level counterparts are the hidden-sector unitary and non-minimal enlargement" is attached to lists that include alphabet change, which has no stated dilation counterpart; at `Sub:292`, hidden relabelling is not even in the list. Write "(for hidden relabelling and enlargement, the dilation-level counterparts are …)". |
| 13 (F5) | Resolved: the quotient is defined by `∼`, and the alternative is put to the owner with its sites. See R-1 and R-2. |
| 14 (F4) | Resolved, with a better sentence than I suggested; see (a). |
| 15 (FULL.tex line) | Resolved: `FULL.tex:3552` is named as the defective line. |
| F7 flag | Confirmed. The records on `main` quoting each scheme are now listed, and frozen records stay unchanged with a mutable successor index, as §A.48 item 3 requires. |
