# Report of critic C1

Verdict: both theorems (S1 with S1', S2) are true as stated on Z^d. No counterexample. Two things must be repaired before landing:
the front proof has a real gap (finding 1, in SM and in PROOFS.md), and the Lemma 1c sentence is false for the measure that Lemma 1c
names first (finding 2). Findings 3-6 are overclaims or gaps of scope. The rest is wording or OK.

## Must be changed

**1. GAP. Front proof, end step.** `PROOFS.md` section 1, item 7 ("The same argument in reversed time"); `SM-draft.md` line 330, "In the
same way $2T-a-b\le W'$."
The convention "a tie counts as forward" is not symmetric in time. Item 2 gives $M(a)\le M(a-1)$ at a change; the reversed statement
needed at the other end is $M_{-f}(b)\le M_{-f}(b+1)$, and that is false for a tie: $v_b=v_{b+1}=\delta_0$ gives $v_{b-1}=S\delta_0-\delta_0$,
so $M(b)=1$, $M(b+1)=0$, backward at $b$, forward at $b+1$ (checked by program). With only $M_g(a)+M_{-g}(b)\ge0$ one gets
$2T-a-b\le W'+1$, hence $2T\le W+W'+1$, and no contradiction at $2T=W+W'+1$. The conclusion is right; Lean keeps the needed extra
fact ("the newer layer lies strictly behind", lemma `turn`), the prose drops it.
Replacement in SM, from "One step changes $f+g$" up to "The sum contradicts $2T>W+W'$.":
> One step changes $f+g$ by at most $1$. Since $f$ grows into the future at $b$, the newer slice $v_b$ has a point with $f=M_f(a)+b-a$,
> and there $g\le M_g(a)$. Since $-g$ grows into the past at $b$, $v_b$ lies strictly behind that front, so $-g\le M_{-g}(b)-1$ at the
> same point. Hence $M_g(a)+M_{-g}(b)\ge1$, and likewise for $f$. In the step in which a front changes from growing into the past to
> growing into the future, its maximum does not rise and falls by at most $1$. By the choice of $a$, the extent of $P_0$ along one of the
> axes is therefore at least $a+b$, so $a+b\le W-1$; by the choice of $b$, the extent of $P_T$ along one of the axes is at least
> $2T-a-b-1$, so $2T-a-b\le W'$. The sum contradicts $2T>W+W'$.

Replacement in PROOFS.md: item 2, add: "Also $M_f(a)\ge M_f(a-1)-1$, since $v_{a-2}=Sv_{a-1}-v_a$ lies within one step of $P_a$." Item 5,
last three sentences: "Some point of $v_b$ has $f=M_f(a)+(b-a)$. There $g\le M_g(a)$, and $-g\le M_{-g}(b)-1$, because $-g$ is backward at
$b$. So $M_g(a)+M_{-g}(b)\ge1$. In the same way $M_f(a)+M_{-f}(b)\ge1$." Item 6, conclusion: "the extent of $P_0$ is at least $a+b$, so
$a+b\le W-1$ in all cases." (For $a=0$: extent at least $b+1$.) Item 7: "*End.* If $b=T$, the extent of $P_T$ along axis 1 is at least
$T-a+1$. If $b<T$, one of $-f,-g$, say $-f$, is forward at $b+1$. Then $M_{-f}(T)=M_{-f}(b+1)+T-b-1\ge M_{-f}(b)+T-b-2$, and the extent is
at least $(T-a)+(T-b)-1$. So $(T-a)+(T-b)\le W'$. The sum $2T\le W+W'-1$ is a contradiction."

**2. ERROR (as read with Lemma 1c). SM line 332, "With the counting measure ... for every $T\ge1$ and contains no wave operator."**
Lemma 1c's counting measure is the one "on a finite representative", and §4.1.2 opens on the torus $(\mathbb Z/L)^d$. There the claim is
false: the rule has finite order, so at that $T$ the projected evolution is the identity. Exact computation (`torus.py`): for
$d=2,q=2,L=4$ (and $d=3,L=4$) already $x_4(n)=x_0(n)$; $L=8$: $x_8(n)=x_0(n)$; $d=2,q=3,L=3$: at $T=9$ $x_T(n)$ is a fixed multiple of
$x_0(n)$. The sentence on current values before it has the same unmarked scope. Replacement of both sentences:
> For the current values alone, on $\mathbb Z^d$, independence holds for every $T\ge1$, all finite regions and every $d\ge1$. Take in
> Lemma 1c the law of independent uniform values on $\mathbb Z^d$, which the rule leaves invariant, and the current values on a finite
> region as the visible variable. Then $P_\mu U^TP_\mu=0$ on functions of mean zero for every $T\ge1$, so
> $P_\mu(\lambda-U)^{-1}P_\mu=\lambda^{-1}P_\mu$ there for $|\lambda|>1$, and no wave operator appears. On a finite torus this fails
> at large $T$, since the rule has finite order: for $q=2$, $L=4$, $d=2$ one has $x_{t+4}=x_t$.

**3. OVERCLAIM. SM line 246, "correlations between finite regions at two moments cannot supply that map".** For $2T\le W+W'$ correlations
of the two-slice contents exist (e.g. at $T=R+S+1$). And the paragraph is about a finite representative, the theorem about $\mathbb Z^d$. Replacement:
> For the selected rule on $\mathbb Z^d$, $d\ge2$, with independent uniform initial values, the contents of two finite regions are
> independent as soon as twice their time difference exceeds the sum of their widths (§4.1.2, *Theorem (independence of two regions at
> two moments)*), so correlations between fixed finite regions at two moments carry no long-time propagation from which that map could be read.

**4. ERROR (understated scope). SM line 334, "Regions that grow with $T$ ... are not covered."** They are covered as long as $W+W'<2T$, e.g.
$W=W'=T-1$. Replace "Regions that grow with $T$" by "Regions with $W+W'\ge2T$".

**5. OVERCLAIM. Substratum line 453.** The sentence has no size condition, but in this passage $S$ is finite. On a small torus a "finite-range"
density can see the whole torus and e.g. the indicator of a cycle is conserved. Replacement:
> In two or more dimensions, on the infinite lattice and on tori whose sides are at least $2w+3$ for densities that extend over $w$ sites
> along an axis, neither that rule nor, for $q\ge5$, the rounded rule exactly conserves a nonconstant sum of such densities with real values
> ([SM §4.2], *Theorem (no local energy with real values)*); H need not be a sum of local densities, so this does not concern it.

**6. GAP/WORDING. Meaning of $w$.** SM line 362 ("the number of sites that $R$ covers along that axis"), PROOFS.md section 4, and the docstrings
of `torus_any_window`, `torus_basic_rule`. For $R=\{0,10\hat e_1\}$ "covers" can be read as 2; proof and Lean use the extent
(`2*(u i - v i)+4 < L i` for all $u,v\in R$). Replacement: "with $w-1$ the largest difference of the coordinates of two sites of $R$ along that axis".

**7. GAP. SM line 364: the torus half of the theorem has no argument**, not even for the selected rule. Add before "(Lean":
> On such a torus, whether $\sum_nh_n$ is conserved under a change at one site depends only on a box of at most $2w+3$ sites along each
> axis, which does not overlap itself. The periodically repeated densities are therefore conserved on $\mathbb Z^d$, where the first part applies.

In the same proof "contradicts the previous theorem's bound on solutions $v$ (§4.1.2)": Theorem 2 stands between. Replace by "contradicts
the bound on nonzero solutions $v$ proved for *Theorem (independence of two regions at two moments)* (§4.1.2), with $W=W'$ the widths of that box and $T$ large".

## Optional, stronger and shorter

**8. OK / improvement. One axis suffices when $d\ge2$.** The hypothesis "along two axes" is not needed; exact runs (first_check.py: one
narrow axis, other axis 5 and 13 sites, $p=2,3,5$) agree, and the Lean statement cited at line 326 (`no_return_independent`, $\ell$ layers
along *some* axis, $|t-s|\ge\ell+1$) is the case $V=V'$. Proof, which could replace the front argument (and also works for every unit $\alpha$):
> A multiple of the character has prime order $p\mid q$, so let $v$ have values in $\mathbb F_p$. Write $v_t$ as Laurent polynomials in
> $z_1,\dots,z_d$ and $L=\sum_j(z_j+z_j^{-1})$. Then $N=v_{t-1}^2+v_t^2-Lv_{t-1}v_t$ does not depend on $t$. If $N=0$, the ratio $r$ of the
> slices satisfies $r+r^{-1}=L$; $r$ is integral with integral inverse, hence a unit $cz^m$, which is impossible for $d\ge2$, since $L$ has $2d$
> terms. So $N\ne0$. Let $M(t)$ be the maximum of $x_i$ on the support of $P_t$ and $N^+$ the degree of $N$ in $z_i$. $M$ falls by one per step,
> then rises by one per step; at the change it either falls by one, and $N^+\le2\min M+1$, or stays equal, and $N^+\le2\min M$. In all
> cases $M(0)+M(T)\ge N^++T-1$. The same holds for $-x_i$. Adding, $W+W'-2\ge2T-2$.

If it is not adopted, the scope paragraph need not mention it. Nothing in the text claims that two axes are necessary.

## Wording and stale passages

**9. WORDING. PROOFS.md section 3: $\kappa$ is used and never defined.** Replace "We take $q\ge5$, and $\kappa=1$ (for other $\kappa$, see the remarks
at the end)." by "We take $q\ge5$ and $\Delta E(Fc,Fc')=\Delta E(c,c')$. The remarks at the end treat $\Delta E(Fc,Fc')=\kappa\,\Delta E(c,c')$
with a number $\kappa\ne0$."

