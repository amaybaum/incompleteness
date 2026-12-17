# F1 revision 2 · Measurement resources and renewal · Independent design reassessment

**Reviewed.** Branch `research/h5-review-handoff`, commit `39c9291ff91c22169e617e7a743baef03f64c4e9`, directory `research/h5-review-handoff/f1-memory-renewal-r2/`: `READ-FIRST.md`, `SHA256SUMS`, `PLAN.md`, `INSTALLATION.md`, `SOURCES.md`. All four manifest entries verify. `PLAN.md` has SHA-256 `b9f0c265f4d68357bbc02476b1e23d902ace2966606800e8852ca0ff7e6e4e1b`, the authorized digest.

**Kind of review.** Analytical design review, by hand. No computation, enumeration, search or formalization was run. No internal assessment of revision 2 was sought or read; the verdict below was fixed first.

**Prior involvement.** The pendant apparatus dropped in this revision was my proposal, and the revision responds to my review of revision 1 (`claude/reviews/REVIEW-F1-memory-renewal-design.md` on this branch). I am therefore judging a design partly shaped by my own recommendations.

**Status of the derivations here.** Every lemma and number in sections 3 to 5 is a single-author hand derivation made during this review. None has been checked by anyone else. They should be verified before anything rests on them. Several overlap with the admission check that the plan assigns to the first 15 minutes of unit A; I carried them only as far as the question "does a standard result predetermine the conclusion" required.

***

## 1. Verdict

**REVISE, narrowly.** The revision is a real improvement: the hardware, the supply, the views, the duties and the prices are now defined, and the plan no longer depends on finding a working installation. Two of my four earlier blocking findings are resolved and one is resolved in form.

Three things still block, and each has a small correction:

1. **The price is fixed by the light cone, almost entirely.** A one-line lemma that holds for every permutation drive forces, in the smallest member, at least 9 of the 10 relevant symbols for first acquisition and at least 11 of the 12 for retention and for joint service. The headline comparison of prices therefore has room for one symbol at most. The question that remains open is a different one: whether any choice of constants in a fully calibrated installation meets the duties at all.
2. **The additive control fails retention in the smallest member for every preparation**, because one integer happens to be divisible by 5. This is arithmetic of the modulus, not a property of additive laws.
3. **The crossed-connection control (unit B) must fail retention for every preparation and every drive.** Its outcome is known in advance, so it cannot attribute anything.

**On F1-A specifically:** authorize it, but with the target restated as in section 7. As drafted, most of its 65 author minutes would be spent re-deriving the cone count. With the restated target it asks a question that I could not settle and that would be worth knowing. The corrections are small enough to be adopted by owner decision without a third full design round, provided the lemmas of section 3 are checked first by someone other than me.

F1-B and F1-C are assessed as prospective stages in section 8.

***

## 2. The earlier blocking findings

| Earlier finding | Revision 2 | Status |
|---|---|---|
| B1. The class of installations was undefined. | A family of permanently coupled graphs indexed by $m\ge3$, a fixed supply rule, fixed views, four duties and a price $K$. | Resolved. |
| B2. Admission would stop because no native installation existed. | Unit A is a necessity question and needs no witness. | Resolved in form. A routine reduction now settles most of what A asks (section 4, N1), which the plan's own first disposition row would treat as a stop. |
| B3. The return condition did not isolate the archive, and there was no necessity control. | A crossed twin removes the short archive path; the design states that a within-support intervention on the archive code is impossible at first arrival and does not demand it. | The concession is correct and welcome. The replacement control is predetermined (section 4, N3). Not resolved. |
| B4. The pendant contrast was decided by parity. | No pendant statistic. | Resolved. |

***

## 3. Reductions found during the design check

Notation. For a site $v$, $a_v$ is its current symbol at tick 0 and $b_v$ its previous symbol at tick $-1$. Colour the bipartite graph with $S$ in colour 0. The **signal sector** consists of $a_v$ for colour-0 sites and $b_v$ for colour-1 sites; it contains $x=a_S$ and $y=b_Y$ and one symbol per site. In the smallest member it has 14 symbols, 12 of them stock:

$$b_{h1},\ a_{h2},\ b_H,\ a_R,\ b_F,\ a_{f2},\ b_{f1},\ a_{d1},\ b_{d2},\ a_{d3},\ b_{d4},\ a_{d5}.$$

**R1. Half the stock is irrelevant.** The installation file states the sector decoupling. Its consequence for the price: the other sector never touches a required record under the product supply, so an optimal stock fixes none of it. The effective range of $K$ is 0 to $3m+3$ (0 to 12 at $m=3$), not 0 to 26.

**R2. A record is one symbol and must be a permutation of the label.** At every required cut exactly one of the two slots in the view is in the signal sector; the other is independent of both labels. So an exact record of $x$ at $(H,t)$ means $z_H(t)=\pi(x)$ for a permutation $\pi$, with no dependence on any free symbol. The installation file says this for the acquisition cut; it holds at every cut. In particular duty $U$ requires $z_F(m+4)=\rho(y)$ with **no dependence on $x$**: release is exact erasure of the first value from the actuator's slot, not only delivery of the second.

**R3. Prior ignorance is automatic in the native law.** $x$ cannot reach $H$ or $F$ before tick $m$, and $y$ cannot reach $F$ before $m+4$ or $H$ before $m+6$. The condition constrains only the permutation relaxation.

**R4. Working stocks form an up-set.** The installation file notes that exact decoding survives restriction of the support. Two consequences it does not draw:

- A duty is feasible if and only if some **fully calibrated** installation meets it: all $3m+3$ stock symbols fixed, with $x$ and $y$ the only free inputs. Feasibility is then a question about a deterministic map of two symbols with $3m+3$ tunable constants. No preparation cost is involved in it.
- The stocks that serve $J$ are exactly those that serve both $H$ and $U$. So $K_J>\max(K_H,K_U)$ can only mean that the cheapest stocks for the two duties are not nested. The compatible-union check is the whole content of that comparison.

**R5. Rim lemma.** Let $v$ be a free signal-sector symbol whose influence first reaches site $j$ at tick $t$ (an $a$-symbol at distance $t$, or a $b$-symbol at distance $t-1$), along a **unique** shortest path. Then for every fixed value of all other symbols, $z_j(t)$ is a permutation of $v$. Proof: induct along the path; at each step the incoming value enters one application of $g$ whose other arguments, and whose subtracted lag, are not yet reached by $v$, and $g$ is a permutation. Consequence: $z_j(t)$ is uniform and independent of everything else, so a record required at $(j,t)$ carries **no** information, not merely imperfect information. Every such symbol must be fixed. The lemma uses only that $g$ is a permutation. It is the same for the cube, for doubling and for any other permutation drive, on any graph.

Because first arrivals at $H$ always fall on the parity of the record cuts, retention over a longer window forces calibration of every uniquely connected symbol in each further shell. The price of exact retention grows with the volume of the backward light cone, for every permutation drive.

**R6. The smallest member, by R5.** Distances give the following symbols that must be fixed.

| Record | Forced by R5 |
|---|---|
| $x$ at $(H,3)$ | $b_{h1},\ b_F,\ a_{f2},\ a_{d1}$ |
| $x$ at $(F,3)$ | $a_{h2},\ b_H,\ b_{f1},\ b_{d2},\ a_{d3}$ |
| $x$ at $(H,5)$ | $a_{d3},\ b_{d2}$ (already forced) |
| $x$ at $(H,7)$ | $b_{d4},\ a_{d5}$ |
| $y$ at $(F,7)$ | none |

The backward cones of the two acquisition records contain these nine symbols and $a_R$, and nothing else. Hence, for every permutation drive:

