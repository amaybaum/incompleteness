# Review of `RESULT-AMEND4.md` (BORN-NAT, #1059)

Reviewed at commit `e134add5e2546d270520ce6c198226db8e4bd435` (checked with `git rev-parse HEAD`), record directory `verification/programmes/oi-qm/born/born-nat-1059-20261207/`. The reviewer wrote none of the work. Nothing was re-run except the small read-only checks listed at the end.

## Overall verdict: ACCEPT WITH CORRECTIONS

Every count in the record matches the data, and every certificate I checked holds in exact arithmetic. That includes all 14 Farkas certificates, which I re-checked with my own generator enumeration. The overall reading of the Born question is justified: it is inconclusive, with no compatibility and no selection, and on 546 instances it is undecided because those instances lie outside the scope of the frozen decision procedure. Five wording corrections are blocking:

- **B1.** The stage-5 exclusions are attributed to the wrong rules and given the wrong evidence layer.
- **B2.** The scope of the $p=3$ and $p=4$ exclusions is not stated.
- **B3.** The headline answer of §3 ("no") is stronger than the evidence.
- **B4.** An R4 fragment is called a finding about "OI's effective rule".
- **B5.** A false feature statement in §4 says "direct" is shared by every decided instance.

None of these corrections changes a number or a reading.

## Findings by focus point

### 1. Exclusions of $p=3$ and $p=4$. Verdict: sound with corrections (B1 and B2 blocking)

**What the rules prove.** Take a fragment with extreme rays $\rho_1,\dots,\rho_n$ of the state cone in $Q$ (exact rationals, pairwise non-proportional), map $A$ and effects $E$. The class excluded at $(\mathbb F,p)$ is PLAN §6's representation class: a finite set of amplitude vectors $a_i\in\mathbb F^m$ (any $m$), a linear $B$, and one linear isomorphism of $Q$ onto the span of the images that carries each $\rho_i$ to a positive multiple of $a_i^{\otimes p}$ (symmetrized, over $\mathbb R$) or of $a_i^{\otimes k}\otimes\bar a_i^{\otimes k}$ ($p=2k$, over $\mathbb C$). For odd $p$, AMEND-1 A3's linear $\mathrm{Sym}^p$ convention applies.

- **L-ind** (`comp/frag.py:253-262`, checker `comp/check2.py:478-482`). Any $\le p+1$ pairwise non-proportional real $p$-th powers are linearly independent, and any $\le k+1$ Hermitian ones are. An injective linear map preserves linear dependence. So an exhibited set of $p+1$ rays (over $\mathbb R$) or $k+1$ rays (over $\mathbb C$) that is linearly dependent excludes the class.
  - The rule uses only the rays. It does not use $A$ or the effects, so it excludes even the weaker property "the extreme rays are $p$-th power images", whatever the dynamics or the effects.
  - Over $\mathbb C$ at $p=4$ the subset size is 3. Over $\mathbb R$ at $p=2$ it is 3, and over $\mathbb C$ at $p=2$ it is 2. Three extreme rays of a pointed cone never lie in a 2-dimensional subspace, so L-ind can never fire at $(\mathbb R,2)$, $(\mathbb C,2)$ or $(\mathbb C,4)$. It fires only at $(\mathbb R,3)$ and $(\mathbb R,4)$.
- **L-d3.** At $\dim Q=3$ with at least 4 rays, $(\mathbb R,p\ge3)$ and $(\mathbb C,4)$ are excluded. I re-derived the $(\mathbb C,4)$ case: any three of the $a_i^{\otimes2}$ are independent, so the four Hermitian images are independent, which is impossible in $\dim Q=3$.
- **Layer.** L-ind and L-d3 are paper-level links carried from the first run (`RESULT.md` §3, "Paper links … not kernel-checked"). The certificates verify their hypotheses exactly: the exhibited subset has rank below its size, or $\dim Q=3$ and $n\ge4$. They do not verify the lemmas.

**What fired, from `amend4/certs.jsonl.gz`.** Each of the 534 stage-5 certificates names its rule per pair. I tallied them and re-checked every L-ind subset rank with my own exact elimination.

