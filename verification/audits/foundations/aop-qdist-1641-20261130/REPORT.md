# AOP-QDIST-1 (#1641): report

## Status

- **Revision.** r1 of the report. It revises the report reviewed at `f9f7bbcf` (REVISE; required changes R1–R5, nits (a)–(d)). The outcome and every class are unchanged. One class gains a stated condition: C-FG under R-PROD is conditional on reading R-LOC (§3.11).
- **Evidence level.** Model-written paper derivation, awaiting independent non-author review. No kernel was built, no script was run, and every number is hand arithmetic or cited. Each answer states its support layer: kernel (cited by name at the pin), published theorem, paper derivation, or exact algebra.
- **Plan executed.** PLAN.md at `6d8c197c77bf83796a4464d5caf87c7500a1cd6b` (blob `1f89ebf970c3fe5a57253a04f26b7549e0273410`) on `research/aop-qdist-1641-20261130`, guiding draft PR #1665. EVIDENCE.md has blob `c0ef2fbb27b056843a9df8be8a3aa809f026ac22`. The plan is used as frozen (I3). Line references "PLAN:n" are to that blob.
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102` (`D`). Line references "Main:n" and "Substratum:n" are at the pin.
- **Execution authorization and OQ-1.** [#1641 c.7276796655](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7276796655), `amaybaum`, 2026-11-30T11:16:30Z, quoted there verbatim:
  - "Approve the accepted plan at `6d8c197c` for execution once a lane becomes available."
  - "Designate the existing OI-AOP-1 plan writer as the execution writer, with an independent non-author reviewer."
  - "Adopt R-PROD (Cartesian product) as the primary classical composition rule. Retain R-FREE as the comparison case."
  - "The scientific objective is to understand whether OI reproduces classical composition and, if not, precisely where the departure occurs."
  - "Cartesian-product state spaces do not by themselves imply statistical independence of preparations."
  - "Falling outside the R-PROD classical class does not establish non-classicality under every possible definition."
  - "R-PROD is a benchmark for comparison, not a newly adopted foundational OI premise."
  - "The dependence of the conclusion on the composition rule is itself a potentially important scientific result. Neither outcome should be privileged in advance."

  Both frozen branches are therefore run, R-PROD as primary and R-FREE as comparison. Their dependence, and the answer to the stated objective, are in §6.
- **Writer.** The plan writer, designated execution writer by the record above. Planning record: [#1641 c.7275952467](https://github.com/amaybaum/incompleteness/issues/1641#issuecomment-7275952467).
- **Register.**
  - No physical premise is adopted. Every condition is a candidate under test. R-PROD is a comparison benchmark, not an OI premise. A1 stays retired, and E3's reading stays open [E3 open input; E3-VOL deferred].
  - AGENTS.md §A.29 gained an introduce-then-challenge bullet after the pin: PR #1670, merged 2026-11-30T12:12:46Z at `77ae508d71853cc183830bfec8373ce1a632bcc8`. The pin `73341899` predates it.
  - The owner's scope for that bullet is quoted in PR #1670's body (`amaybaum`, 2026-11-30): "Scope: Apply the new principle to future research units only. Keep all existing authorizations and preregistrations unchanged, including the restriction on introducing new physical premises."
  - This unit therefore runs under its existing authorization and frozen plan.
- **Two cosmetic readings from the final delta check.** These are applied as readings of the frozen text; the PLAN blob is unchanged.
  - The Goal link's "Prep-1 and Comp-1, through M-PI" (PLAN:33) is read as R-PROD only.
  - PLAN:315's mention of M-PI is read with the qualifier "(R-PROD only; not applicable under R-FREE)".
- **Inherited line correction.** PLAN:113 cites Main:574 for the framework's ontic parameter dependence. That statement is at Main:420, option (a), and is cited there in this report (§6).

## Goal link (§A.47)

#1641 (tier "High (proposed)", provisional), serving #1169 Gate B (Prep-1, Meas-1, Comp-1; Dyn-1 through C-F only) and #914 rows 5, 7, 8 and 9. The unit decides, for the closed list, whether each condition separates finite quantum systems from classical incomplete access with non-additive counts, and whether it is justified. It reads native status from `main`.

## Level tags

- **[D]** discrimination.
- **[PE]** physical explanation; in Q3 this is for the condition only.
- **[MR]** mathematical reproduction.

Q1 and Q2 are [D], Q3 is [PE] for the condition, and Q4 is [MR]. Nothing in this report is a [PE] finding that OI explains a violation.

***

## 1. Node 0 (decided first): K-IA and quantum reproduction

**Question (PLAN:327).** On the Cont menu for single-system prepare, transform and measure statistics, does K-IA contain a member that reproduces P1 (or P2) with the ontic state inaccessible, and whose count is non-additive?

**Answer: YES** [MR; published construction plus paper derivation].

**The member: the Beltrametti–Bugajski model**, as rendered by Harrigan and Spekkens (2010), section "The Beltrametti-Bugajski model".
- The ontic space is the projective Hilbert space, $\Lambda=P\mathcal H$ (comparator vocabulary used only to define the member's carrier).
- A preparation of pure state $\psi$ is the point law $\delta_\psi$.
- A POVM $\{E_k\}$ is the response kernel $\xi_k(\lambda)={\rm tr}(|\lambda\rangle\langle\lambda|E_k)$ (comparator). This is a Markov kernel from $\Lambda$ to the finite outcome set: it is non-negative and continuous, and it sums to 1.
- Harrigan and Spekkens give ${\rm Pr}(k\mid M,\psi)={\rm tr}(|\psi\rangle\langle\psi|E_k)$ (comparator). Mixed preparations are convex sums of point laws.
- Paper derivation: a unitary $U$ acts as the measurable bijection $\lambda\mapsto U\lambda$, and $\xi_k(U\lambda)={\rm tr}(|\lambda\rangle\langle\lambda|U^\dagger E_kU)$. So "transform then measure" is reproduced.
- The member therefore lies in K-IA as frozen (PLAN:98–104): $\Omega$ of any cardinality, laws as preparations, Markov kernels as transformations and readouts.
- A single readout reveals only $k$, never $\lambda$, so the ontic state is inaccessible.

**Non-additivity (exact algebra, hand-checked).**
- Take the readout $z=\{|z^+\rangle\langle z^+|,|z^-\rangle\langle z^-|\}$ and the preparations $z^+$ and $x^+$. Their record laws are $(1,0)$ and $(1/2,1/2)$.
- With uniform weights, $N_I$ is $1$ on each singleton.
- On $\{z^+,x^+\}$, $I(L;R)=h(1/4)-\tfrac12\ln2=\tfrac34\ln\tfrac43\approx0.2158$, so $N_I=(4/3)^{3/4}\approx1.241<1+1$.
- The same construction works for P2.

**Composites.**
- Under R-PROD, node 0 does not apply (PLAN:331).
- Under R-FREE, the same construction on the joint pure-state space $P(\mathcal H_1\otimes\mathcal H_2)$ is a member. Its marginalization maps send $\lambda$ to the reduced operator, which is the component's operational description, as R-FREE requires (PLAN:108).
- It reproduces every composite prepare, transform and measure statistic, including every ancilla level of the five-condition setting. **Node 0's composite part under R-FREE: YES** [MR; paper derivation].

**Consequence, fixed in advance (PLAN:328–332).**
- Q2 = NO for every O candidate whose statement depends only on single-system statistics: C-A, C-J, C-B, C-C and C-F.
- Under R-FREE, the same holds for C-D2, C-E, C-G and C-FG.
- No ML candidate is decided by node 0.

**Skepticism check.** Node 0 is unfavourable to any operational separation, and it was checked for three ways it could be vacuous:
- The member is ψ-complete and preparation contextual, but neither property is excluded by K-IA as frozen.
- The count is computed from record laws only.
- The reproduction is exact, not approximate.

## 2. Controls (evaluated before any classification; I6)

| Control | Known answer (PLAN §5) | Obtained | Support | Result |
|---|---|---|---|---|
| K1 | Count 1 on singletons; 2 on $\{(0,0),(1,0)\}$; 1 on $\{(0,0),(0,1)\}$; $3/2^{2/3}$ on the triple; $D_M=2$ on the pair and the triple | $h(1/3)=\ln3-\tfrac23\ln2$, so $\exp h(1/3)=3/2^{2/3}\approx1.890<2$. $(1,0)$ gives 1, which is less than $1+1$. $(1/2,1/2)$ gives 2. $(0,0)$ and $(0,1)$ share record 0, so $D_M=2$ on both sets | Exact algebra | PASS |
| K2 | Laws distinct; $N_R=2$ on the pair and the triple; $I$ goes from $t$ to $2t/3$ | $\Pr(R{=}1)=1/4,3/4,1/2$. On the pair and the triple, $\Pr(R{=}1)=1/2$, so $N_R=2$. On the pair, $I=\ln2-h(1/4)=t\approx0.1308$. On the triple, $I=\ln2-\tfrac13(2h(1/4)+\ln2)=2t/3$. Singleton $N_I=1$ and pair $N_I=e^t\approx1.140<2$ (non-additive) | Exact algebra | PASS |
| K3 | Noncontextual model; purification; $N_I$: 1 on singletons, 2 on $\{12\},\{34\}$, $\approx1.24$ on $\{12\},\{13\}$ | Noncontextual by construction (Spekkens 2007). Purification: Disilvestro and Markham (2017) Theorem 1 and the text before it, confirmed. Record laws $(1,0)$, $(0,1)$, $(1/2,1/2)$. $N_I(\{12\},\{34\})=2$, and $N_I(\{12\},\{13\})=(4/3)^{3/4}\approx1.241<2$ | Literature; exact algebra | PASS |
| K4 | `diagTheory`: (i), (ii), (iii), (v) yes, (iv) no, sealed core; a non-additive interface | Kernel facts cited: `five_way_minimality` (RankGapTheory.lean:702), `diag_validity`, `diag_inert`, `diag_iteratedAncillaClosure`, `diag_systemToLevelOne`, `diag_realizesSealedOICore`. Interface: `readout := fun _ k => localLuders k` (DiagonalTheory.lean:288). `localLuders k` keeps the block whose ancilla index is $k$ (OperationalAssembly.lean). On the diagonal input with ancilla value $a$ it returns outcome $a$ with probability 1, which gives K1's record laws. For why `diagTheory` counts as a K-IA member, see §3.13, C-G | Kernel (cited); paper reading | PASS |
| P1 | $Q=2$ on an orthogonal pair; eigenvalues $(1\pm\sqrt p)/2$; (i)–(v); preparation contextual | $p=0$ gives eigenvalues $(1/2,1/2)$ and $Q=2$ (comparator). `exactAll_iff_physical_general`. Spekkens 2005: proofs "apply to two-dimensional Hilbert spaces" | Exact algebra; kernel; published theorem | PASS |
| P2 | (i)–(v); no maximally ψ-epistemic model; no KS-noncontextual model | `general_characterization`; Barrett et al. 2014 ($d\ge3$); Kochen and Specker 1967 ($d=3$) | Kernel; published theorems | PASS |
| A-1 | Q3 = NO through J1; never DISTINGUISHES-AND-JUSTIFIED or DISTINGUISHES-CONDITIONALLY | J1 fails (Hilbert space, trace rule), so Q3 = NO. On Cont, Q2 = NO (the node 0 member), so the class is DOES-NOT-DISTINGUISH | Rule; node 0 | PASS |
| A-3 | Q3 = NO through J3 with J1 passing | J1 passes. J3 fails: it is a Masanes–Müller postulate. EVIDENCE §5 sources contain no route (a) or (b) derivation of it. Q3 = NO | Rule | PASS (J3 exercised) |
| A-4 | Q3 = NO through J3 with J1 passing | J1 passes. J3 fails: Hardy axiom 3. No route (a) or (b) derivation. Q3 = NO | Rule | PASS (J3 exercised) |
| A-5 | Q3 = NO, never YES or COND | J1 passes. J3 fails: CDP Postulate 1. The offered route (c) principle cannot meet J3's exception (PLAN:213). Independently, CDP state that "the purification principle is equivalent to" a reversible-simulation statement (arXiv:1011.6451v3, Introduction), so the principle is presented as equivalent to $X$ and fails route (c)'s "not equivalent" clause. Q3 = NO | Rule; source text | PASS |
| J-POS | Q3 = YES; class DOES-NOT-DISTINGUISH | J1 passes. J2 holds through route (b). J3 holds through its exception. Q3 = YES. Quantum and classical both satisfy it, so the class is DOES-NOT-DISTINGUISH | Rule | PASS (near-tautology: calibrates passability only) |

**All controls are green.** K1–K4 each show non-additivity. Verdicts may be printed.

## 3. Candidate records

Each row gives: polarity; menu; branch; Q1 [D]; Q2 [D]; Q3 [PE, condition only], with the J2 route and J3 status; Q4 [MR]; the class; and the sources consulted beyond EVIDENCE §5 (I13, at most one).

### 3.1 M-GNC (ML; F, Spekkens 2005 qubit set and the Mazurek et al. protocol; both branches)

- **Q1 = YES** [D; published theorem]. No ontological model of the qubit statistics on Spekkens' finite preparation set is preparation noncontextual (Spekkens 2005), and K-IA members are ontological models. For $d\ge3$ this follows from M-KS by nesting (§3.5).
- **Q2 = YES** [D; paper derivation; literature].
  - K1: re-modelled on the visible bit, with $a,c\mapsto\delta_0$ and $b\mapsto\delta_1$. Operational equivalence classes map to single laws, and the single measurement makes measurement noncontextuality trivial. K1 as drawn is preparation contextual, since $a\ne c$ ontically; only the re-model obeys $X$.
  - K2: as drawn. Since $\Pr(R{=}1)=\tfrac14+\tfrac12p_B$ is invertible, the operational state fixes the law of $B$ affinely.
  - K3: by construction (Spekkens 2007).
  - K4: as K1.
- **Q3 = UNDETERMINED** [PE].
  - J1 holds and J3 holds, since $X$ is not a listed postulate.
  - Route (a): none; Main:582 states that Spekkens noncontextuality "is not claimed".
  - Route (b): none. Mazurek et al. observe a violation of a noncontextuality inequality. That bears on quantum statistics and does not force $X$.
  - Route (c): **not met.** The principle offered is Leibniz's methodological principle $P$ (Spekkens 2019, abstract): "if an ontological theory predicts two scenarios that are ontologically distinct but empirically indiscernible, then this theory should be rejected and replaced by one relative to which the scenarios are ontologically the same."
  - **What Spekkens 2019 says.**
    - Generalized noncontextuality "is motivated in a manner that is precisely analogous to the Leibnizian methodological principle".
    - To understand it as a special case "it is necessary to reconceive the latter at the level of epistemology".
    - "A detailed discussion is beyond the scope of this work", citing a work "In preparation, 2019".
  - **What Mazurek et al., Appendix A, say (in full):** "The notion of noncontextuality can be understood as a version of Leibniz's Principle of the Identity of Indiscernables, specifically, the physical identity of operational indiscernables. Other instances of the principle's use in physics include the inference from the lack of superluminal signals to the lack of superluminal causal influences (which justifies Bell's assumption of local causality [51]), and Einstein's inference from the operational indistinguishability of accelerating frames and frames fixed in a gravitational field to the physical equivalence of such frames. The question of whether nature admits of a noncontextual model can be understood as whether it adheres to this version of Leibniz's principle, at least within the framework of ontological models that underlies the discussion of noncontextuality."
  - **Reading.** Both sources present $X$ as a version or analogue of $P$ ("can be understood as"; "precisely analogous"). Neither derives $X$ from $P$. That is the §9 line "motivation rather than a derivation": Q3 is not COND, and execution continues.
  - **Support check, recorded for the reviewer.** The supporting instances named (local causality from no-signalling; the equivalence principle; in Spekkens 2019 also the induction experiment) are instances of $P$ in its ontological form. Spekkens 2019 says the noncontextuality reading needs the epistemic reformulation. So the same ontological/epistemic gap applies to Mazurek et al.'s instances: their support would not transfer to the reformulated principle even if a derivation existed.
- **Q4 = OPEN** [MR]. Main:582: "not claimed"; #914 O-CTX is blocked on O-INS.
- **Class: OPEN** at "Q3: J2 route (c) not met (motivation, not derivation); no route (a) or (b)".
- **Pressure test (§A.31; this was the plan's leading favourable branch).** The plan named this candidate as the possible COND, so it got the full test. The test confirms the downgrade: the decisive step is deferred by the source itself. An assumption-watch marker is recorded as lead L1, narrowed as stated there.
- Sources beyond EVIDENCE §5: none (Mazurek et al. read in its arXiv version, arXiv:1505.06244).

### 3.2 M-FIN (ML; Cont; both branches)

- **Q1 = YES** [D; paper derivation; Hardy 2004; Main:574].
  - Hand argument (Hardy's excess-baggage pattern). Suppose $|\Omega|$ is finite. There are infinitely many pure qubit states and finitely many subsets of $\Omega$, so two distinct pure states $\psi\ne\varphi$ have ontic distributions with the same support $S$.
  - The projective test $\{|\psi\rangle\langle\psi|,1-|\psi\rangle\langle\psi|\}$ (comparator) gives outcome $\psi$ with probability 1 on preparation $\psi$. So its response is 1 on every point of $S$, all of which have positive mass.
  - Preparation $\varphi$ then also gives outcome $\psi$ with probability 1. That contradicts $|\langle\psi|\varphi\rangle|^2<1$ (comparator).
  - The argument uses one measurement per pair, so measurement contextuality does not evade it. It needs the Cont menu: for any finite menu, EVIDENCE E-9's finite model reproduces the table.
- **Q2 = YES** [D]. K1–K4 have finite carriers.
- **Q3 = UNDETERMINED** [PE].
  - J1 holds; J3 holds.
  - Route (a): none. Main:48 (Lemma 1) gives finiteness of the visible space only, and Main:62 leaves the total cardinality open. A1 is retired.
  - Route (b): none.
  - Route (c): barred by the M-FIN limit (PLAN:187, :220).
  - No step yielded YES or COND, so the §9 M-FIN stop did not fire.
- **Q4 = OPEN** [MR]. Main:62 leaves the total cardinality open [E3 open input; E3-VOL deferred: a cardinality reading of E3 is not used].
- **Class: OPEN** at "Q3: no route (a) or (b); route (c) barred".
- **Relation to A1.** A1 implies M-FIN, and M-FIN does not imply A1. Nothing here posits either. A finite ontic carrier could be examined as a separate hypothesis in its own unit, but it does not reinstate A1 here.
- Sources beyond EVIDENCE §5: none.

### 3.3 M-PI (ML; F, PBR menu; R-PROD only, not applicable under R-FREE)

- **Q1 = YES** [D; published theorem]. Pusey et al. (2012): with preparation independence on product preparations, no model reproducing the PBR statistics is ψ-epistemic. Their entangled joint measurement is a joint readout kernel, which R-PROD admits.
- **Q2 = NO** [D; paper derivation].
  - K1's two pure operational states (visible 0 and visible 1) are perfectly distinguishable. So in every model reproducing its record laws, their ontic distributions have disjoint supports up to null sets. Every such model is ψ-ontic in Harrigan and Spekkens' sense, and none obeys "ψ-epistemic".
  - K4 is the same.
  - K2 and K3 do admit X-obeying models: K2 by a three-point re-model with a shared ontic point, and K3 by its overlapping epistemic states. These are recorded but do not change the answer.
  - The NO comes from the existential clause "ψ-epistemic" (lead L4). It is not evidence that preparation independence fails to separate.
- **Q3:** not needed for the class (rule 1). J1 holds; J2 has no route located.
- **Q4 = OPEN** [MR]. The ontic parameter dependence of Main:420, option (a), is distinct from preparation independence.
- **Class (R-PROD): DOES-NOT-DISTINGUISH.**
- **R-FREE: not applicable** (PLAN:116): preparation independence is undefined for non-product composites. It is removed from that branch's scored list.
- Owner distinction preserved: the product carrier does not by itself give preparation independence. M-PI tests it as a separate condition.
- Sources beyond EVIDENCE §5: none.

### 3.4 C-D1 (ML; Cont, $d\ge3$; both branches)

- **Translation (stated first, PLAN:340).**
  - Replace $|\langle\varphi|\psi\rangle|^2$ by $\omega(\varphi,\psi)=\inf\{e(\psi): e\text{ accessible},\ e(\varphi)=1\}$. The condition is $\mu_\psi(\Lambda_\varphi)=\omega(\varphi,\psi)$ for all pure $\varphi,\psi$, where $\Lambda_\varphi$ is the support of $\mu_\varphi$.
  - On the Cont menu, $e(\varphi)=1$ with $0\le E\le1$ forces $E\ge|\varphi\rangle\langle\varphi|$ (comparator). So $\omega=|\langle\varphi|\psi\rangle|^2$, which is BCLM's definition exactly, and the translation preserves the theorem's hypotheses.
- **Q1 = YES** [D; published theorem]. Barrett et al. (2014), $d\ge3$. The qubit exception is the Kochen–Specker model, maximally ψ-epistemic for projective measurements (Leifer and Maroney 2013). For non-projective qubit measurements, Ray, Chaturvedi and Saha give a no-go. A $d\ge3$ separation does not reach AoP's qubit benchmark.
- **Q2 = YES** [D; paper derivation].
  - K1 and K4: distinct pure states have $\omega=0$ and disjoint supports in the re-model.
  - K2: the only accessible effect certain on input 0 is the unit effect, so $\omega=1$ both ways. The re-model $\Omega=\{x,y\}$ with $\xi(1|x)=0$, $\xi(1|y)=1$, input 0 $=(3/4,1/4)$ and input 1 $=(1/4,3/4)$ has full overlapping supports.
  - K3: $\omega(\{12\},\{13\})=1/2=\mu_{\{13\}}(\{1,2\})$, and disjoint pairs give $0=0$.
- **Q3 = UNDETERMINED** [PE].
  - J1 holds in translation; J3 holds.
  - No route (a) or (b).
  - Route (c) would chain Leibniz's principle to preparation noncontextuality to maximal ψ-epistemicity (Leifer and Maroney 2013, for models of quantum statistics). Its first link is the motivation found under M-GNC, so it is not met.
- **Q4 = OPEN** [MR].
- **Class: OPEN** at "Q3: no route".
- Sources beyond EVIDENCE §5: none.

### 3.5 M-KS (ML; F, a finite Kochen–Specker set, $d\ge3$; both branches)

- **Q1 = YES** [D; published theorem]. Kochen and Specker (1967). The qubit exceptions are Bell (1966) and Kochen and Specker (1967); the benchmark is not reached.
- **Q2 = YES** [D; paper derivation].
  - K1 and K4: one deterministic readout, so measurement noncontextuality is trivial.
  - K2: re-model with the flip bit in the ontic state, $\Omega=\{0,1\}^2$, $R=B\oplus F$, deterministic, with the stated laws.
  - K3: outcome deterministic, and noncontextual by construction.
- **Q3 = UNDETERMINED** [PE]. No route (a) or (b). Route (c) via Mazurek et al., Appendix A, reads KS noncontextuality as "an application of measurement noncontextuality to projective measurements in quantum theory". That inherits M-GNC's unmet first link.
- **Q4 = FAILS, in the exact-reproduction scope** [MR].
  - Main:582 says that for $d\ge3$ and a family containing a Kochen–Specker set, "every deterministic account reproducing the exact statistics must assign values contextually".
  - It says that in the constructed realization "an outcome's value can depend on the instrument through the threshold order".
  - It says the realization reproduces the statistics "within the stated accuracy".
  - So contextuality is forced for exact reproduction. The realization itself is stated to permit instrument-dependent values, not to require them at finite accuracy.
  - The FAILS reading places OI's stated architecture on the quantum side of $X$ for exact reproduction only. It is reproduction by a contextual classical mechanism, not explanation.
- **Class: OPEN** at "Q3: no route".
- **Nesting check (PLAN:183).** M-KS Q1 = YES at $d\ge3$ entails C-D1 Q1 = YES and the preparation part of M-GNC Q1 = YES at $d\ge3$. Recorded answers: YES, YES, YES. Consistent.
- Sources beyond EVIDENCE §5: none.

### 3.6 M-LG (ML; F, three-time qubit protocol; both branches)

- **Q1 = YES** [D; published theorem]. Leggett and Garg (1985): macrorealism with noninvasive measurability gives $K\le1$. The comparator gives $C_{12}=C_{23}=1/2$, $C_{13}=-1/2$ and $K=3/2$ (values as at Main:496).
- **Q2 = YES** [D; paper derivation].
  - K1: passive reads under the identity, noninvasive.
  - K2: an apparatus-noise readout that leaves $B$ undisturbed.
  - K3: a noninvasive re-model reproducing the stated single-readout laws (the toy theory as drawn is invasive).
  - K4: as K1.
- **Q3 = UNDETERMINED** [PE]. No route located. Main:496 shows a classical model with invasive permutation instruments reaching $K=3/2$, so noninvasiveness is not a property of classical models as such.
- **Q4 = FAILS** [MR]. Main:496: the intervention dilation's invasive permutation instruments return $K=3/2$.
- **Class: OPEN** at "Q3: no route".
- Sources beyond EVIDENCE §5: none (the Leggett–Garg record is in EVIDENCE §5).

### 3.7 C-C (O; Cont; both branches)

- **AoP's definition, read first.** Reverse Physics v2, §5, defines a classical ensemble space as "the set of probability distributions" over the classical state space. It says "the space of classical ensembles is akin to a Choquet simplex, while the quantum one is not". So the classical side of Theorem 6 assumes the observer's ensembles are laws over the states, that is, full access.
- For an O condition (PLAN:154), the candidate is read on the operational ensemble space: preparations modulo operational equivalence, mixed by convex combination.
- **Q1 = YES** [D]. Density operators (comparator) admit non-unique decompositions.
- **Q2 = NO** [D; literature; node 0]. K3's operational ensemble space has non-unique decompositions: the uniform law is $\tfrac12\{12\}+\tfrac12\{34\}=\tfrac12\{13\}+\tfrac12\{24\}$. Its count is non-additive (K3). The node 0 member's operational ensemble space is the Bloch ball.
- **Q3:** not needed.
- **Q4 = OPEN** [MR].
- **Class: DOES-NOT-DISTINGUISH.**
- Lead L2: AoP's classical-versus-quantum criterion compares a classical ontic ensemble space with a quantum operational one. Under incomplete access the classical operational ensemble space is a linear image of a simplex and need not be a simplex.
- Sources beyond EVIDENCE §5: none.

### 3.8 C-D2 (O; Cont; composites under each branch)

- **Q1 = YES** [D; published theorem]. Chiribella et al. (2011) (comparator).
- **Q2 = NO** [D; literature].
  - K3 satisfies purification: Disilvestro and Markham (2017), Theorem 1, existence and equivalence up to permutations of the reference systems, confirmed. Its count is non-additive.
  - The toy theory's composite ontic space is the product of the components' spaces (Spekkens 2007), so K3 is an R-PROD member, and a fortiori an R-FREE member.
  - Under R-FREE the node 0 composite member also satisfies purification.
- **Q4 = OPEN** [MR]. Main:364 makes purification a reconstruction hypothesis beyond any fixed finite carrier.
- **Class: DOES-NOT-DISTINGUISH** (both branches).
- Sources beyond EVIDENCE §5: none.

### 3.9 C-B (O; Cont; both branches)

- **AoP's conditions, read first.** Carcassi and Aidala (2023), §VII: "1. single states count as one 2. finite continuous regions correspond to finite state quantification 3. state quantification is additive on disjoint regions", with "The quantum measure sacrifices the third". C-B is (1) and (2).
- **Q1 = YES** [D; exact algebra]. $S_{\rm vN}(\rho)\le\ln d$ (comparator), so the quantum count is at most $d$ on any region, and it is 1 on a pure state.
- **Q2 = NO** [D; node 0]. The quantum count is a functional of operational states (density operators are fixed by record laws on Cont, comparator), and the node 0 member has the same operational states, so it satisfies (1) and (2) with a non-additive count.
- **Q4 = OPEN** [MR] [E3 open input; E3-VOL deferred]. No finite-region count of OI's model is read.
- **Class: DOES-NOT-DISTINGUISH.**
- Lead L2 applies: AoP's §VII classical comparison counts ontic states (counting or Liouville measure), not operational ones.
- Sources beyond EVIDENCE §5: none.

### 3.10 C-F (O; Cont, single system; both branches)

- **Q1 = YES** [D] (comparator).
- **Q2 = NO** [D; node 0]. The member's unitaries are measurable bijections, so every pair of operational pure states is joined by a continuous path of reversible transformations.
- **Q4 = FAILS** [MR; kernel]. `permTheory_dense_ceiling` and `permTheory_phase_ceiling` (#914 rows 8, 9).
- **Class: DOES-NOT-DISTINGUISH.** The finite-carrier reading of EVIDENCE §6 ("assumed if the classical carrier is finite") is not scored: K-IA is unrestricted (PLAN:105).
- Sources beyond EVIDENCE §5: none.

### 3.11 C-FG (O; Cont with ancilla levels; branch-dependent)

- **Representation reading R-LOC** (the reading of PLAN:107 and :111 used here). Under R-PROD, every operation the theory treats as acting on one factor is represented by the product of its kernel with the identity on the other factor. That covers $U\otimes1$, $1\otimes V$, a system family at an ancilla level, and the rule-(e) ancilla readout. Joint kernels represent only operations the theory treats as joint.
- **Q1 = YES** [D; kernel]. `exactAll_iff_physical_general`, for carriers of dimension $d\ge2$, the comparator's range (PLAN:92).
- **Q2, R-PROD under R-LOC = YES** [D; paper derivation resting on Bell's theorem, named].
  - Suppose an R-PROD member satisfied (i)–(v). Its available families would be exactly the finite Kraus instruments at every ancilla level (kernel). Then on the level-2 carrier (system qubit, ancilla qubit) it would reproduce a maximally entangled input (comparator) with:
    - local unitaries $U\otimes1$ and $1\otimes V$, from (iv);
    - a system readout, by (ii) and (iii);
    - the ancilla readout of rule (e).
  - Under R-LOC these are product kernels, so the statistics take the form $\int\mu(d\omega_1d\omega_2)\,\xi_x(a|\omega_1)\,\xi_y(b|\omega_2)$ with a correlated joint law, as the owner's first distinction allows.
  - For $[-1,1]$-valued local expectations, $A_x(B_y+B_{y'})+A_{x'}(B_y-B_{y'})\le2$ pointwise, so the CHSH value is at most 2. The comparator reaches $2\sqrt2$. This is a contradiction.
- **Without R-LOC, Q2 under R-PROD = NO.** R-PROD also allows joint kernels on the product (PLAN:107). A Borel isomorphism $P(\mathbb C^4)\cong P(\mathbb C^2)\times P(\mathbb C^2)$ (comparator) carries the R-FREE joint pure-state member onto a product carrier, with every operation a joint kernel, and that member satisfies (i)–(v).
- **Q2, R-FREE = NO** [D; node 0 composite]. The joint pure-state member reproduces exact finite QM at every level and so satisfies (i)–(v).
- **Q3 = NO** [PE]. J1 fails (complex matrix kinematics), and J3 fails (GeneralCarrier conditions).
- **Q4 = FAILS** [MR; kernel]. #914 rows 8, 9: no dense unitary control, so (iv) fails.
- **Class.**
  - R-PROD: DISTINGUISHES-BUT-ASSUMED, **conditional on R-LOC**. Without R-LOC it is DOES-NOT-DISTINGUISH.
  - R-FREE: DOES-NOT-DISTINGUISH.
- Sources beyond EVIDENCE §5: one, Clauser, Horne, Shimony and Holt, *Phys. Rev. Lett.* **23**, 880 (1969) (Crossref record confirmed), for the CHSH form.

### 3.12 C-E (O; Cont; composites under each branch)

- **Q1 = YES** [D; published]. Complex QM is locally tomographic (Hardy 2001; Barrett 2007) (comparator).
- **Q2 = NO** [D; paper derivation; Barrett 2007]. Take K1 ⊗ K1 under R-PROD, with accessible protocols the products of the local visible readouts and their post-processings. Its composite operational state is the joint law of $(v_1,v_2)$, which local readouts determine. It is non-additive through its components, and it is also an R-FREE member.
- **Q4 = OPEN** [MR]. #914 row 5 (K2) is open.
- **Class: DOES-NOT-DISTINGUISH** (both branches).
- **#914 rows 5 and 7** [D]. Local tomography holds in classical incomplete-access composites. So, as a subsystem principle, it cannot by itself supply the quantum-specific content K2 or Kₙ is to carry. This decides nothing about whether K2 or Kₙ hold.
- Sources beyond EVIDENCE §5: none.

### 3.13 C-A, C-J, C-G (O)

- **C-A (F; both branches).**
  - Q1 = YES [D; exact algebra, AoP Eq. 2 (comparator)]: singleton count 1, orthogonal sets additive, the $\{z^+,x^+\}$ count $\approx1.517<2$, and the pair-to-triple decrease $2\to3/2^{2/3}$.
  - Q2 = NO [D]: K1 satisfies all four properties (§2).
  - Q3 = UNDETERMINED: J1 and J3 hold; no route.
  - **Q4 = OPEN** [MR] at "native preparation of the stipulated inputs not sourced". The passive interface supplies the needed prior only if the preparation family "is actually accessible with the same dynamics and hidden prior" (Substratum:344, by the same accessibility condition).
  - **Class: DOES-NOT-DISTINGUISH.** P-COUNT is not used.
- **C-J (F; both branches).**
  - Q1 = YES [D]: $z$ readout on $\{z^+,x^+\}$, $N_R=e^{h(1/4)}\approx1.755>N_I\approx1.241$ (comparator).
  - Q2 = NO [D]: K2 singleton, $N_R=e^{h(1/4)}>1=N_I$.
  - Q4 = OPEN [MR]: the passive interface's deterministic readout gives $N_I=N_R$, and no noisy native readout is stated.
  - **Class: DOES-NOT-DISTINGUISH.**
- **C-G (Cont; both branches).**
  - Q1 = YES [D; kernel].
  - Q2 = NO [D; kernel plus the frozen K4 paper reading]: `diagTheory` satisfies each of (i), (ii), (iii) and (v), and carries K4's non-additive interface. Under R-FREE, the node 0 composite member also satisfies each.
  - **Why `diagTheory` is a K-IA member** (paper reading):
    - On diagonal inputs, each available branch is completely positive and diagonal-preserving, so it maps diagonal matrices to diagonal matrices with non-negative entries. It therefore acts as a substochastic matrix on the basis labels.
    - Validity makes the branches' traces sum to the input trace, so each family is a Markov kernel on the finite label set.
    - Restricted to diagonal inputs, the theory is thus a finite classical model: $\Omega$ is the set of basis labels, preparations are diagonal laws, and operations are Markov kernels.
  - Q4 = OPEN [MR]: not traced for `permTheory`.
  - **Class: DOES-NOT-DISTINGUISH.**

## 4. Scored results

| ID | Pol. | Q1 | Q2 (R-PROD / R-FREE) | Q3 | Q4 | Class R-PROD | Class R-FREE |
|---|---|---|---|---|---|---|---|
| M-GNC | ML | YES | YES / YES | UNDET. (route (c) motivation only) | OPEN | OPEN | OPEN |
| M-FIN | ML | YES | YES / YES | UNDET. | OPEN | OPEN | OPEN |
| M-PI | ML | YES | NO / — | — | OPEN | DOES-NOT-DISTINGUISH (existential clause, L4) | not applicable |
| C-D1 | ML | YES ($d\ge3$) | YES / YES | UNDET. | OPEN | OPEN | OPEN |
| M-KS | ML | YES ($d\ge3$) | YES / YES | UNDET. | FAILS under exact reproduction; within stated accuracy, permitted but not forced | OPEN | OPEN |
| M-LG | ML | YES | YES / YES | UNDET. | FAILS | OPEN | OPEN |
| C-C | O | YES | NO / NO | — | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-D2 | O | YES | NO / NO | — | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-B | O | YES | NO / NO | — | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-F | O | YES | NO / NO | — | FAILS | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-FG | O | YES | YES under R-LOC (NO without) / NO | NO | FAILS | DISTINGUISHES-BUT-ASSUMED, conditional on R-LOC | DOES-NOT-DISTINGUISH |
| C-E | O | YES | NO / NO | — | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-A | O | YES | NO / NO | UNDET. | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-J | O | YES | NO / NO | — | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |
| C-G | O | YES | NO / NO | — | OPEN | DOES-NOT-DISTINGUISH | DOES-NOT-DISTINGUISH |

"—" means not needed for the class (§4 rule 1) or not applicable.

**Candidate sets (I12).**
- R-PROD scores all 15 candidates of PLAN §3.
- R-FREE scores 14: M-PI is not applicable, because preparation independence is undefined for non-product composites (PLAN:116).

## 5. Outcome (generated from §4 by the first-match rule of PLAN §7)

**R-PROD (primary benchmark)** [D].
- Rule 1: no control failed.
- Rule 2: no DISTINGUISHES-AND-JUSTIFIED.
- Rule 3: no DISTINGUISHES-CONDITIONALLY.
- Rule 4: there is an ASSUMED candidate (C-FG, conditional on R-LOC), but OPEN candidates exist (M-GNC, M-FIN, C-D1, M-KS, M-LG).
- Rule 5: not every candidate is DOES-NOT-DISTINGUISH.
- Rule 6 fires: **INCONCLUSIVE**, at the first OPEN candidate in §8 order, **M-GNC, Q3, step "J2 route (c) not met: the cited sources motivate generalized noncontextuality by analogy with Leibniz's principle and defer the derivation; no route (a) or (b)".**
- The outcome is the same with or without R-LOC: without it, C-FG becomes DOES-NOT-DISTINGUISH and the OPEN candidates still decide rule 6.
- Already classified:
  - DISTINGUISHES-BUT-ASSUMED: C-FG, conditional on R-LOC.
  - DOES-NOT-DISTINGUISH: M-PI, C-C, C-D2, C-B, C-F, C-E, C-A, C-J, C-G.

**R-FREE (comparison case)** [D].
- Rules 1–3: as for R-PROD.
- Rule 4: no ASSUMED candidate.
- Rule 5: OPEN candidates exist.
- Rule 6 fires: **INCONCLUSIVE**, at **M-GNC, Q3, the same step.**
- Already classified as DOES-NOT-DISTINGUISH: C-FG, C-C, C-D2, C-B, C-F, C-E, C-A, C-J, C-G. M-PI is not applicable.

**Verdict line.** INCONCLUSIVE under both R-PROD and R-FREE, at M-GNC (Q3, J2 route (c) not met). No physically justified distinguisher was found on the closed list [D; PE for conditions].

**Answer to the owner's question** [D, with justification status; not PE about OI].
- On the closed list, no operational single-system condition separates quantum non-additivity from classical incomplete access. Node 0's classical model reproduces the single-system statistics exactly.
- The separating conditions are all model-level: M-GNC, M-FIN, C-D1 ($d\ge3$), M-KS ($d\ge3$) and M-LG. Each separates at [D], with Q1 and Q2 YES, and none has a justification route. Each is OPEN at Q3.
- The one composition-level separator under R-PROD, the five completion conditions jointly, holds only under R-LOC and is a relocation: it is stated in complex matrix kinematics, and its separation rests on Bell's theorem.
- The open step that would change the outcome first is a published derivation of generalized noncontextuality from a principle with independent support.
- OI's stated realization permits contextual value assignment (Main:582), with contextuality forced only under exact reproduction of the M-KS statistics, and reproduces the M-LG violation through invasive instruments (Main:496) [MR]. Reproduction of that kind does not explain why those mechanisms give exactly quantum statistics.

## 6. Dependence on the composition rule, and the owner's composition objective

[D; MR for native placement]

1. **Outcome.** The outcome is invariant: INCONCLUSIVE at M-GNC under both branches, with or without R-LOC.
2. **Classes.** Only two classes change: C-FG (DISTINGUISHES-BUT-ASSUMED under R-PROD with R-LOC, DOES-NOT-DISTINGUISH otherwise) and M-PI (DOES-NOT-DISTINGUISH under R-PROD, not applicable under R-FREE). All single-system results are rule-independent.
3. **Mechanism.** Under R-PROD, the separation by (i)–(v) comes entirely from R-LOC: operations the theory treats as acting on one factor are product kernels, so the CHSH bound applies. **If such local operations may be joint kernels on the product, the separation vanishes** (§3.11). The same holds under R-FREE. So the five completion conditions discriminate quantum from classical incomplete access only through a locality constraint on how local operations are represented on the classical side, not through any single-system feature.
4. **Native placement** [MR; Main:420, option (a), correcting the line number inherited from PLAN:113].
   - Main:420 states: "At the microstate level, one wing's response depends on the remote setting. Operational no-signaling is an additional requirement on the averaged outcomes, not a consequence of that dependence." It also states: "In the general finite response construction, the composite realizing the no-signaling PR law explicitly carries the joint history in each wing."
   - So, for the general finite response construction under R-LOC, one wing's readout kernel depends on the remote setting. It is not a product kernel, and the construction lies outside the R-PROD class. It lies inside the R-FREE class.
   - For the specific SM/GR representative, Main:420 states that whether the required response dependence can be realized with no-signaling "is part of H-Bell". Its placement stays open.
   - Owner distinction preserved: falling outside the R-PROD class does not establish non-classicality under every definition. Parameter-dependent models are classical in the K-IA sense under R-FREE.
5. **The owner's objective** ("to understand whether OI reproduces classical composition and, if not, precisely where the departure occurs") [MR, within R-LOC, for the general finite response construction].
   - It does not reproduce R-PROD classical composition.
   - The departure is at the remote-setting dependence of a wing's readout kernel (Main:420, option (a)).
   - The departure is not at the product carrier: a carrier may be a product while its kernels are not product kernels.
   - The departure is not at correlated preparations, which R-PROD allows.
   - For the SM/GR representative the question stays open under H-Bell.
6. **Owner distinction (product spaces and independence).** R-PROD allows correlated joint laws, and the CHSH argument uses one. Preparation independence is tested separately (M-PI).

## 7. E3 handling [E3 open input; E3-VOL deferred]

- No reading of E3 is chosen or used [E3 open input; E3-VOL deferred].
- M-FIN and C-B carry the marker at Q4 [E3 open input; E3-VOL deferred].
- No finding is transferred to Q-E3 [E3 open input; E3-VOL deferred].

## 8. Premise ledger (I4)

| Premise | Source | Status in this report |
|---|---|---|
| Frozen plan, rule, controls, branches | PLAN `6d8c197c` | Governing; not a physical premise |
| R-PROD (primary) and R-FREE (comparison) | Owner, #1641 c.7276796655 | Comparison benchmarks, not OI premises |
| R-LOC: local operations represented by product kernels under R-PROD | Reading of PLAN:107, :111 | Stated reading; conditions C-FG's R-PROD class only |
| Node 0 member (Beltrametti–Bugajski) | Published model; Harrigan and Spekkens 2010 | Literature; member of K-IA as frozen |
| Bell/CHSH bound for local product kernels | CHSH 1969; hand derivation | Literature plus paper; C-FG under R-PROD with R-LOC |
| Spekkens 2005; Kochen–Specker 1967; Barrett et al. 2014; Pusey et al. 2012; Leggett–Garg 1985; Hardy 2004 | EVIDENCE §5 | Published theorems (comparator side) |
| Kernel results (`five_way_minimality`, `exactAll_iff_physical_general`, `general_characterization`, `permTheory_*_ceiling`, `localLuders`) | On `main` at the pin | Kernel, cited, not rebuilt |
| Leibniz's methodological principle $P$ | Spekkens 2019 | Named; **not adopted**; route (c) not met |
| Finite ontic carrier | — | **Not posited**; M-FIN limit; A1 retired |
| P-COUNT | AOP-COUNT-1 at `cf6b2a0c` | Priority only; supports no verdict |

**Premises that would be needed (recorded, not adopted).**
- For M-GNC, C-D1 or M-KS to reach COND: a published derivation of generalized noncontextuality from an independently supported principle. Per Spekkens 2019 this would be an epistemic reformulation of Leibniz's principle, and that reformulation's own support would have to be confirmed. Adopting such a principle would be a §A.29 owner question.
- For M-FIN: a finite ontic carrier. It is not posited here and does not reinstate A1. It could only be examined as a separate hypothesis in its own unit.
- For C-FG to be justified: a derivation of complex matrix kinematics and the five conditions (open, Main:364). R-LOC as well, for its R-PROD class.
- For C-A's Q4 to read HOLDS: a sourced native preparation of the stipulated inputs (Substratum:344's accessibility condition).

## 9. §A.42 item 8 trace

| Reference | Location | Use | Class |
|---|---|---|---|
| PLAN, EVIDENCE at `6d8c197c` | Branch `research/aop-qdist-1641-20261130`, not on `main` | Governing rule and evidence | Support off `main`. Lands with this REPORT in the same unit; closed at landing |
| #1641 c.7275952467, c.7276796655 | Issue comments | Authorization, OQ-1, the owner's objective | Provenance (owner records quoted with author and time) |
| PR #1665 | Draft PR | Guiding PR | Provenance |
| PR #1670, merged at `77ae508d` | On `main` after the pin | Scope of the new §A.29 bullet (owner quote in its body) | Provenance; no claim here rests on it |
| AOP-COUNT-1 `cf6b2a0c`, PR #1642 | Off `main`; PR #1642 open and unmerged at execution | P-COUNT, priority only | Provenance. No verdict uses it (I7); K1 and K2 are re-derived in §2 |
| #1245 c.7272956920 | Issue comment | E3-VOL deferral [E3 open input; E3-VOL deferred] | Provenance |
| #914 rows 5, 7, 8, 9; #1169 Gate B | Issues | Mapping | Provenance; status read from kernels and Main on `main` |
| Main:48, :62, :364, :420, :496, :574, :582; Substratum:344; Lean modules cited | `main` at the pin | Q4 readings, kernel facts, native placement | Support on `main` |
| Literature | External, records confirmed | Q1, Q2, Q3 answers | External published support |

## 10. Leads (not added to the list; no outcome effect)

- **L1** (assumption-watch marker; carries no level result).
  - Spekkens states his own view that "it is the framework of ontological models that must be abandoned" in order to keep the Leibnizian principle ("In my opinion, this is in fact the right attitude"; "I believe").
  - Leibniz's principle concerns scenarios that no experiment can tell apart. Main:62's unobservability is scoped: the cardinality of an independently prepared decoupled deep sector "is unobservable at the fixed visible/hidden interface". Whether any OI distinction is indiscernible under every experiment is not settled here.
  - The marker is for #1169 Prep-1 and Meas-1 and for any future proposal to justify contextuality-based distinctions within OI.
- **L2** [D]. AoP's classical-versus-quantum criteria (Reverse Physics v2, Theorem 6; Carcassi and Aidala 2023, §VII) compare classical ontic structures with quantum operational ones. Under classical incomplete access, operational ensemble spaces and operational counts need not have the classical properties those criteria assume.
- **L3** (rule design, not applied). The frozen Q3 values give UNDETERMINED, never NO, to a non-postulate condition with no justification route. That kept five model-level candidates OPEN and the outcome INCONCLUSIVE. A future plan might state when absence of a route counts as NO.
- **L4** (rule design, not applied). M-PI's "ψ-epistemic" clause is existential, and it fails on any classical control whose pure states are mutually distinguishable. A variant that is vacuous on such controls would be a different candidate.

## 11. Checkpoints

- **I1 and I2.** The branch diff from `D` to `6d8c197c` lists only the unit directory (compare API: ahead 4, behind 0, three files). REPORT adds one file there.
- **I3.** The plan blob `1f89ebf9` is unchanged.
- **I5.** Every E3-related term carries the marker [E3 open input; E3-VOL deferred].
- **I6.** §2 precedes §3 to §5.
- **I7.** Satisfied, including C-A's Q4.
- **I8.** Comparator uses are tagged.
- **I10.** No script or data file.
- **I12.** Candidate sets as stated in §4.
- **I13.** One extra source, for C-FG only.
- **I14.** The OQ-1 record precedes this report.
- **I15.** Tags are applied throughout; L1 is marked as carrying no level result.

**Productivity test.** Gem (NEW), on these grounds only:
- Node 0 settles every single-system operational candidate, C-B and C-C included.
- C-FG's separation depends on the composition rule and on R-LOC, through Bell's theorem. Within R-LOC, this locates the departure of OI's general finite response construction from R-PROD composition at remote-setting dependence of the readout kernels.
- M-GNC's route (c) is shown to be motivation, not derivation.
- L2 exposes a hidden assumption in AoP's criteria.
- It constrains #914 rows 5, 7, 8 and 9 and #1169 Comp-1.

M-PI's DOES-NOT-DISTINGUISH comes from its existential clause (L4). It is not evidence that preparation independence fails to separate. L1 is not counted as support.

## 12. What this report does not establish

- That OI physically explains any violation of a classical condition. Q4 FAILS for M-KS (under exact reproduction) and M-LG are [MR] reproductions by contextual or invasive classical mechanisms. They do not explain why those mechanisms produce exactly quantum statistics.
- That any listed condition is false or true in nature, except as observations are cited.
- That Leibniz's principle, a finite carrier, R-PROD, R-LOC or any route (c) principle is adopted.
- The placement of the SM/GR representative under R-PROD (H-Bell open).
- Any impossibility result beyond the closed list, K-IA and each branch. INCONCLUSIVE is not a no-go.
- That AOP-COUNT-1 is established.
- Any reading of E3 [E3 open input; E3-VOL deferred].
- Any change of correctness (§A.23).
- Any manuscript change, authorization or merge.