- $9\le K_P\le 10$. The only undecided symbol is the relay's initial current $a_R$. The upper bound holds because with the whole cone fixed, $x$ arrives along a unique shortest path and R5 itself makes the record a permutation of $x$.
- If retention is feasible, $11\le K_H\le 12$, and if joint service is feasible, $11\le K_J\le 12$. Again only $a_R$ is undecided.
- If release is feasible, $9\le K_U\le 12$.

For general $m$ the two symbols on the delay line at distances $m+1$ and $m+2$ from $F$ lie outside the acquisition cones and are forced by retention at cut $m+4$. So $K_H\ge K_P+2$ for every $m$ and every permutation drive whenever $K_H$ is finite.

**R7. The additive control at the archive.** For $g(u)=2u$ every slot is a fixed linear combination of the initial symbols; the constants chosen for the stock cannot change any coefficient. The coefficient of $x$ in $z_H(m+2)$ is

$$2^m(3m+11).$$

Derivation: the coefficient at distance $k$ along an arm at tick $k$ is $2^k$; at tick $k+2$ it is $(7+3k)2^k$ (the value 7 at the source comes from its two neighbours); the relay contributes $2^{m+2}$ at tick $m+1$; so $z_H(m+2)$ has coefficient $2\big((3m+4)2^{m-1}+2^{m+2}\big)-2^m$. At $m=3$ a direct tick-by-tick count gives the same integer, 160. This vanishes modulo 5 exactly when $m\equiv3\pmod 5$. For those $m$, including the smallest member, the archive's signal slot at cut $m+2$ does not depend on $x$ at all: retention is impossible for every preparation, so $K_H=K_J=\infty$ in the additive control. Modulo 7 the same integer is not zero.

Also at $m=3$ in the additive control, the coefficient of $a_R$ is 20 in $z_H(3)$ (zero modulo 5) and 28 in $z_F(3)$ (not zero), so $K_P=10$ there.

**R8. Where the joint tension sits (cube drive, sufficient condition only).** With everything calibrated, write $B=z_F(m+2)$ and $A=z_{f_{m-1}}(m+3)+z_R(m+3)$. Tracing the first value down the delay line and back gives

$$z_F(m+4)=g\Big(A+g\big(B-z_{d2}(m)+g(e+\eta)\big)-e\Big)-B,$$

