# Independent result review: #1597 native-clock equivalence (`RESULT.md`)

Reviewer: independent, non-author. Read-only on the repository and on GitHub. Inputs: `PLAN.md` and `PLAN-REVIEW.md` at `623a23076523590bad054abea4df03d8db725819` (branch of PR #1870); the executor's `RESULT.md` and its C-pre table copy. Sources checked: `papers/SM.md` at `38e846035` and at `675c55960a62faae5a77c9ee93c9d7aefb35dc0b` (Lemma 4a at `:364`, remark at `:368`, d=1 lemma and axis kernel at `:126`, scope at `:130`; the two commits do not differ in `papers/SM.md` or `papers/Main.md`).

Compute: none. The plan's §9 reserves the exact script for a separate owner authorization that has not been given. The second derivation below is the reviewer's own paper work, as §9 provides. Shell use was limited to reading files and the digest recipe.

## Verdict: ACCEPT WITH CHANGES

Every verdict V1–V11 and every C-pre entry was re-derived by hand and agrees with RESULT. No control fails and no verdict changes. The required changes concern labelling, the completeness of the controls table, two verdict lines whose hypothesis lists are mis-stated, and the title's conditionality. None is blocking for the mathematics.

## Checks performed

| Item | Check | Result |
|---|---|---|
| C-pre digest | The RESULT recipe (`sed -n '/^\| Control \| Model (signal-speed/,/^\| C4 \|/p' RESULT.md \| sha256sum`) run on RESULT; the extracted block compared byte for byte with the separate C-pre copy | `2a1694fe7d03aa4c9be2b02ee92618da0ff177c947e4380d540eb461458787b0` from both; the block and the copy are identical |
| Cited SM lines | Read at both commits | Lemma 4a gives $\omega^2=m^2+\tfrac13 m\cot m\,k^2$ ($a=1$, $d=3$); `:126` states the axis kernel $(2+\cos k)/3$ and the body-diagonal reduction; `:368` gives $1-c_a/c\simeq m_a^2/6$. All as cited. |
| Literature citations (§0) | Bibliographic details | Mansouri–Sexl GRG 8, 497 (1977); Colladay–Kostelecký PRD 58, 116002 (1998); Coleman–Glashow PRD 59, 116008 (1999); Bondi (1964). Correct. |
| Hygiene | Search for local paths, scratch locations, model or vendor identifiers; caps tokens | None found. Caps tokens are verdict labels, hypothesis names and the repository's standard status token `NOT PASSED`. |
| "Lorentz symmetry derived" overreach | Text search and reading | Absent. No verdict claims an emergent symmetry; V1/V2 are stated for a given rate function and pulse speed. |
| New premise | Premise list against plan §4 | Equal. Step 3 adds none (see finding 6 on emission). |

## Second derivation (reviewer's own, by hand)

Units as in RESULT: $a=1$, one update per unit time; signal units $c=1$ where stated, with $c^2=\tfrac13$ in lattice units.

### D1. Branch frequency and Legendre transform (item 3 of the brief)

$f=\tfrac13\sum_j\cos k_j=1-\tfrac16k^2+\tfrac1{72}Q$, $Q=\sum_jk_j^4$. With $F=1-f$ and $\omega(F)=\arccos(\cos m(1-F))$: $\omega'=\cos m/\sin\omega$, so $\omega'(0)=\cot m=t$; $\omega''=-\cos^2m\cos\omega/\sin^3\omega$, so $\omega''(0)=-t^3$. Hence
$$\omega=m+\tfrac t6k^2-\tfrac t{72}Q-\tfrac{t^3}{72}k^4+O(k^6).$$
Write $\omega=\omega_0+\delta\omega$ with $\omega_0=m+\alpha k^2$, $\alpha=t/6$. The transform of $\omega_0$ is $m-v^2/4\alpha$ at $\mathbf k_0=\mathbf v/2\alpha$. To first order in $\delta\omega$ (envelope theorem; the error is $O(\delta\omega^2)=O(v^6)$), $R=m-v^2/4\alpha+\delta\omega(\mathbf k_0)$. With $1/4\alpha=\tfrac32T$ and $16\alpha^4=t^4/81$:
$$R=m-\tfrac32Tv^2-\tfrac98T\,v^4-\tfrac98T^3\sum_jv_j^4+O(v^6).$$
Splitting $\sum_jv_j^4=(\sum_jv_j^4-\tfrac35v^4)+\tfrac35v^4$ gives RESULT §4 exactly: $R=m-\tfrac32Tv^2-\tfrac98(T+\tfrac35T^3)v^4-\tfrac98T^3(\sum_jv_j^4-\tfrac35v^4)$. **Reproduced.** In signal units ($v^2=\beta^2/3$, $\sum_jv_j^4=\hat q\beta^4/9$): $A=T/2m$, $B(\hat e)=-\tfrac{T}{8m}(1+\hat qT^2)$. **Reproduced.** C5: $m\to0$ gives $R/m\to1-\tfrac32v^2-\tfrac98v^4=\sqrt{1-3v^2}+O(v^6)$, isotropic. C6, body diagonal: $\cos\omega=\cos m\cos\kappa$ gives $\omega=m+\tfrac t2\kappa^2-(\tfrac t{24}+\tfrac{t^3}8)\kappa^4$; the one-dimensional transform in $u=\sqrt3v$ gives $-\tfrac98(T+\tfrac13T^3)v^4$, equal to D1 at $\hat q=\tfrac13$. Axis: $F=\tfrac16k^2-\tfrac1{72}k^4$ gives $-\tfrac98(T+T^3)v^4$, equal to D1 at $\hat q=1$. **Reproduced.**

### D2. The general O1 expansion (K2) (item 2 of the brief)

Signal units, $r(v)=1-Av^2+Bv^4$, $\psi(v)=\ln(1+v)-\ln r(v)=v+p_2v^2+\tfrac13v^3+p_4v^4$ with $p_2=A-\tfrac12$. Inverse $\phi(y)=y+a_2y^2+a_3y^3+\dots$: $a_2=-p_2$, $a_3=2p_2^2-\tfrac13$.

Derivation of $\rho_1$ (a route different in organization from RESULT's: centred differences about $s=\psi(u)$). With $v_{1,2}=\phi(s\pm\eta)$ and $\Phi(y)=r(\phi(y))=1+f_2y^2+f_3y^3+f_4y^4$, where $f_2=-A$, $f_3=2Ap_2$, $f_4=B-A(5p_2^2-\tfrac23)$ (from $\phi^2=y^2+2a_2y^3+(a_2^2+2a_3)y^4$),
$$\rho_1=\frac{\lambda_1\Phi(s+\eta)+\lambda_2\Phi(s-\eta)}{\Phi(s)},\qquad \lambda_{1,2}=\tfrac12\pm\delta,\quad \delta=-\frac{\phi(s+\eta)-2\phi(s)+\phi(s-\eta)}{2[\phi(s+\eta)-\phi(s-\eta)]}.$$
To the order needed, $\delta=-\eta\phi''(s)/4\phi'(s)=\tfrac{p_2}2\eta-\tfrac{4p_2^2-1}2s\eta+O(3)$. With $\tfrac12(\Phi_++\Phi_-)=\Phi(s)+\eta^2(f_2+3f_3s+6f_4s^2)+f_4\eta^4$ and $\Phi_+-\Phi_-=4f_2s\eta+6f_3s^2\eta+2f_3\eta^3+O(4)$, collecting and dividing by $\Phi(s)=1+f_2s^2+\dots$:
$$\rho_1=1+f_2\eta^2+(3f_3+2p_2f_2)s\eta^2+(f_4+p_2f_3)\eta^4+\big[6f_4+3p_2f_3-2(4p_2^2-1)f_2-f_2^2\big]s^2\eta^2+O(5).$$
Substituting and converting $s=u+p_2u^2+\dots$:
- $\eta^2$: $-A$;
- $u\eta^2$: $4Ap_2$;
- $\eta^4$: $B-A(3p_2^2-\tfrac23)$;
- $u^2\eta^2$: $6B+2A-16Ap_2^2-A^2+4Ap_2^2=2A+6B-A^2-12Ap_2^2$.

All four agree with (K2). **Reproduced, including the quadratic and cubic powers of $A$ at fourth order** (the part RESULT records as fixed by one derivation and check (iii) only). Further checks: $\rho_1$ is even in $\eta$ (the formula is odd in numerator and denominator under $v_1\leftrightarrow v_2$), so no $u^3\eta$ or $u\eta^3$ term exists; C1 ($A=\tfrac12$, $B=-\tfrac18$) gives $u^2\eta^2$ coefficient $0$ and $\eta^4$ coefficient $\tfrac5{24}$, matching $1/\cosh\eta$. RESULT's check (ii) was re-derived exactly at $A\to0$: with $\lambda_1=1/(1+e^\eta)$, $x=1+u$, $\lambda_1v_1^2+\lambda_2v_2^2-u^2=2x^2(\cosh\eta-1)$, so $\rho_1=1-2A(1+u)^2(\cosh\eta-1)+O(A^2)$, whose expansion matches every term of (K2) linear in $A$.

Also re-derived: (K1) from pulse spacing $(c\mp v_e)\Delta t_e$; the O1 formula from leg durations in ratio $(u-v_2):(v_1-u)$; (K3) and $g(v)=(1-2A)v^2+(2B-A^2+\tfrac12)v^4$.

### D3. Branch entries (V3–V9)

With $A=T/2m$, $p_2=(T-m)/2m$, $B=-\tfrac T{8m}(1+\hat qT^2)$:
- O1, $u\eta^2$: $4Ap_2=T(T-m)/m^2>0$ (V5).
- O1, $u^2\eta^2$: $\tfrac Tm-\tfrac{3T}{4m}-\tfrac{3\hat qT^3}{4m}-\tfrac{T^2}{4m^2}-\tfrac{3T(T-m)^2}{2m^3}$, which equals V6's first expression; negative since $T>m$ (V6).
- $g_4=\tfrac12-\tfrac T{4m}-\tfrac{T^2}{4m^2}-\tfrac{\hat qT^3}{4m}<\tfrac12-\tfrac14-\tfrac14=0$ (V6).
- O1 rotation, $u=0$: the $\eta^4$ coefficient $B(\hat e)-A(3p_2^2-\tfrac23)$ depends on $\hat e$ only through $-\tfrac{T^3}{8m}\hat q$; axis minus body diagonal $-\tfrac{T^3}{12m}$ (V7).
- O3 rotation, $k_{BA}=e^\eta$ fixes $v_B=\phi(\eta)$; $g(\phi(\eta))=-2p_2\eta^2+4p_2^2\eta^3+[g_4-2p_2(5p_2^2-\tfrac23)]\eta^4$; direction only through $\partial g_4/\partial\hat q=-\tfrac{T^3}{4m}$ (V8).
- O2: $-(A_a-A_b)u^2$, with $\tan m/m$ strictly increasing on $(0,\pi/2)$ (V3). O3 boost: $g_2=1-T/m<0$ (V4).
- Small-$m$ forms in RESULT §6 reproduced.

**All reproduced.** §3.3's statement that $u$-independence of $\rho_1$ through $O(v^4)$ holds iff $(A,B)\in\{(0,0),(\tfrac12,-\tfrac18)\}$ follows from D2 and is reproduced.

### D4. Kernel dependence (V11)

For $f=1-a_2k^2+b_0k^4+b_4Q$: $\omega=m+ta_2k^2-t(b_0k^4+b_4Q)-\tfrac12t^3a_2^2k^4$; massless cone $c^2=2a_2$. Then $mA=c^2/4\alpha=T/2$ (with $a_2$ cancelling) and, with $v^4=4a_2^2\beta^4$, $mB=-\big[\tfrac{(b_0+b_4\hat q)T^3}{4a_2^2}+\tfrac T8\big]$. At the branch kernel, $b_4/4a_2^2=\tfrac18$. **Reproduced.**

### D5. H-SIG and H-PK constants (item 4 of the brief)

- Massless block: $\omega^2=2F+\tfrac13F^2$, so $\omega=\tfrac k{\sqrt3}[1+k^2(\tfrac1{72}-\tfrac{\hat q}{24})]$ along $\hat e$ and $c(\hat e;k_s)=c[1+k_s^2(\tfrac1{24}-\tfrac{\hat q}8)]$, which vanishes identically at $\hat q=\tfrac13$. **Reproduced.**
- Gaussian factor: $\int$ of the normalized Gaussian times $e^{-ih_jq_j^2t/2}$ gives $(1+ih_j\sigma^2t)^{-1/2}$; $|\arg I_0|=\tfrac12\sum_j\arctan(|h_j|\sigma^2t)\le\tfrac12\operatorname{tr}|H|\sigma^2t$; $|I_0|\ge2^{-3/4}$ for $\max_j|h_j|\sigma^2t\le1$. Correct for either sign of $h_j$.
- $\mathbb E|Z|^3$ for a standard normal in three dimensions: $4\pi(2\pi)^{-3/2}\int_0^\infty r^5e^{-r^2/2}dr=32\pi/(2\pi)^{3/2}=8\sqrt{2/\pi}$. Correct.
- $|e^{-i\rho_3t}-1|\le|\rho_3|t\le\tfrac16M_3|\mathbf q|^3t$ gives $|I-I_0|\le\tfrac16M_3\sigma^3t\,\mathbb E|Z|^3=:\varepsilon$. With $|I_0|\ge2^{-3/4}$, $|\arg I-\arg I_0|\le\arcsin(\varepsilon/|I_0|)\le\tfrac\pi2 2^{3/4}\varepsilon$, which gives $C_3=\tfrac\pi2 2^{3/4}\mathbb E|Z|^3/6$. Correct, valid while $\varepsilon/|I_0|\le1$, which $C_3M_3\sigma^3t<1$ implies.
- Near $\mathbf k=0$, $H=\tfrac t3I$ and $\operatorname{tr}|H|=\cot m$, so the bias is $\cot m/(2m\ell^2)$ and $t_{\rm sp}=3\tan m\,\ell^2$. Correct.

**Constants reproduced.** Two statement defects are listed in finding 3.

## Findings and required changes

**1. Single-derivation labels (plan §9).** D1–D4 supply the reviewer's independent second derivation for every fourth-order entry (V6, V7, V8, V11) and for §3.3's fourth-order "iff". *Required:* replace "single-derivation" in V6–V8, V11, §3.3, the header paragraph and the Scope paragraph with "second derivation by the independent result reviewer (paper)". Keep the support layer as paper derivation with exact hand algebra; the exact script remains unauthorized and is not claimed. Update the Scope sentence that calls the result review outstanding.

**2. Controls table incomplete against C-pre.** The "Found" column does not report the C-pre O1 entries: C2 untuned ($u\eta^2$ coefficient $4A_0(A_0-\tfrac12)$; $u^2\eta^2$), C2 tuned ($\tfrac34$), C7 ($4A(A-\tfrac12)$; $-A(2A-1)(6A-1)$) and C4 ($4A(A-\tfrac12)<0$). The summary "All C-pre entries were reproduced" therefore rests on rows that are not shown. The reviewer re-derived each of these from D2 (C7: $2A-4A^2-12A(A-\tfrac12)^2=-A(2A-1)(6A-1)$ with $B=-A^2/2$) and they hold. *Required:* add them to "Found". State that these entries are evaluations of (K2), so their independent support is C1, check (ii) and this review's D2, not a separate control. The plan invariant "C1–C7 results tabulated beside the expected entries" requires the rows.

**3. V10's hypothesis list and conditions.**
- V10 derives H-PK but carries H-PK in its own prefix, so the line reads as assuming its conclusion. *Required:* drop H-PK from V10's prefix, or say "with H-PK replaced by the conditions of §2". The other prefix items stay.
- The bound's conditions are incomplete in the verdict line. *Required:* V10 states the Gaussian envelope, the evaluation on the trajectory through the packet centre, $t\le t_{\rm sp}$, and $C_3M_3\sigma^3t<1$. In §2, $I_0=\prod_j(1+ih_j\sigma^2t)^{-1/2}$ holds only with $\mathbf n_0$ at the packet centre (otherwise the factor $e^{i\mathbf q\cdot\mathbf n_0}$ changes $I_0$ and the lower bound on $|I_0|$); state $\mathbf n_0=0$ there. Define $M_3$ as the supremum of the norm of the third-derivative trilinear form, which is the norm the Taylor bound uses.

**4. V11 replaces P2's kernel.** The prefix cites P2, which fixes $f=\tfrac13\sum_j\cos k_j$, while the line computes for a general $O_h$ kernel. Also, "the clock-cone mismatch $A=\tan m/2m$" misnames $A$, the clock-rate coefficient $c^2/2c_a^2$; the mismatch is $c^2/c_a^2=\tan m/m$. *Required:* state that V11 replaces P2's kernel by a general $O_h$-invariant kernel with $a_2>0$ (comparator, not adopted), with its own massless cone $c^2=2a_2$, and correct the wording of $A$.

**5. V1 carries the collinearity condition.** §3.2 states that for a general $\hat e$, collinearity of pulses and clock trajectories is a configuration condition met only to the order allowed by H-SIG. V1 says "exactly" for every direction class without that condition. *Required:* add it to V1 for the general class, as in V2/§3.2.

**6. Emission of pulses at native counts.** O1 and O3 need pulses emitted at the emitter's count intervals and legs prepared by feedback on a measured Bondi factor. These are supplied apparatus. Plan §4 covers them implicitly (H-TURN: supplied launch; H-READ: ideal reading). *Required (minor):* state in §1 which of H-TURN/H-READ covers emission timing and leg preparation, so the premise table visibly equals §4.

**7. Title conditionality (claim/evidence boundary).** The title states the READS conclusions without the conditional branch or the hypotheses. "Factorized observer branch" partly signals the condition but omits P1/P2 status and H-PK/H-SIG/H-TURN/H-READ. *Required:* qualify the title, for example "On the conditional factorized branch of SM Theorem 4, idealized native clocks read the update frame at second order (boost) and fourth order (rotation)".

**8. C-pre ordering evidence.** The digest establishes the table's content, not its time of writing. Ordering before step 2 rests on the writer's assertion; no checkpoint of the table was pushed before the results. The risk this invariant guards against does not materialize here: every C-pre entry is a function of the controls' own rate functions and (K1)–(K3) only, and the reviewer re-derived each entry independently of step 2. *Required:* state in the invariant table that the ordering is the writer's record, and give its evidence as the digest plus the table's independence from steps 2–6. Do not edit the digested block. The ambiguous "$c_a\neq c_b\neq1$" in its C7 row should be clarified in prose below the table ($c_a\neq c_b$, $c_a\neq1$, $c_b\neq1$), not inside it.

## Answers to the specific questions

1. **Second derivation of V6–V8 and V11.** Completed (D1–D4). No verdict remains single-derivation once finding 1 is applied.
2. **(K2) at fourth order.** Reproduced by an independently organized expansion, including the $A^2$ and $A^3$ terms. The $u^2\eta^2$ coefficient expands as $6B-A+11A^2-12A^3$, and the $\eta^4$ coefficient as $B-\tfrac1{12}A+3A^2-3A^3$.
3. **Branch Legendre transform.** Reproduced, with both C6 brackets.
4. **H-PK constants.** $\mathbb E|Z|^3=8\sqrt{2/\pi}$ and $C_3=\tfrac\pi2 2^{3/4}\mathbb E|Z|^3/6$ are correct. The statement needs the conditions of finding 3.
5. **Order bins.** Reporting READS(B, $v^3$) for O1 separately is the faithful reading. READS(S, N) is defined for "an order-$N$ term", and §2(b) asks for the lowest order. The §6 list did not anticipate an odd order, which exists because $\rho_1$ is odd in $u$ (equivalently, in the excursion sense) at third order. Folding it into the $v^4$ bin would overstate O1's equivalence order; folding it into $v^2$ would be false. The sector verdicts do not change: the boost sector reads at $O(v^2)$ through O2 and O3, and the rotation sector at $O(v^4)$. RESULT records the deviation under "Readings recorded". The $v^3$ term is odd in the excursion sense, so a single laboratory can read it by comparing excursions along $+\hat e$ and $-\hat e$. That is a native reading and needs no comparison across $u$.
6. **Decision rule and controls.** Verdict text follows §6's templates and prefixes. Controls C1–C7 are green on re-derivation (C3: the Hessian $\operatorname{diag}(-1,1,1)/(3\sin\omega^*)$, $\sin\omega^*=2\sqrt2/3$, and $\arccos\tfrac13>\pi/3>2\sqrt2/3$; C4: $c_a^2/c^2=m/\sin m$). The C-pre ordering holds as noted in finding 8.
7. **Novelty and conditionality.** V1/V2 as ELABORATING with no novelty claim is fair. (←) is the standard result that Doppler-factor reciprocity, with an emitter-independent signal speed in a given frame, fixes the time-dilation function. It sits closer to Bondi's k-calculus than to Ives–Stilwell, but RESULT's attribution to the Mansouri–Sexl/Ives–Stilwell determination is acceptable as context. CONFIRMING for V5 under-claims rather than over-claims, which is admissible. Every verdict line carries the §6 prefix and ends "P1 and P2 remain open", apart from findings 3 and 4. No emergent-symmetry claim appears and no premise is adopted.
8. **Hygiene.** Clean. §A.32/§A.33 govern `papers/` prose and this is a verification record, but its register is neutral in any case.

## Output classification

Unchanged from RESULT. V3, V4, V5 and V9 are CONFIRMING (Lemma 4a). V1, V2, V6, V7, V8 and V11 are ELABORATING. V10 is POSITIVE. No NEW.

## Items for the coordinator

- The exact script remains unauthorized. After this review the fourth-order entries have two independent paper derivations. Whether to seek the script as a third, symbolic, layer is an owner decision; this review does not require it.
- Plan §1 makes execution conditional on an owner reason under §A.47 item 2. The preregistration commit cites owner decision #914 comment 7578003806, item A. The coordinator should confirm that this record supplies the reason before landing.