**10. WORDING. PROOFS.md step 1** first keeps the other $y'_j$ fixed "by adjusting $p_j$" and then changes $y_{k-e}$ without adjusting. Replace
"Keep the other values $y'_j$ as they are, by adjusting $p_j$." by "The values $y'_j$ at the other neighbours $j$ of $k-e$ change too, but
they do not interact with $y'_n$, as shown below, so they do not influence this mixed difference." and delete the parenthesis "(Values $y'_j$ ... either.)".

**11. WORDING. SM line 366, last sentence.** "it needs one of these alternatives": the list includes the invariant modulo $q$, which cannot serve as
a real energy, and small $q$. Replacement: "The shell argument above needs a real energy. For these two rules, in the range of the theorem, it
would have to be conserved only approximately or on part of the states, or not be a sum of finite-range terms." In the same paragraph
"the invariant $E$ of the selected rule modulo $q$, which is a sum" should read "the invariants $E$, $Q_B$ and $P_C$ of the selected rule
modulo $q$ (*Remark (cycle structure of the exact linear rule)*), which for local $B$ and $C$ are sums" with "have" for "has" (line 360 states all three).

**12. WORDING. SM line 334, $d=1$.** "is carried along unchanged" gives no direction. Replacement: "since $y_t(n)=x_t(n)-x_{t-1}(n-1)$ satisfies
$y_{t+1}(n)=y_t(n+1)$, so a region and its displaced copy stay dependent for every $T$."