| Pair | Rule | Count | Kind |
|-|-|-|-|
| $(\mathbb R,3)$ | L-ind, dimension count ($\dim Q=3<4$) | 28 | generic for the shape |
| $(\mathbb R,3)$ | L-ind, exhibited 4 rays of rank 3 ($\dim Q\ge4$) | 506 | instance-specific |
| $(\mathbb R,4)$ | L-d3 ($\dim Q=3$) | 28 | generic for the shape |
| $(\mathbb R,4)$ | L-ind, dimension count ($\dim Q=4<5$) | 20 | generic for the shape |
| $(\mathbb R,4)$ | L-ind, exhibited 5 rays of rank 4 ($\dim Q\ge5$) | 486 | instance-specific |
| $(\mathbb C,4)$ | L-d3 ($\dim Q=3$) | 28 | generic for the shape |
| $(\mathbb R,2)$, $(\mathbb C,2)$ | L-eff | 6 each | see §2 |

The other 18 of the 552 are preserved AMEND-2 readings. All are R1 with $\dim Q\ge10$, so their $(\mathbb R,3)$ and $(\mathbb R,4)$ exclusions cannot come from a dimension count. They rest on AMEND-2's certificates, not on the 534.

**Generic or instance-specific.**
- **Generic.** Exclusion by dimension count applies to every fragment with $\dim Q\le p$ and at least $p+1$ rays, and $(\mathbb C,4)$ is excluded at every $\dim Q=3$ fragment with at least 4 rays: 104 of the 1,132 exclusions of $p\in\{3,4\}$ on the 552.
- **Instance-specific.** The other 1,028 exclusions (992 in the 534 certificates, and the 36 preserved AMEND-2 exclusions at $\dim Q\ge10$) depend only on the linear matroid of the extreme rays. A sufficient condition is a non-triangular 2-face of the base polytope for $p=3$ (four rays spanning 3 dimensions), or a 3-face with at least five vertices for $p=4$. Cones with only simplicial faces, such as cyclic-polytope cones, would not be excluded this way.
- On the polyhedral cones of this grid, which are combinatorially degenerate and have many rays per dimension (up to 840 rays in dimension 20), the condition held on every completed instance.

**Interesting or trivial.** The test is a genuine necessary condition. Four rays spanning 3 dimensions are compatible with $p=2$ (four amplitudes in a 2-dimensional subspace) but not with $p=3$. Its content is narrow, though:
- it is a property of the state cone's ray configuration alone, not of the dynamics or of the measurements;
- the corresponding test cannot fire at $p=2$.

So "$(\mathbb R,3)$, $(\mathbb R,4)$ excluded while $p=2$ is undecided" reflects how far the frozen rules reach and carries no evidence for $p=2$. The record says that this is not selection (§3, last paragraph), which is correct, but it does not say why. "Excluded" read alone, "on all 552", invites the stronger reading that the dynamics disfavour cubic or quartic rules.

**B1 (blocking). Rule attribution and layer.**
- §3, last paragraph. The record says "These exclusions are by the frozen rules L-ind, L-d3 and L-eff; the stage-5 record stores the verdict per pair, not which rule applied". Both halves are inaccurate:
  - L-eff excludes none of $(\mathbb R,3)$, $(\mathbb R,4)$ or $(\mathbb C,4)$, since the code applies it only at $p=2$ (`comp/frag.py:264-269`);
  - `amend4/certs.jsonl.gz` records the rule and the subset for each of the 534.
- §7, "They certify the exclusions in the §3 table", is inaccurate twice over:
  - it covers only 534 of the 552;
  - it gives the certificates a layer they do not have, because the certificates verify hypotheses and the step from hypotheses to exclusion is paper-level. The record states this step for the LP (Minkowski–Weyl) but not for the exponents.

Replace the §3 sentence "These exclusions are by the frozen rules L-ind, L-d3 and L-eff; the stage-5 record stores the verdict per pair, not which rule applied." with:

> On the 534 stage-5 certificates (`certs.jsonl.gz`, which names the rule for each pair): $(\mathbb R,3)$ is excluded by L-ind, on 28 instances by the dimension count at $\dim Q=3$ and on 506 by an exhibited set of 4 rays of rank 3; $(\mathbb R,4)$ by L-d3 on the 28 with $\dim Q=3$ and by L-ind on 506 (20 by the dimension count at $\dim Q=4$, 486 by an exhibited set of 5 rays of rank 4); $(\mathbb C,4)$ by L-d3 on the 28 with $\dim Q=3$. The other 18 are AMEND-2 readings, certified there. L-eff excludes only $p=2$, on 6 instances.