where $e$ is a permutation of $x$ and $\eta$ a permutation of $y$. Because the cube on $\mathbb F_5$ is its own inverse, the choice $B=z_{d2}(m)$ collapses the inner two applications and leaves $z_F(m+4)=g(A+\eta)-B$. So release is achieved if the actuator is blank at $m+2$ with that particular value and $A$ does not depend on $x$. Under joint service the relay term in $A$ is $g(\pi'(x)+B)-g(\pi_H(x)+\pi_F(x))+\text{const}$, where $\pi'(x)$ is the retained archive value: the permanently coupled archive feeds the first value back toward the actuator through the relay, and the actuator's own arm must supply the exact opposite at the same tick. I did not determine whether that is possible, and I did not show that this family of solutions is the only one. This is the open question worth asking.

***

## 4. Blocking findings

**N1. The primary quantity cannot carry the conclusion.** The plan's stated decision is whether a second value can be written "at the preparation cost already forced by two first readings" while the archive keeps the first. By R5 and R6 the literal answer is no for every permutation drive, for a reason unrelated to the second write: keeping the archive four more ticks costs two more shells. The refined target, $K_J$ against $\max(K_H,K_U)$, has room for one symbol at $m=3$. The comparison with the unrestricted-permutation baseline is also fixed in advance: one symbol there (the duplicate at cut $m$), at least eleven natively, the difference being masking by unknown neighbours, which the plan lists as an alternative explanation and not as its target.

What the design can still decide is feasibility under full calibration (R4), and that is a capability question. **Smallest correction:** state A's primary target as feasibility of $H$, $U$ and $J$ for the fully calibrated installation, admit R1 to R6 as lemmas to be verified in the admission step, and treat the price only through the symbols R5 leaves undecided.

**N2. The additive control is degenerate in the smallest member.** By R7 it fails retention at $m=3$ for every stock, because $160\equiv0\pmod 5$. More generally its verdicts are residues of walk counts and cannot depend on the preparation. A difference between the two drives at $m=3$ would then be read as "non-additive laws permit retention where additive laws do not", which the arithmetic does not support. **Smallest correction:** either use a member with $m\not\equiv3\pmod 5$ after checking the corresponding coefficient at cut $m+4$ and the release coefficient, or keep $m=3$ and state in advance that the additive verdicts are residues modulo 5 and will be reported only as such.

**N3. The crossed twin is predetermined (unit B).** In the route-removed layout, relay $R_{1-i}$ joins $H_i$ and $F_{1-i}$. The foreign signal $x_{1-i}$ reaches $H_i$ for the first time at tick $m+2$, along a unique shortest path through $F_{1-i}$ and $R_{1-i}$. Cut $m+2$ is a retention cut. By R5 the archive's slot is then uniform and independent of $x_i$. Retention, and therefore joint service, fails in the crossed layout for every preparation and every permutation drive. A signal cannot be calibrated away, so reoptimization does not help. The installation file anticipates that a failed crossed system "may simply suffer an extra unknown operand"; the stronger statement is that it must. **Smallest correction:** cross with a signal-free dummy module whose relevant cone is calibrated and charged, so that each relay receives a known constant in place of the removed input. Then the archive path is removed, the actuator's own echo is kept and no foreign noise is injected.

***

## 5. The six questions in the authorization

**Does a symmetry, invariant or standard result predetermine the conclusions?** Partly. Predetermined: the lower bounds on every price (R5, R6), the comparison with the permutation baseline, the additive control's retention verdict at $m\equiv3\pmod5$ (R7), the crossed control's verdict (N3), and prior ignorance (R3). Not predetermined, as far as I could find: whether any constants make the cube installation retain at the archive through $m+4$, release at the actuator, or both; and whether $a_R$ may be left free. I found no twin vertices, no usable mirror symmetry (the delay line breaks it) and no counting obstruction to joint service.

**Does the calibrated-resource measure capture a physically meaningful limitation?** In a limited sense. It counts the unknown symbols that must be excluded from the backward light cone of the required records. That is a real property of exact records in a permanently coupled reversible medium, and R5 makes it sharp: one unknown symbol on the rim leaves zero information. But the measure grows with the size of the surroundings and the length of the deadline, and lengthening an arm or the delay line raises it without changing the task. It ignores the choice of constants, on which feasibility depends entirely, so the tuning is an uncounted resource. It is all-or-nothing and has no graded version. I would call it a count of required isolation, and I agree with the plan that it should not be converted to energy or work.

**Does the comparison separate generic storage capacity from restrictions imposed by the dynamics?** It separates them trivially and in advance: capacity asks for one symbol, the cone for at least nine. What it does not separate is masking, which every permutation drive shares, from anything specific to a law. The only law-specific content is feasibility under full calibration and the fate of the undecided interior symbols.

**Can a result about simultaneous requirements establish more than the separate costs?** Yes, in one form. If retention and release are each feasible and no single set of constants achieves both, that is a statement about one installation that neither separate result implies. Its interpretation depends on the proof. An obstruction derived from the relay feedback of R8 for a stated class of drives would be a native restriction. An obstruction that rests on the cube being its own inverse on $\mathbb F_5$, or on a residue modulo 5, is arithmetic of one instance. As a price inequality the joint result says only that two cheapest stocks are not nested.

**Does F1-A have value if B and C never proceed?** As drafted, little: its main product would be the cone count. Restated as in section 7, yes: a proof or refutation that a permanently coupled archive and a releasing actuator can coexist under full calibration, with the property of the drive that the argument uses, is a self-contained result about the native law.

**Is the sequence a credible route to physical measurement sourcing?** Not by itself. A and B characterize what must be supplied to a machine that, by R6, is calibrated almost everywhere it matters. C then asks whether the law can supply it, and within the closed class the plan already names the answer's main constraint, conservation of support. With the cone requirement added, a source would have to deliver a calibrated region whose size grows with the retention time. I expect C to end at its own stop rule, "name the missing input and stop for redesign". The sequence is a credible route to a precise statement of what a source must deliver. That is useful, and it is less than a route to sourcing. The status "physical measurement sourcing NOT PASSED" would not move.

***

## 6. The four questions in the reading guide

- *A well-defined necessity question, not already settled?* Well defined, yes. The price part is largely settled by R5. The feasibility part is open.
- *Capacity, incompatible preparations, native restriction; every resource exposed?* Capacity is separated in advance. Incompatible preparations and native restriction are both statements about constants in the fully calibrated corner and are separated only by the form of the proof. The constants themselves are a resource the price does not expose.
- *Archive contribution against feedback and correlations; where is intervention impossible?* The design is right that varying the archive code with the old copy fixed is impossible on working support. The crossed control cannot substitute for it as drawn (N3).
- *Origin of preparation and repeated measurement?* The design can state the isolation a repeatable exact record requires. A conclusion about origin still needs a source outside the closed class, and any claim about an instrument still needs the operational validation listed in the installation file's last section.

***

## 7. Recommended form of F1-A

1. **Admission (first 15 minutes):** an independent check of R1 to R7. If any fails, stop and report; my bounds would then be wrong and this review should be corrected by addendum.
2. **Target:** for the fully calibrated installation, is there a choice of constants meeting $H$; meeting $U$; meeting both? Start from the relay identity of R8. A proof of impossibility, a witness, and a proof that the two sets of constants are disjoint have equal standing.
3. **Class statement:** each claim names the property of the drive it uses (permutation only; self-inverse; a residue of a particular modulus). A claim that uses more than "permutation" is labelled as specific to the instance.
4. **Price:** reported only as the status of the symbols R5 leaves undecided ($a_R$ at $m=3$).
5. **Control:** as corrected under N2.
6. **Scope:** $m=3$ first. A statement for all $m$ is welcome if the argument gives it and is not required.

***

## 8. Prospective stages

**F1-B.** Not ready to be proposed. Its attribution control needs the redesign under N3, and by R4 "attainment" at $m=3$ means finding constants, which is what the restated A already asks. B would have separate content only if A ends with an interval or an existence proof without a witness.

**F1-C.** Its first test, against support conservation, will bind. I would expect it to conclude quickly that a closed installation of this class cannot produce the calibrated cone it consumes, and to name an open boundary or a producer as the missing input. That conclusion is worth stating once, with the cone requirement of R5 attached, and it does not need A or B to finish first.

***

## 9. Optional improvements

- State R3 so that prior ignorance is not listed as a requirement that could fail natively.
- Record that the cube on $\mathbb F_5$ is the single transposition of 2 and 3 and is its own inverse; among primes for which the cube is a permutation other than the identity, this happens only for 5. Any cancellation that relies on it will not carry to another alphabet.
- The plan forbids all computation. In the fully calibrated corner at $m=3$ the three feasibility questions are finite: at most $5^{12}$ constant assignments, far fewer after the cone structure is used. Whether to permit one exact, exhaustive check there, with controls, if the hand argument ends unresolved, is the owner's decision. I note only that the question is of the kind such a check settles and a 65-minute hand derivation may not.
- Unit A asks for every $m\ge3$ under both drives in 65 author minutes. With R1 to R7 admitted the structural part fits; the cube feasibility for all $m$ probably does not.

***

## 10. Limits of this review

Design only. I did not attempt the cube feasibility questions beyond the sufficient condition in R8, and I did not compute the additive coefficients at cut $m+4$ or for release. The bounds in R6 depend on my distance table for the smallest member and on R5; the formula in R7 depends on a short recurrence checked directly at $m=3$ only. Review time used: about 25 of the 60 minutes authorized.
