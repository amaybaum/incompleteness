# Independent plan review — BORN-RESTRICT (`born-selection.md`, lane: Born-law selection, #1059)

Reviewer: independent, non-author. Read-only: no commits, pushes, GitHub writes or workflow runs. Sources read at `origin/main` = `38e8460358ac91c4408cd7b5dde82321aad001bb` (the plan's pin, which is current `main`), and #1059 / #914 comments by `gh api` GET.

## Verdict

**ACCEPT WITH REQUIRED CHANGES.**

The question is legitimate, has not been asked before, and the plan keeps posit (iv) unaltered. But it is mostly settled before execution. Stage 1's corollary, applied to the archived data, already decides four of the six ingredients. The fifth, (I4), reduces to a pointwise check on preparation sets of 2–4 points. The real open question, Stage 3, is under-specified. The labels and controls also need repair before the plan goes to the owner.

## Facts verified

| Plan statement | Source | Check |
|-|-|-|
| $S_c$: $x_3+x_0=c$ (index 3), $x_0+x_1=c$ (index 5), on $E$ | prep-extension `RESULT.md` §2; `check_allocations.py` (`spec == ("sites",(3,0)\|(0,1),"sum")`) | correct |
| $p_0=p_1-p_2+p_3$ on the archived span at all 14 keys | prep-extension `RESULT.md` §3; the `transfer` asserts in `check_allocations.py` | correct |
| "H-prep remains an inherited conditional input" | prep-extension `RESULT.md` §5 table | correct (verbatim) |
| $C_c(t)$ (uniform on $x_0=c$) breaks the identity | prep-extension §3 | correct |
| BORN-GEOM ingredients: zero pair, positive ray, 8 distinct rays, rank 4, no deletion lowers rank, no isolated-ray split, $A$ permutes $(1234)(5678)$, `psd_eq_zero_of_span` | born-geom `RESULT.md` §§1, 3 | correct |
| BORN-GEOM preserved, reviewed, not established | born-geom `PRESERVATION.md` | correct |
| BORN-SELECTION-NEXT stop wording; $27/64$, $27/128$, $(5,5,6)/16$, 32-ring, $\mathbb F_3$ | `BORN-SELECTION-NEXT-RESULT.md` | correct |
| #1059 c.6651648653: "Still paused: the measure analysis" | gh api (amaybaum, 2026-11-05) | correct |
| #1059 c.7510004136: BORN-NAT inconclusive, no AMEND-5; NONCLASS-ORIGIN not authorized | gh api | correct |
| Main Lemma 3 / posit (iv) wording (lines 56, 750) | `papers/Main.md` | correct; see N5 for line 60 |
| #914 row 1e = "Quadratic Born exponent selected"; #1059 lists O3 | #914 and #1059 bodies | correct |

**Reviewer's scratch probe (not evidence; used only to judge the plan's design).** I replayed `rules.build('R4', rule, 'C4', 2, 'E')` and `prep_sets(...)[index]` from the pinned BORN-NAT `comp/rules.py` for all 14 keys. For each $x\in S_c$ I took the site-0 indicator series $a_x(\tau)=1[x_0(F^\tau x)=0]$ and $g(x)=a_0-a_1+a_2-a_3$. Results:
- $|E|\in\{5,6,7\}$ and $|S_c|\in\{2,3,4\}$, with $S_0\cup S_1=E$.
- **$g\not\equiv0$ on both $S_0$ and $S_1$ at every key.** The values are $\{-1,0,1\}$ on $S_0$; $\{-1,1\}$ on $S_1$ for rules 2, 24, 74, 130 and 152; $\{-2,-1,1,2\}$ on $S_1$ for rules 34 and 56.
- The zero pairs found this way match BORN-GEOM §3. For example, at (2,3) the series of $S_0$ are $1111, 1011, 1101$, so the all-ones positions $\tau=0,3$ give rays 1 and 4.

## Findings

### Blocking

**B1. Stage 1's corollary plus the archived data already settle most of the answer. The real question, Stage 3, is under-specified.**
- *What is already decided.* The archived ray of each $(c,t)$ is the uniform law on $S_c$, which has full support on $S_c$. Under a full-support law, an event has probability 1 only if it contains $S_c$, and positive probability only if it meets $S_c$. So the stored zero incidences already show that (I1) holds pointwise, hence for every admitted law. The stored positive values already show that (I2) holds for every full-support law. (I6) holds for every law, as the plan itself states.
  - None of these three is a measurement whose outcome is unknown. Presenting them as Stage 2 findings, or as "testing" posit (iv), adds nothing.
- *What remains.* (I4) is a pointwise check of $g$ on 2–4 points. The scratch probe indicates that the POSIT-CARRIED trigger fires at all 14 keys. Its Stage 3 witness is then trivial: any small full-support perturbation in the direction of $g$ works.
- *Where the content is.* The only real content is whether the quadratic exclusion survives the non-uniform full-support completions. The plan gives this 30 minutes, one rational witness, and the complex field only. Rank 5 also reopens the real case, since $\dim\mathrm{Sym}_3=6\ge5$, and BORN-GEOM covers both fields.

