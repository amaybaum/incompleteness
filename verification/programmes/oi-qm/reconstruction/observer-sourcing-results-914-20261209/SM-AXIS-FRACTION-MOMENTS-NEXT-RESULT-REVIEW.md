# Independent result review of the axis-fraction moments test

**Verdict: ACCEPT WITH CHANGES.** The result follows the frozen decision rule. Every verdict is printed over controls that pass, and each verdict rests on a paper derivation that I re-derived independently. Verdict A (POSITIVE) and Verdict B (A₁-ONLY) stand. The three required changes below are scoping and wording corrections. None of them changes a verdict, a value or a control outcome. [Reviewed result](SM-AXIS-FRACTION-MOMENTS-NEXT-RESULT.md) · [Frozen plan](SM-AXIS-FRACTION-MOMENTS-NEXT-PLAN.md) · [Plan review](SM-AXIS-FRACTION-MOMENTS-NEXT-PLAN-REVIEW.md)

| Checked record | SHA-256 |
| --- | --- |
| Result | `c8d9ee7175fd9f06d3cc0cf241377af6952bebd1d357823522f4d058b62e920c` |
| Plan (byte-identical to its blob at `195d708f80f1d8a087f3cb49a551191cd68c9bfb`) | `8feb9a6201046c837b96f3c53ab797fb9b64cb9109e18b89ed74d1d3f83403ab` |
| Plan review (byte-identical to its blob at `195d708f`) | `cbb84437df16609de205e9f42bf78830b44a7b2e71828aa44e8387d5c803abb1` |
| `check_axis_fraction_moments.py` | `7c6faa146ff00d26d54821d812fa972bc1d3be2be28591d1cab1210ad473062d` |