Replace the §7 sentence "Stage 5: 534 exponent certificates accepted on replay. They certify the exclusions in the §3 table." with:

> Stage 5: 534 exponent certificates accepted on replay, and 18 preserved AMEND-2 readings. The certificates verify, exactly, the hypotheses of the exclusion rules: an exhibited linearly dependent set of rays, $\dim Q=3$ with at least 4 rays, or an effect vanishing on two rays. The step from those hypotheses to non-representability is the paper-level lemmas L-ind, L-d3 and L-eff (`RESULT.md` §3), which are not kernel-checked except for L-eff's core, `psd_eq_zero_of_span`.

In §10, add a row:

> | L-ind, L-d3, L-eff (`RESULT.md` §3; first-run text at `43452c9b`) | every stage-5 exclusion | paper-level links in this record's history; lands with it |

**B2 (blocking). Scope of the $p=3$ and $p=4$ exclusions.** After the B1 replacement in §3, add:

> These exclusions concern PLAN §6's representation class at the named $(\mathbb F,p)$ (for $p=3$, with AMEND-1 A3's convention), and use only the extreme rays: they show that no linear isomorphism of $Q$ carries the extreme rays to $p$-th power images, whatever $B$ and the effects. They do not concern the dynamics or the measurements. The corresponding test cannot fire at $p=2$, or at $(\mathbb C,4)$ when $\dim Q\ge4$, since three extreme rays of a pointed cone are always linearly independent. The contrast between excluded $p\in\{3,4\}$ and undecided $p=2$ therefore reflects how far the rules reach, not evidence for $p=2$.

In §7, change "$(\mathbb R,3)$ and $(\mathbb R,4)$ excluded on 552" to "$(\mathbb R,3)$ and $(\mathbb R,4)$ excluded on 552, by the ray configuration alone (§3)".

### 2. The six exclusions of $p=2$. Verdict: sound (scope wording covered by B4)

- **Data.** The 6 are R4 rules 2, 24 and 74 on $C_4$, carrier $E$, at preparation sets 8/9 and 11, with the three-site `eq` preparations (2,3,0) and (3,0,1). Each has $\dim Q=3$, 4 rays and the sub-label `simplex-embeddable`, matching the record.
- **Exact checks.** In each certificate (rule L-eff, effect $(0,1,0)$):
  - the effect's values on the four rays are $(1/2,0,0,1/3)$ or $(0,1/2,1/3,0)$: non-negative, exactly two zeros, not identically zero;
  - the rays have rank 3;
  - the effect is in the stored effect list;
  - that list is closed under $e\mapsto e\circ A$, and $A$ permutes the rays up to positive scaling. I checked both on all 48 stage-5 fragments with $\dim Q\le4$.
- **Validity.** With at least 4 rays at $\dim Q=3$, L-d3 forces a 2-dimensional amplitude space over $\mathbb R$ and over $\mathbb C$ (AMEND-1 A2.3; I re-derived the complex case). The amplitudes of two distinct rays then span it, and a psd form vanishing on a spanning family is zero (`psd_eq_zero_of_span`, kernel-checked). So no nonzero effect of a $p=2$ representation vanishes on two distinct rays. This is the qubit fact that an effect excludes at most one pure state; it is the mechanism of the square control (AMEND-1 A2.1).
- **Generality.** The rule is generic for the shape: it excludes $p=2$ for every fragment with $\dim Q=3$, at least 4 rays, and an effect with at least two zero rays that is not zero on every ray.
- **Scope.** "$p=2$ is excluded over both fields on 6 instances" is correct within PLAN §6's class. The §6 sentence about the 6 overreaches (B4).

### 3. The 14 `nonclassical` readings. Verdict: sound with a non-blocking correction (N1)