*Required changes:*
- (a) State in §5 that (I1), (I2) and (I6) follow a priori from the full support of the archived law, and record them as such, not as findings.
- (b) Keep the pointwise (I4) check, and report per key the annulling set $\{\mu_c:\sum_\tau(-1)^\tau a_c(\tau)=0\}$ and its dimension (see N4).
- (c) Make Stage 3 parametric over the full-support completion polytope. Its dimension is at most $|S_0|+|S_1|-2\le5$.
- (d) Cover the real field and complex amplitude dimension $\ge3$. Use a stated finite case analysis on the amplitude dimension $m\le5$, the rank-5 analogue of BORN-GEOM §1.
- (e) Preregister the Stage 3 labels with their certificate requirements:
  - "excluded for all full-support completions", with a proof over the parameter set;
  - "admitted for some full-support completion", with an exact witness;
  - "undecided", with the residual system.
- (f) Rebudget Stage 3 accordingly, or explicitly accept a high chance of UNDECIDED at 30 minutes.

**B2. The POSIT-CARRIED label and its text claim more than the evidence supports.**
- Failure of a BORN-GEOM *hypothesis* (rank 4) does not mean failure of the *exclusion*. It means only that BORN-GEOM's proof does not apply. At rank 5, complex dimension 2 is excluded more simply, by dimension. The exclusion could still hold in dimension $\ge3$ by another route.
- The text in §8, "the exclusion at that key is conditional on posit (iv)'s uniform completion", is justified only if some full-support completion is shown to *admit* the representation.
- Stage 3 examines one completion. A single "excluded" completion establishes nothing about the others.

*Required change:* replace POSIT-CARRIED with labels generated from Stage 2 and the parametric Stage 3:
- **ROUTE-CONDITIONAL**: an ingredient fails off the annulling set. The text names the functional and states only that BORN-GEOM's theorem does not apply off that set.
- **EXCLUSION-SURVIVES** or **EXCLUSION-COMPLETION-DEPENDENT**: only with Stage 3's certificate for all full-support completions, or its exact admitting witness.
- **UNDECIDED** otherwise.

Correct §8 to match.

**B3. The classification is not well defined as written.**
- (i) For a linear equality ingredient ((I1), (I4)), invariance over all laws supported in $S_c$ and invariance over all full-support laws are the same condition. The distinction matters only for strict, open conditions: (I2) positivity, (I3) distinctness, and the rank and deletion conditions of (I5).
- (ii) The Stage 1 boundary clause is wrong as stated for $\mathcal F\neq\emptyset$.
  - If $\kappa$ is realised by a full-support $\mu_0$, then $\operatorname{aff}\mathcal P=\mu_0+D_S$. A linear functional constant near $\mu_0$ is therefore constant on all of $\mathcal P$, boundary included. No extra condition is "required as well".
  - For $\mathcal F=\emptyset$ the clause just repeats the main condition.
- (iii) "Generic-restriction-level" enters the decision rule in Stage 2 step 5 without appearing in Q. Its parameter space (the open simplices on $S_0\times S_1$) and its notion of "proper algebraic subset" must be stated in Q.
- (iv) (I3) and (I5) are meaningful only where (I4) holds. BORN-GEOM's $m=3$ branch and its deletion argument presuppose rank 4. They must be classified on the annulling set, not on the whole polytope.
- (v) (I2) must be specified as the *sign* of effect 6 on the third ray. Its value, $1/3$ or $1/4$, is obviously completion-dependent.
- (vi) Q must state that $\mu_0$ and $\mu_1$ vary independently.

*Required change:* rewrite Q and Stage 1 to fix (i)–(vi). Give the ingredient list with its logical dependence: (I4) first, then (I3) and (I5) on the annulling set.

**B4. The detector controls are non-vacuous only against a constant-output detector. They never exercise the case the verdict depends on.**
- **C-detect+** uses the $x_0=c$ sets, whose *uniform average already fails* the identity. $g\not\equiv0$ then follows from the average alone.
- **C-detect−** sets $F=\mathrm{id}$, for which $g\equiv0$ holds algebraically on any set.
- The targets are the third case: the uniform average vanishes, and the question is whether $g$ vanishes pointwise. Neither control shows that the test distinguishes "average zero, pointwise nonzero" from "pointwise zero" under a *nontrivial* $F$.
- **C-shift** ($g\circ F=-g$) is a tautology once $F^4=\mathrm{id}$, which C-replay already asserts. It is a harmless implementation check, not a guard.