Sources read: AGENTS.md; `papers/SM.md` at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b` on `main`, §4.1 (lines 224–232, 258) and §7.2 (lines 976–992); `papers/oi_lattice_code/fermion/n_ratio_pt.py` on `main`; the predecessor plan, result and result review on `main`. `papers/SM.md` and the driver are unchanged between `38e84603` and `675c5596`, so the plan's line citations still hold.

## Conformance with the frozen plan

- **Families and conventions.** The Node 3 family list matches the plan's §4 line by line: staggered on sides 4, 6 and 12, wave rule on sides 4 and 6, at $d=n=3$ and $m\downarrow0$ on the fixed active set. The staggered-12 / wave-6 overlap is marked and is not counted as independent evidence.
- **Ordering.** Controls C1–C7 come before the verdicts. The plan SHA-256 is in the header.
- **Verdict rule.** Verdict A needs C1, C2 and C4 to pass; they do. The void rule names C1–C4 and C7; all of them pass. C6 is floating point, bears only on Node 4, and no verdict depends on it.
- **Verdict text.** The verdicts are paper classifications, so they cannot be printed by the script. The verdict text cites the control table and adds nothing beyond the node derivations.
- **Stops.** Stop (b) was not reached: no normalization formula is built from $\lambda_E$, $\lambda_{A_1}$ or $\lambda_E^{\rm IR}$. Verdict B carries the plan's scope sentence ("not a verdict on the normalization in SM §7.2").
- **Script.** It is standard library only, 116 lines (the cap is 120), exact `Fraction` arithmetic outside C6, and deterministic: two runs gave byte-identical output. It runs in under 1 s, exits 0 and prints `ALL CONTROLS PASS`.

## What I independently reproduced

All of the following used an unretained reviewer script, written without reusing the executor's code or derivative formulas.

1. **Node 3 rationals by a separate route.** Working only from the axis fractions $f_a=u_a/S$ on the full mode product, $\lambda_E=\tfrac13-\langle(f_a-f_b)^2\rangle$ (squared) and $-\tfrac12\langle(f_a-f_b)^2\rangle$ (linear) reproduce every entry exactly:
   - $-1/42$, $4/39$ and $5444437/32778900$ (staggered, sides 4, 6, 12);
   - $-887/9450$ and $-5481863/65557800$ (wave rule, sides 4, 6);
   - the mapped linear-form values $-5/28$, $-3/26$ and $-5481863/65557800$.

   The last of these equals the wave-6 value exactly.
2. **The Hessian formulas, tested by finite differences rather than reused.** I differentiated $G=\tfrac12\langle\log\sum_ay_a^2u_a\rangle$ and $G=\langle\log\sum_ay_au_a\rangle$ numerically, in 60-digit decimal arithmetic with step $10^{-12}$:
   - staggered side 4: $H_{aa}=-8/63$, $H_{ab}=-13/126$;
   - staggered side 6: $-5/117$ and $-17/117$;
   - wave side 4: $-2462/14175$ and $-2263/28350$.

   All agree to double precision, with $\lambda_{A_1}=-1/3$ in each. This checks the derivative formulas the result states, which C2 and C3 cannot do because they reuse them.
3. **Node 1 (Euler).** Re-derived: $G(\lambda\mathbf y)=G(\mathbf y)+\log\lambda$ at $t=0$ gives $\sum_aw_a=1$ and $H\mathbf 1=-\mathbf w$. At $t>0$, $\sum_aw_a=1-t\langle1/M\rangle$ and $(H\mathbf 1)_b=-w_b+p\,t\langle u_b/M^2\rangle$.
4. **Node 1b.** Re-derived: $\cos\omega(0)=\sum_a\alpha_a$, so $\omega(0)=0\iff\sum_a\alpha_a=1$. The condition is invariant under traceless changes, and the $E$ part of $(\alpha_a)$ shows up only as quadratic anisotropy.
5. **Node 4.** Re-derived the sphere moments $\langle n_a^4\rangle=3/(d(d+2))$ and $\langle n_a^2n_b^2\rangle=1/(d(d+2))$, which give $\langle(f_a-f_b)^2\rangle\to4/(d(d+2))$ and so $\lambda_E^{\rm IR}=1/15$ (squared) and $-2/15$ (linear) at $d=3$. The C3 map $(1/15-1/3)/2=-2/15$ agrees.
6. **Node 5, checked at operator level with exact integers.** On the side-4 torus I built $K_a=\eta_a(x)(T_a-T_a^{-1})$ and checked three things:
   - $K_aK_b+K_bK_a=0$ for $a\ne b$;
   - $K_a^2=(T_a-T_a^{-1})^2$, a translation-invariant multiplier;
   - $K_a^2$ commutes with every $K_b$.

   Together these give $\hat D^\dagger\hat D=D(k)\mathbf 1_8$ and $\hat V_a(\hat D^\dagger\hat D)^{-1}\hat V_a=(\sin^2k_a/D)\mathbf 1_8$ in every Fourier fibre. The result's corner-permutation argument is also correct as written: $\hat\eta_\nu$ is symmetric because $(\zeta_\nu)_\nu=0$, and the anticommutation follows from $(\zeta_\nu)_\mu=1$ and $(\zeta_\mu)_\nu=0$ for $\mu<\nu$. The cited driver lines (44–73, 149–158, 162–170) are correct.
7. **The record-finding quotations.** Checked against `papers/SM.md` on `main`:
   - Line 980 contains both "is argued rather than proved from the Yukawa structure" and "the magnitude normalization is derived, conditional only on the substrate criterion".
   - Line 984 contains "decisive at modest numerical precision" and "This computation has been run to closure".
   - The phrase "remains an open task" occurs nowhere in the file.
   - The driver's matrix-element readings give an identically zero off-diagonal entry, and the surviving reading is identity-proportional.

## Findings on the flagged ambiguities

**(a) Wave-rule source placement. This is the plan's reading, and the verdicts do not depend on it.** The predecessor plan's "Frozen channel and normalization" covers only the staggered operator. The wave-rule convention is set by this plan's own P2 ($u_a=\sin^2(q_a/2)$) and its Node 2–4 linear formulas, which presuppose $M=t+\sum_ay_au_a$. The result follows that reading and states it in its scope.

I also computed the alternative the result leaves uncomputed: the source on the bare hop $\alpha\cos k_a$, at wave side 4. That reading gives $\sum_aw_a=-257/1260$ and $\lambda_{A_1}=-11959/75600$, so it is not log-homogeneous, as the result says. It leaves $\lambda_E=-887/9450$ unchanged. The reason is that the two readings differ in $\partial_aM$ by the axis-common constant $\alpha$, which is pure $A_1$, so $(\partial_aM-\partial_bM)^2$ is the same under both.

The reading therefore affects only the $A_1$ entries of the wave rows ($\lambda_{A_1}$ and C2 there). It does not affect any $\lambda_E$ value, the Node 4 linear value $-2/15$, or Verdict A. Instance (ii) of Verdict A is defined on the staggered composite, which has no such ambiguity because there is no on-site term.

**(b) Classing instance (iii) as the same identity. This conforms to the frozen rule, and the difference is disclosed.** The plan's Node 1b defines sameness operationally: a condition on $\sum_a\alpha_a$ alone, invariant under every traceless change, with $\alpha_a=1/d$ by cubic symmetry. Node 1b meets that test. Both Node 1b and the Verdict A text state that (iii) is a condition imposed on the operator, not an identity of its response.

There is also a structural link, which Node 1b's last bullet gives. A constant term $1-\sum_a\alpha_a$ in $1-\cos\omega$ enters the linear-convention comparison function exactly as $t$ does. The gapless condition is therefore the condition under which the Node 1 identity holds with no $O(m^2)$ correction. POSITIVE is the correct reading of the frozen rule. PARTIAL would have required showing that (iii) is "of a different kind" under the plan's own test, and it is not.

**(c) The C6 and C7 thresholds were chosen by the executor. They are disclosed, and the outcomes are robust.** The result states that the plan does not quantify "approach" or "converge".
- C7: the measured deviation ratios for a hundredfold drop in $t$ are 97.0–98.6 across the five rows, against the threshold of 50. Any threshold up to about 95 passes. The exact $O(m^2)$ identities hold whatever the threshold.
- C6: the per-halving ratios are about 4.0–4.07 (the $O(\varepsilon^2)$ value is 4), against the threshold of 3. The same-grid residuals from the sphere values are $1.2\times10^{-4}$ (staggered) and $6\times10^{-5}$ (wave), against the tolerance of $2\times10^{-3}$. Any ratio threshold up to about 3.9 and any tolerance down to about $2\times10^{-4}$ passes.

**(d) C6 is a floating-point diagnostic, and no verdict depends on it.** Verdicts A and B rest on Nodes 1, 1b and 5 and on C1–C5 and C7. By the plan's void rule, C6 bears only on the Node 4 report. See required change 2 for one of its sub-checks.

## Required changes

1. **Scope the record finding as the plan's pre-recorded item, not as an outcome of Node 5 or Verdict B.** The section opens by saying that the finding "follows from reading SM §7.2 against Nodes 1 and 5". Its substance was already recorded before execution, in the plan's §2 ("Recorded status": the line-980 tension, and the closure "cannot return anything but 1/9 at d = 3") and in plan-review finding N1. The plan's §5 also says that A₁-ONLY "establishes no defect beyond" the recorded open status.

   Required: state that this is the plan's §2 record finding, restated for the owner. State that Nodes 1 and 5 supply only the exact identification of the computed object (identity-proportional, with $w=1/d$ the Euler identity), and that the finding is not a consequence of Verdict B. The "available → derived" label may stay. Name the defect too: under "Exactness and controls", the line-984 test reproduces its own formula, because the $1/(2d)$ alternative could not be returned under the reading line 980 adopts. Keep the conditional "under the substrate-eigenvalue reading and P3" next to "could not return a value other than $1/d^2$".
2. **Describe the C6 cross-convention sub-check as executed.** The control-table row and the script line "C6 C3-mapped staggered sphere value = wave value" check arithmetic on the hard-coded sphere constants, $(1/15-1/3)/2=-2/15$. That sub-check reproduces the derived formula and is not an independent control. The numerical agreement is real: the printed mapped staggered value at $\varepsilon$ equals the wave value at $2\varepsilon$, because of the Node 3 overlap. But the script does not assert it.

   Required: either assert that numerical equality in the script (with a tolerance), or reword the row to say the cross-convention match is the exact C3 identity applied to the derived values, with the shell agreement printed rather than checked. In either case, note that the sphere values in the script are the Node 4 derived values, and that the independent element of C6 is the grid quadrature.
3. **State the order of limits in Node 4.** On a fixed torus the shell $\lvert q\rvert<\varepsilon$ contains no active modes as $\varepsilon\to0$. The derivation and C6 use the continuum shell measure, that is, the infinite-volume limit taken before $\varepsilon\to0$.

   Required: say so in Node 4 and in the abstract sentence. "Fixes it … exactly" should be scoped to the value of that limit. Without this, the statement reads as one about the finite-torus averages of Node 3, which it is not (finite → universal).

## Non-blocking observations

- The reading-independence of $\lambda_E$ under (a) is a short robustness statement the result could add, in one sentence, to its "Reading recorded for the wave rule" paragraph.
- Node 1 calls $\sum_aw_a=1-t\langle1/M\rangle$ "the staggered sum rule $d\,w+m^2\langle1/D\rangle=1$ of SM §7.2". The result's average runs over the active set and SM's over the full zone. The two forms are the same identity applied to different averages, and both hold. A parenthesis would remove the ambiguity.
- The script comment `# KeyError if not rational` should say "if $r$ is not in the table". The result text ("any other $r$ raises an error") is already correct.
- The abstract's first sentence says that the three normalizations "are each the first-moment … identity". The Verdict A text is more careful about (iii). Echoing "in the plan's operational sense" in the abstract would align the two.
- Register (§A.32–§A.33): no meta-commentary, reader instruction, caps emphasis outside condition labels and file names, or revision-history phrasing found. No local paths or model identifiers. The off-`main` references are the plan's freeze commit and PR branch (provenance). The predecessor result it links is on `main`.

## Items for the coordinator

- **No verdict change.** Verdict A POSITIVE and Verdict B A₁-ONLY stand on the frozen rule. The required changes are wording and scope only, and need no re-execution beyond an optional extra assertion in C6.
- **The manuscript finding is outside this unit.** The line-980/984 "derived" and "decisive" wording, and the stale SM:944 quote in #1293 and LEDGER-r9, are §A.25/§A.27 consistency items. Correcting them needs a separately authorized unit with corpus-wide propagation, including any book and FULL mirrors of §7.2. This result correctly makes no such write.

**Physical measurement sourcing remains NOT PASSED.**