**13. WORDING. Build status.** The neighbouring passages (lines 320, 344) say that their Lean files are not built by CI. The new Lean
citations (lines 332, 364) do not, and the README says they are not built either. Add at line 332: "These modules are compiled by the
record's script, not built by CI; every `#print axioms` line lists no axiom beyond `propext`, `Classical.choice` and `Quot.sound`." and
at line 364 "(Lean, same record and build status as in §4.1.2: ...)".

**14. WORDING. README, table row 1, "counting measure"; PROOFS table "The counting measure is invariant".** The object is the product of uniform
laws on $\mathbb Z^d$. Replace by "independent uniform initial values on $\mathbb Z^d$" and "The law of independent uniform values is invariant".

**15. WORDING (stale, still true).** SM lines 356, 897, 1319, 1321, 1510 quote for the rounded rule only "no quadratic invariant in the instances
computed". Line 356, after "in the computed instances.": add "For $d\ge2$ and $q\ge5$ it has no nonconstant conserved sum of finite-range real
densities (*Theorem (no local energy with real values)* below)." Line 897: "and the rounded bijection conserves no quadratic energy exactly in
the instances computed" -> "and the rounded bijection conserves, for $d\ge2$ and $q\ge5$, no nonconstant sum of finite-range real densities
(§4.2)". Line 1510: "its tested quadratic-energy level sets are not invariant" -> append ", and for $d\ge2$, $q\ge5$ no
nonconstant finite-range real energy is exactly conserved (§4.2)". Lines 1319 and 1321 can stay. On line 358 the $L=2$ instance is also
outside the torus condition (side at least 5): "At $q=3$, which that theorem does not cover" -> "At $q=3$ and small $L$, which that theorem does not cover".