*Required change:* add two controls built on the archived $F$ of each key.
- (+) The support $\{x,Fx\}$ for some $x$ with $g(x)\neq0$. Its uniform average is 0 by $g\circ F=-g$, yet the test must return non-identity.
- (−) A support of points with $g=0$ under the real $F$. Examples: the all-zero-series point of $S_0$ at rules 130 and 152, or any point with period-2 pattern $a_0+a_2=a_1+a_3$. The test must return identity.

Both must pass before any (I4) label is generated.

**B5. The adjacencies to NONCLASS-ORIGIN and to the paused part (b) must be put to the owner, not declared clear.**
- *NONCLASS-ORIGIN.* Per #914, it asks for the relationship between native update dynamics, records, *preparation geometry*, *effect geometry* and the emergence of nonclassicality. BORN-RESTRICT studies exactly how the preparation completion, the native update and the effect geometry jointly fix the rank-4 relation (I4). That same relation is the structural feature shared by the 14 LP-nonclassical fragments.
  - The plan is procedurally clear: no LP, no rule-172 comparison.
  - But a ROUTE-CONDITIONAL result would in substance say that the fragments' shared linear relation depends on the uniform completion. That is a NONCLASS-ORIGIN-type statement.
- *Part (b).* The plan places its Goal link in #1059 part (b) and O3, the measure branch. Part (b)'s measure analysis is paused (c.6651648653). The #1059 block names `writer-born` as the designated part (b) writer.

*Required change:* §1 and §8 must present both adjacencies as explicit owner questions:
- whether this unit falls within NONCLASS-ORIGIN or the paused part (b) measure analysis;
- whether a writer other than `writer-born` may carry it.

Add a generated-text guard: no sentence about nonclassicality or its origin.

### Non-blocking

**N1. C-ring and C-LP guard a part of Stage 1 that no verdict uses.**
- Every Stage 2 and Stage 3 classification uses the pure support case $\mathcal F=\emptyset$. The general calibration-family criterion, and the two controls that guard it, are outside the decision path.
- C-ring also claims more than the criterion can deliver. A constancy criterion cannot "reproduce" the *sharp* $27/64$ or the $27/128$ distance; those need the range or TV analysis. Its single-site menu conclusion is also conditional on R-SEL D1 (locality).

*Recommended:* drop the general $\mathcal F$, C-ring and C-LP, and replace them with a direct control of corollary (a). If kept, restate C-ring as reproducing only the selected/not-selected verdicts, and carry the D1 condition.

**N2. Gaps in the §A.41 invariant table.** Add checkpoints for:
- the Stage 3 witness: exact rational weights, strictly positive on $S_c$, exact rank computed;
- the parametric Stage 3 certificate;
- review of the Stage 1 proof, which no computational control can check.

The row "no float type" should also cover the Stage 3 code.

**N3. Plan structure.** The decision rule, stops and budget are otherwise bounded and fixed in advance, with no expected numbers smuggled in. The "five expected to be possible, not assumed" wording is acceptable. The deliverable path follows §A.36. Landing and merge are correctly left to separate owner decisions.

**N4. Anticipated finding: the plan should be designed to report it.**
- Where $S_1$ has two points with $g=\pm1$ (rules 2, 24, 74, 130 and 152, per the scratch probe), annulling the functional forces $\mu_1$ to be **uniform**.
- So at those keys, preserving BORN-GEOM's rank-4 hypothesis at $c=1$ singles out exactly the measure that posit (iv) selects.
- This "the identity holds only for the counting completion" structure is the most informative output the unit can give.
- B1(b)'s per-key report of the annulling set's dimension should capture it, without pre-stating it in the verdict text.

**N5. Posit (iv) framing.**
- Posit (iv) is tested as the object classified and is never altered or adopted (§A.50 item 6 respected). This holds.
- But Main line 60 already states that the hidden prior $\mu_H$ is a realization datum, and that the counting measure is "the default, not a constraint on representations".
- *Recommended:* cite that remark, and phrase every outcome as dependence of the BORN-GEOM result on the *realization prior*. Do not phrase it as evidence for or against posit (iv), which no finite-fragment computation can supply.

## Required changes (summary)

1. Restate (I1), (I2) and (I6) as a priori consequences of the archived law's full support (B1a).
2. Report the per-key annulling set and its dimension (B1b, N4).
3. Make Stage 3 parametric over full-support completions. Cover both fields and amplitude dimension $\ge3$. Preregister its labels and certificates, and rebudget (B1c–f).
4. Replace POSIT-CARRIED with ROUTE-CONDITIONAL and EXCLUSION-SURVIVES / EXCLUSION-COMPLETION-DEPENDENT / UNDECIDED, and correct §8 (B2).
5. Fix the classification definitions, the Stage 1 boundary clause, the ingredient dependence, the sign-only (I2) and independent $\mu_0,\mu_1$ (B3).
6. Add the archived-$F$ detector controls $\{x,Fx\}$ and $g=0$-support (B4).
7. Put the NONCLASS-ORIGIN and paused part (b) / `writer-born` questions to the owner, and add the no-nonclassicality-text guard (B5).