- **Independent spot-check, all 14** (`amend3/certs.jsonl.gz`, stage 4, status `infeasible`), with my own exact code, using a different normalization from the checker:
  - each has $d=4$, 8 rays and 9 distinct effects;
  - the rays span $Q$ and the effects span $Q^*$, so both dual cones are pointed;
  - my enumeration of the generators of $C_{\rm eff}^*$ (6) and $C_{\rm state}^*$ (6) equals the certificate's lists;
  - each listed ray is tight on 3 independent facets, so it is extreme;
  - the Farkas vector $v$ satisfies $v\cdot(x\otimes w)\ge0$ for all 36 generator pairs, with $v\cdot\mathrm{vec}(I)=-1/3$ (or $-1/5$ for rules 34 and 56);
  - each certificate's fragment equals the stage-1 record of the same key: rays, effects, $A$ and unit.
- **The step from certificate to "not simplex-embeddable".** Suppose $\mathrm{Id}=\sum_iw_i\otimes x_i$ with $x_i\in C_{\rm eff}^*$ and $w_i\in C_{\rm state}^*$ (`SimplexEmb`, `lean/BornNatStruct.lean:31-33`). Expanding each $x_i$ and $w_i$ in the generators of its cone gives a feasible point of the generator LP. The Farkas vector excludes that point by the trivial direction of Farkas.
  - The expansion needs the enumerated lists to generate the cones. That follows from Minkowski's theorem for pointed polyhedral cones (cited as Minkowski–Weyl), together with the standard characterization that every extreme ray is cut out by $d-1$ independent tight constraints, which is what `_gens_by_enumeration` (`comp/check2.py:409-422`) uses.
  - Pointedness holds on all 14, as checked above. The checker does not assert it.
  - The dependence is stated correctly in substance, and the step is valid.
- **Robustness.** If a true ray or effect were missing from the lists, the computed dual cones would only be larger and the infeasibility would still hold. Only a spurious ray or effect could make it unsound, and the stage-1 certificates and K-replay exclude that.
- **Interpretation.** `nonclassical` means that the accessible fragment, with the operational equivalences defined by its own states and effects, is not simplex-embeddable. The underlying model is a deterministic cellular automaton on a finite set, so the reading is a property of restricted access, not of the dynamics. The record does not claim otherwise.

**N1 (non-blocking).** §7 cites "AMEND-3 §2", which does not exist; AMEND-3's sections are C1–C12. Its "the converse direction" is also ambiguous. Replace "(Farkas vector accepted; the converse direction rests on the cited Minkowski–Weyl step, AMEND-3 §2)" with:

> (Farkas vector for the generator LP accepted, with both generator lists independently re-enumerated; the step "a simplex embedding implies the generator LP is feasible" expands each factor in the generators of its pointed cone, by the cited Minkowski–Weyl theorem, and is paper-level, `RESULT-AMEND3.md` §2, AMEND-4 §D2 item 3)

### 4. Structural comparison with rule 172. Verdict: sound with corrections (B5 blocking, N2 non-blocking)

- **The counts are confirmed.**
  - R4/E on $C_4$: 69 decided.
  - The two-adjacent-site `sum` preparations: 34 decided, 14 `nonclassical`, and 20 `simplex-embeddable` from rules 3, 27, 30, 35, 58, 62, 162, 168, 172 and 184.
  - Of those 34, the 16 with $\dim Q=4$ and 8 rays are the 14 and rule 172 at preparation sets 4 and 7. The other two R4/E instances with $(4,8)$ are rule 30 at its three-site `eq` sets.
  - R4/E on $C_5$: 50 decided, all `simplex-embeddable`, and 14 LP-undecided with the analogous preparations.
- **Rule 172 matches the 14** on every recorded feature: $\dim M=4$, 2 signatures, direct, G1 false, $A$ invertible, record classes (F,F,F). It also matches on two features the record does not list: 9 effects, and 6 generators each of $C_{\rm eff}^*$ and $C_{\rm state}^*$. I verified rule 172's two decompositions exactly ($\mathrm{Id}$ recovered with 21 non-zero coefficients).
- **"No conjunction of the recorded features separates" is supported**, with the rule identity itself excluded from the features, which the wording should say.
- **"Jointly" is supported only in a weak sense.**
  - Rule 172 shows that the preparation kind and size do not determine the reading.
  - Rules 2, 24, 74, 130 and 152 being `simplex-embeddable` at their three-site `eq` sets shows that the rule does not determine it.
  - Since the fragment is a function of (rule, preparation), "depends jointly" adds nothing beyond "neither alone determines it on the decided instances". The rule-dependence rests on the single rule 172, at two mirror preparations.
  - "The property of the rule that decides it" presupposes a property of the rule that decides it, which is not shown. The deciding property is a property of the fragment, namely the relative position of the state cone and $C_{\rm eff}^*$.

