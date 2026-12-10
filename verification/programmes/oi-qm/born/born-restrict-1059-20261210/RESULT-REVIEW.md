# Independent result review — BORN-RESTRICT (#1059 part (b), bounded)

Independent non-author review of `RESULT.md`, `comp/restrict.py` and `comp/restrict.out` against the preregistered `PLAN.md` and `PLAN-REVIEW.md` at `6962cf26635d8c4d2a6170e3f5915f1375d87afd`. The archived inputs were read from `main` at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b`. The reviewer is read-only: no commits, pushes or GitHub writes.

## Verdict

**ACCEPT WITH CHANGES.** The labels stand: Stage A ROUTE-CONDITIONAL and Stage B EXCLUSION-SURVIVES over $\mathbb R$ and $\mathbb C$ at all 14 keys. The paper proof in §4 was checked case by case and holds. Every exact proof input was reproduced, both with the record's script and with an independent check that imports no record code. No finding changes a label. The required changes concern the authorization record, one paper remark that goes beyond the preregistered class, scope wording and citation precision.

## What was reproduced

- **Digest.** The script was run from a fresh copy of the two archived record directories, extracted from `675c5596` and checked against the tree ids stated in §1, with `python3 -I -B`. Its output is byte-identical to `comp/restrict.out`, SHA-256 `95b221f0c21fc018cafdf5aa7f11e4b8aded3323424b048c01cde0baa5e6da11`, in about 2.5 s CPU. The script's SHA-256 is `e8a553ec206209e91c4a2ce88556a31ac29f1d553599c1c11b74e72807d31d0e`, as stated.
- **Independent exact check.** The reviewer wrote a separate script that uses only the archived `rules.py`, the BORN-GEOM certificates and the stage-1 ray order. It shares no code with `restrict.py`, and its result is the same at every key:
  - The a priori zero sets of the nine effects equal the stored sets.
  - **Lemma 1.** For all 392 ray pairs, Fourier–Motzkin elimination with strict inequalities finds that the coincidence system has no strictly positive solution. The eliminator was itself controlled: it reports the open simplex feasible and reports a forced zero weight infeasible.
  - **Lemma 2.** It holds with the stated $(c^*,\tau_0)$. At the two non-identically-one delays, some point of $S_{c^*}$ has bit 0, so the effects are positive there. The vertex identity for $N_{c^*}$ holds.
  - **$E_A$.** It is empty at rules 2, 24, 74, 34 and 56, and nonempty at rules 130 and 152. The stated point $\mu_0=(3/8,1/4,1/4,1/8)$ with $\mu_1$ uniform was also checked by hand: there $N_0=N_1=0$, $m_0=m_1=3/4$ and the rank is 3.
  - **Rank formula.** At the uniform point and at 40 deterministic random rational priors per key, the exact rank equals $1+[m_0\ne m_1]+2[(z_0,z_1)\ne0]+[(N_0,N_1)\ne0]$, the eight rays are distinct, and both ranks 4 and 5 occur. The rank-5 branch is therefore not vacuous.
- **Lemma 1 certificates.** The record's eliminator was instrumented. All 392 decisions take the sign-definite-row branch, and none takes another route to "empty". Each certificate row was rechecked: it lies in the row space of its system, it is nonnegative after a sign change, and it is nonzero. The same eliminator returns an exact strictly positive point at the four $E_A$ keys, so it demonstrably returns both answers.
- **Lemma 3.** All 24 ordered choices of three distinct fourth roots of unity were recomputed independently in $\mathbb Q(i)$, and (i), (ii) and (iii) hold in each. **Countercontrol (reviewer's).** Two diagonals were tried: $(1,i,(3+4i)/5)$, which is unimodular but not of order 4, and the non-unitary $\operatorname{diag}(1,2,3)$. In both, (i) and (iii) still hold but the equal-value property (ii) fails. So (ii) is a property of the fourth-root spectrum and not an identity of the test.
- **Controls.** C-replay, C-shift, C-pair+, C-zero− (constructed at all 14 keys), C-qubit, C-rebit and C-rank5 pass in the reproduced output. Each guard that bears on a label was exercised in both directions.

## Case-by-case check of the Theorem (§4)

- **Reduction and bounds.** A real representation embeds in a complex one, with real symmetric matrices inside the Hermitian ones. Then $m=\dim W\le r$, because independent amplitudes give real-independent projectors, all lying in $T(V)$. Any ambient dimension reduces to $W$, since $Ba_i\propto a_{\pi(i)}$ and effects compress. **Closure** is correct because the zero set at every $\mu\in\Pi$ equals the a priori $Z_e$ (pure-support lemma).
- **$m\le2$** and **$m=r$** are correct.
- **$m=4$, $r=5$.** The diagonal lies in $T(V)$, so the off-diagonal projection of $T(V)$ is one real line.
  - With $|K|\ge3$, the triangle product and the formula for the diagonal entries fix a non-axis state up to a positive scale. Rays have unit first coordinate, so proportional images mean equal rays.
  - With $|K|=2$: every non-axis ray lies in $P$, at most two axis rays lie outside it, and $P$ holds at least six rays. Any other 2-plane holds at most three rays, so $B(P)=P$. The complement of $P$ is nonempty because the amplitudes span $W$, and it is invariant under the permutation $(1234)(5678)$, so it contains a whole orbit. That orbit's four labels fall on at most two rays, which contradicts Lemma 1.
  - The subcase with no non-axis ray ($D_\#\le4$) is not stated but is immediate (finding 7).
- **$m=3$.** Each step holds:
  - general position, from closure and Lemma 2's cover of all four consecutive pairs (any three of four cyclic labels contain a consecutive pair);
  - $B^4=\kappa I$ with $|\kappa|=1$, from four eigenvectors in general position in $\mathbb C^3$;
  - diagonalizability, since $x^4-\kappa$ is separable;
  - distinct eigenvalues and a first amplitude with no zero coordinate, since otherwise the orbit lies in a plane;
  - the diagonal congruence to $(1,1,1)$, which commutes with $B$;
  - $T(r_{(c^*,t)})=D^tJD^{-t}$ exactly, under the induced-map condition;
  - the $\omega=-1$ component equal to $\tfrac{N_{c^*}}4(0,1,-1,1,-1)$, rechecked by hand;
  - $T$ applied to that component is nonzero, since any three of the four fourth roots contain an antipodal pair, so $N_{c^*}\ne0$;
  - a rank-one $E=\lambda\bar n\bar n^*$ with $\lambda>0$ whose two remaining values are $1-a_{c^*}(\tau_0+2)$ and $1-a_{c^*}(\tau_0+3)$, equal by Lemma 3(ii), which forces $N_{c^*}=0$.

  The argument uses no rank hypothesis, so it also covers the rank-3 set $E_A$.
- **Projective remark.** The argument is also valid: $s_t/s_{t+1}=q$ for all $t$, so $q^4=1$ and $q>0$ give $q=1$. It is nevertheless outside the preregistered class (finding 2).
- **Coverage.** The cases $m\le2$, $m=3$, $m=4$ (with $r=4$ or $5$) and $m=5$ exhaust $m\le r\le5$, and $r\ge3$ on $\Pi$. The claim "at any amplitude dimension" is therefore proved through $m\le r$. It is not an extrapolation from $m\le5$.
- **Rules 130 and 152.** The nonempty rank-3 exceptional sets at these keys are covered as claimed. The theorem uses Lemmas 1–3, closure and the vertex identities, all of which hold on all of $\Pi$, and none of its cases assumes $N_c\ne0$ or rank 4.

## Findings and required changes

1. **Medium — the authorization is not quoted (§A.42 item 7).** The result does not quote the owner's authorization. It also does not record that the plan's stop "No execution before OQ-1 and OQ-2 are decided" was cleared. *Required:* add, under §1 or §6, wording such as:

   > **Authorization.** Owner decision, `amaybaum`, 2026-12-10, adopted by the reply "Approved" to decision item A, "Born selection", recorded at #914 comment 7578003806 (2026-12-10T06:57:24Z): "Approve the bounded BORN-GEOM preparation-prior investigation. Proceed only within its independently accepted scope, distinguishing it from NONCLASS-ORIGIN. Resolve substantive overlap before execution. Do not thereby authorize NONCLASS-ORIGIN. Lift the existing pause on #1059 part (b) only to the extent required for this investigation. […] No broader resumption or scope expansion is authorized." The writer designation under §A.52 and the bounded lift of the part (b) pause are recorded at #1059 comment 7578115559 (2026-12-10T07:02:57Z). That comment records that the measure analysis, C-1 and #1082 stay paused. This decision answers the plan's OQ-1 and OQ-2.

   The elided sentence is the writer designation. The coordinator decides whether to quote it in full (see the note to the coordinator).
2. **Medium — the projective-action remark goes beyond the preregistered class and the owner's scope.** The §4 Remark and the second sentence of reading 1 claim that the theorem also holds for a weaker, projective intertwining class. The argument is correct, but that class is neither the class the plan preregistered nor the BORN-NAT class, and the authorization excludes "scope expansion". *Required:* delete the Remark and the second sentence of reading 1. Alternatively, keep a single sentence saying that the projective class is not decided here. Keeping the extended claim needs a coordinator or owner decision.
3. **Low–medium — the scope of the title and headline.**
   - The title ("holds for every full-support prior on the record sets") omits the key restriction.
   - The headline omits the inherited conditional inputs.
   - "The exclusion is therefore a property of the support of the prior" can be read as covering laws on smaller supports, which $\Pi$ does not include.

   *Required:* qualify the title as "at the 14 BORN-GEOM keys". Add to the headline paragraph "conditional on the inherited inputs of §6 (the R4 class, the record sets $S_c$ and the bijective finite representative)". Replace the quoted sentence with "The exclusion at these keys holds for every prior of full support on $S_0$ and $S_1$, not only for the counting prior."
4. **Low — the scope of the kernel citation.** `psd_eq_zero_of_span` states only the spanning case, that a PSD matrix vanishing on a spanning family is zero. That is what the $m\le2$ case uses. The closure step uses the local fact that $a^*Ea=0$ implies $Ea=0$, which the kernel proof obtains from Mathlib's `Matrix.PosSemidef.dotProduct_mulVec_zero_iff`. *Required:* under "Support layers", cite `psd_eq_zero_of_span` for the $m\le2$ step only. Cite the local PSD fact separately, either as that Mathlib lemma or as standard linear algebra.
5. **Low — the "What is established" heading (§A.46 item 1).** The record is not on `main`, and the theorem's case analysis is a paper proof checked by one non-author review. *Required:* retitle the heading "What the result shows". State the evidence level once: exact finite computation, one kernel-checked lemma, and a paper proof reviewed by one independent non-author.
6. **Low — the plan link (§A.42 items 3 and 8).** The headline link names `6962cf26`, which is not on `main`. The plan lands in the same directory, so the content will be on `main`, but if the pull request is squash-merged that commit will not be reachable from it. *Required:* cite `PLAN.md` in this directory, as accepted, with its blob id. The commit may remain as provenance.
7. **Low — precision of the proof text.**
   - In Lemma 1, "all coefficients of one sign" should read "all coefficients nonnegative after a sign change, and not all zero", which is what the certificates are.
   - In the $m=4$, $r=5$ case, add "if no ray is off the axes, $D_\#\le4$".
   - The $m=4$ text should note that rays have unit first coordinate, so proportional images mean equal rays. This is used in both subcases.
8. **Low — the C-rank5 (+) criterion.** The plan's (+) criterion is "every ambient PSD effect admitted", but the script tests four. *Required:* state the deviation, and add the one-line reason the full criterion holds: a PSD $E$ that vanishes on a set of rays kills their span, so it cannot be positive on any amplitude in that span.

**Non-blocking.** Encode a Lemma 3 countercontrol in the script, such as the two diagonals above, so that the run shows the equal-value test can fail.

## Plan conformity, guards and hygiene

- **Decision rule.** The labels follow plan §6 over green controls. Stage A is ROUTE-CONDITIONAL because $g\not\equiv0$ on $S_0$ and on $S_1$ at every key. That rests on direct evaluation and is independent of the readings. The Stage B labels are generated only when the computed proof inputs hold, and the paper proof is accepted above. The real-field label rests on the stated embedding into $\mathbb C$, which is valid.
- **"Exclusion on $A$".** Reading 4 is sound. The Stage B theorem covers $A$ directly, so BORN-GEOM's theorem is not a premise, and no BORN-GEOM result is promoted.
- **Readings.**
  - *Reading 1.* The induced-map condition matches the BORN-NAT class ("$A$ is the induced map of $B$", PLAN at `eea54753`, which is on `main`).
  - *Reading 3.* Taking "no LP is run" literally is conservative. The plan's intent, read with its stop list, is that no LP nonclassicality computation is run. The exact elimination decides only whether ray-coincidence systems and $E_A$ have a positive point. Running an LP would not have changed any verdict.
  - No verdict depends on either reading.
- **Finite to universal; conditional to unconditional.** The result claims nothing beyond the 14 keys and stated class (per-key table, no extrapolation). Its conditional inputs are listed in §6, but finding 3 is needed in the headline.
- **Directional witnesses (§A.34).** The equivalences used ("iff" in the pure-support lemma, (I4) $\Leftrightarrow N_0=N_1=0$, ray coincidence $\Leftrightarrow z_c=0$) are elementary, and both directions are immediate. None is displayed with a kernel citation. No boxed or displayed equivalence is present.
- **Scope guard.** There is no nonclassicality sentence. The only LP mention is reading 3, which is procedural. Nothing touches #1082, C-1 or the paused measure analysis. No premise is adopted, and posit (iv) is unchanged. The result directory holds only `RESULT.md` and `comp/`.
- **Hygiene.**
  - No local or temporary paths and no model identifiers appear in `RESULT.md` or the script.
  - The register is technical (§A.32, §A.33).
  - The recipe, input commit, expected output digest and script digest are stated.
  - The script asserts that no float occurs and needs only the standard library and the archived code.