## Checked and found right

**16. OK. S1, S1', S2** against exact computation: S1 for $d=2$, $p=2,3,5$, widths up to 3, $T\le4$, all displacements up to 3; $d=1$ fails for
all $T\le4$; rounded rule on $5^2$ with site-dependent one-site densities $q=2..6$, on $7^2$ with nearest-neighbour densities $q=2..5$ and
$2\times2$ densities $q=2$: only constants. No exception at $q=2,3,4$ either; the paper proof's steps use only $q\ge4$, so excluding
$q\le4$ is cautious, not wrong.
**17. OK. PROOFS.md** section 1 items 1-6 (item 6 as it stands), character step (composite $q$, both slices), sharpness example,
present values; section 2; section 3 steps 1-4 line by line, including (T), the cases $J\ge1$ and $J=0$, (C), the tool, $q\beta_m=0$; section 4.
**18. OK. Lean.** Statements match SM: arbitrary finite sets, two axes, $W+W'<2T$, any start, $q\ge1$; independence is Mathlib `IndepFun` under
the product of uniform laws; `cubes_independent` needs only containment in the cubes; $q\ge C+2=5$ for $C=3$; torus condition equals side
$\ge2w+3$ with $w$ the extent; real and complex values both covered. 15 axiom reports are requested in the sources, as README says; no `sorry`,
`axiom` or `native_decide` in the text. Restatements in my own words compile with the three standard axioms: `Mine1.lean`
(`S1_mine`: pattern probabilities factorise, own recursion) and `Mine2.lean` (`S2_mine`: complex densities, natural-number division; `finsum_ok`:
the sum over sites has finite support, so Lean's `finsum` has no junk value).
**19. OK. Consistency** with the convex-region theorem ($\ell+1$ there equals $W=W'=\ell$ here), with the three-moment relation mod $p$ (Frobenius),
with the remark on $E$, $Q_B$, $P_C$, with Theorem 1 (real rule, not touched), with Substratum §3.2. References "§4.1.2", "§4.2", Lemma 1c,
both theorem names and all cited Lean names resolve inside the drafts and modules.

## Not checked
`reproduce.sh` was read, not run (four modules were compiled one by one from source, imports taken from the given `.olean` files; `EnergyCore` was stopped at 28 s of processor time by my limit, so its source is unconfirmed); internal Lean proofs beyond `turn`, `first`, `split`; the `.tex`/PDF versions, Main, GR, book mirrors; existence of the path
`verification/programmes/gravity/local-obstructions/` and of `NoReturn.lean`; omitted lines; SM §2.7 and §3.1 only by search, not line by line.

## Runs
`BasicRuleFronts`, `LocalIndependence`, `EnergyLattice`, `LocalEnergy` compile from source with exit 0 and all 15 axiom reports as expected.
`EnergyCore`: killed by the time limit I set, no error seen, no verdict. `bound.py`: "all as expected". Processor time used: 129 of 150 s.
Own files: `first_check.py`, `first_out.txt`, `torus.py`, `Mine1.lean`, `Mine2.lean` (compiled with `lean --setup=Mine1.json` / `Mine2.json`, because
`run.sh` limits memory for `bash -c`, and Mathlib does not load within that limit).