**B5 (blocking). False feature statement.** §4 says "Record classes (signed, pt, prep) = (F, F, F); $A$ invertible on $Q$; direct; G1 condition false. Every decided `mixing` instance shares these four." In the merged state, 134 of the 280 decided instances, all in R1 and all `simplex-embeddable`, are not direct. The other three features are shared by all 280. Replace with:

> Record classes (signed, pt, prep) = (F, F, F); $A$ invertible on $Q$; direct; G1 condition false. Every decided `mixing` instance shares the record classes, invertibility and G1 false; the sum is direct on all decided R3 and R4 instances and on 10 of the 144 decided R1 instances.

**N2 (non-blocking).** Replace "So, on the decided instances, no conjunction … is simplex-embeddable. Nonclassicality depends jointly on the rule and on the preparation set, and the property of the rule that decides it is not among the recorded features." with:

> So, on the decided instances, no conjunction of the recorded features other than the rule's identity (family, graph, carrier, preparation set, record function, $\dim Q$, number of rays, record classes, invertibility, directness) separates the nonclassical instances from the simplex-embeddable ones: rule 172 shares all of them, and also the number of effects and the generator counts of both dual cones, and is simplex-embeddable. On these instances neither the rule nor the preparation set alone determines the reading: rule 172 is simplex-embeddable at the same preparations, and rules 2, 24, 74, 130 and 152 are simplex-embeddable at their three-site `eq` preparations. The separating property is one of the fragment's geometry and is not among the recorded features.

### 5. Coverage accounting. Verdict: sound

I recounted every table from `amend4/stage4.jsonl`, `amend4/stage5.jsonl` and the merged state, using the record's own §11 script. Everything agrees.

- **Stage 4 (this run).** 281 done (R1 73, R4/E 31, all `simplex-embeddable`), 145 at the CPU limit (112, 33), 32 resource-limited (28, 4), 4 stopped and 62 not run. Its CPU is 11,000.15 s against the 11,000 s cap.
- **Stage 5.** 534 done (R1 350, R3 8, R4/X 20, R4/E 156) and 14 at the CPU limit (R1). The §2 family table matches in every cell: R1 368 completed is 350 plus the 18 preserved; the totals are 280, 250, 32, 4, 552, 14 and 6.
- **§4 and §5 tables.** Both match: 266/14/286; 6/260; 14; 268/14; 4. The 272 split is R1 224, R4/X 11 and R4/E 37.
- **The 546.** This is $552-6$: 22 at $\dim Q=3$ with 4 rays, where L-eff does not fire, and 524 with $\dim Q\ge4$.
  - The routine's domain is $\dim Q=3$ with at least 5 rays (AMEND-1 A2.3; `routine`, `comp/frag.py:290-294`). `decide` reads `yes` or `no` at $p=2$ only by an exclusion rule, a closed-form certificate (controls only) or the routine (`comp/frag.py:391-418`).
  - The merged state has 0 instances in the domain. The stage-5 dimensions are 28 at $\dim Q=3$, all with 4 rays, and the rest from 4 to 28; the 18 preserved have $\dim Q\ge10$. The record's reason is accurate.
- **Completed versus decisive.** The record keeps "test completed" (552) apart from "head decided" (6) in §2, §3, §5, §7 and the verdict. The generated text's "routine 150" counts out-of-domain instances, and §8 explains this. `run.log` says "stage 5: 548 of 548 tasks done", while 14 of those tasks ended at the CPU limit. The record's 534 is correct, and the log's "done" means "ended".

**N3 (non-blocking).** The §2 CPU items sum to 24,696.7 s, but the total is 24,706.9 s (`sched.json` `total_cpu`). Add a row "Scheduler (parent) | 10 s", or state that the total includes the parent's CPU.

### 6. The overall verdict. Verdict: sound with corrections (B3 and B4 blocking)

The inconclusive outcome for the Born question is justified: no certified $p=2$ representation exists on any instance, and no `Born-type candidate`. Its cause is stated correctly as a limit of decidability, not of resources. The cause was already fixed by the stage-1 sizes, since no candidate lies in the routine's domain. The generated classicality verdict, native `mixing`/`nonclassical`, rests on the 14 certified readings through the paper-level Minkowski–Weyl step. That is stated, and "native" is the plan's admission term (PLAN §3). Neither the record nor the generated text derives any extrapolation from finite tests or presents compatibility as a derivation.

**B3 (blocking).** §3's answer "On the evaluated instances, no." is categorical, but on 546 of the 552 completed tests $p=2$ is undecided. The evidence shows that $p=2$ is not shown to be distinguished, not that it is not distinguished. Replace "On the evaluated instances, no. No instance shows $p=2$ distinguished, and the record does not show it compatible on any instance." with:

> Not shown on any evaluated instance. On 6, $p=2$ is excluded together with every other tested exponent; on 546, $p=2$ is undecided while $(\mathbb R,3)$ and $(\mathbb R,4)$ are excluded; on 14 there is no exponent reading. The record shows $p=2$ compatible on no instance.

**B4 (blocking).** §6's last bullet calls the 6 exclusions "a finding about OI's effective rule for that fragment" and says they close "the Born route". R4 is a family studied as a mathematical object that departs from posits (xiii) and (xi) (PLAN §3, "Posit departures"). The sentence turns a result about a studied model class into one about OI. Replace "It is a finding about OI's effective rule for that fragment (PLAN §6 Reach) and closes the Born route only for those 6." with:

> In PLAN §6 Reach's sense it is a finding about the effective rule of those R4 fragments (a rule family that departs from posits (xi) and (xiii), PLAN §3), and it closes $p=2$ representability, within PLAN §6's class, for those 6 fragments only. The exclusion holds for every fragment with $\dim Q=3$, at least 4 rays, and an effect vanishing on two rays and not on all.

### 7. Other points

- **N4 (non-blocking).** §4 calls the 14 "6 distinct (rays, effects) fragments (AMEND-3 §3)". The reference should be `RESULT-AMEND3.md` §3, line 113; AMEND-3 has no §3.
- Nothing else in the record is a scientific or mathematical error. The rest is consistent with the data and the frozen rules: the controls narrative (§1), the memory figures (§9) and the §8 per-family clauses.

## What I checked and how

- **Head and frozen code.**
  - HEAD equals `e134add5…`.
  - I read the record; PLAN §3, §4, §6 and §7; AMEND-1 A2 and A3; AMEND-3 C5 and C6; AMEND-4 §D2 and §D8; `RESULT.md` §3; and `RESULT-AMEND3.md` §2 and §3.
  - I read `comp/frag.py` (`exclusion`, `routine`, `decide`), `comp/check2.py` (`_check_exponent`, `_check_lp`, `_gens_by_enumeration`) and `lean/BornNatStruct.lean` (`SimplexEmb`, `simplexEmb_of_lp`; `BornNatStruct.out` lists only `propext`, `Classical.choice` and `Quot.sound`; the file contains no `sorry`).
- **Recounts.**
  - I ran the record's §11 script once (read-only; a few seconds) and tallied `stage4.jsonl`, `stage5.jsonl` and `sched.json` directly.
  - I tallied the rule recorded per pair in all 534 stage-5 certificates.
- **Exact checks, Python fractions, my own elimination code.**
  - All 14 Farkas certificates, with independent generator enumeration, pointedness, ray extremality and fragment identity against stage 1.
  - Rule 172's two decompositions.
  - Ranks of all 506 and 486 exhibited L-ind subsets, and the hypotheses of all 28 L-d3 readings.
  - All 6 L-eff certificates, with effect closure under $A$ and ray permutation on the 48 fragments with $\dim Q\le4$.
  - Feature tables (directness, record classes, sizes) from the merged state.
- **Not done.** I did not launch the search, the controls or the replay. I did not check the 18 preserved AMEND-2 exponent certificates, or effect closure for $\dim Q\ge5$; an attempt at the latter was stopped as too slow. The paper lemmas L-ind, L-d3 and L-eff were re-derived on paper, not formally.
