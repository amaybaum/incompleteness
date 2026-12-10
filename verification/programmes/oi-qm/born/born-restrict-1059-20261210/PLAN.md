# BORN-RESTRICT — Does the BORN-GEOM quadratic exclusion survive non-uniform realization priors on the record sets?

Planning record only. Read-only drafting against `origin/main` at `38e8460358ac91c4408cd7b5dde82321aad001bb`. No execution, Lean run, computation or GitHub write is authorized by this file. All paths are at that commit. Previous version: `born-selection.v0.md`.

## Revision 1 (response to the independent plan review, ACCEPT WITH REQUIRED CHANGES)

- **B1.** The main question is now the former Stage 3: survival of the exclusion over **all** full-support completions, treated parametrically, over the real and complex fields, at every amplitude dimension (§2, §5 Stage B). (I1), (I2) and (I6) are recorded as a priori consequences of the archived law's full support, not as findings (§5 Stage A). The pointwise (I4) check is kept, and the annulling set and its dimension are reported per key. Labels and certificates are preregistered (§6) and the budget is matched (§9).
- **B2.** POSIT-CARRIED is replaced by ROUTE-CONDITIONAL (Stage A) and EXCLUSION-SURVIVES / EXCLUSION-COMPLETION-DEPENDENT / UNDECIDED (Stage B). COMPLETION-DEPENDENT requires an exact admitting witness. §8 is corrected to match.
- **B3.** Definitions are fixed in §2:
  - the parameter space with $\mu_0,\mu_1$ varying independently;
  - equality versus strict ingredients;
  - "generic" defined as off a stated proper algebraic subset;
  - (I3) and (I5) classified only on the annulling set;
  - (I2) defined as the sign of effect 6.
  The general calibration family $\mathcal F$ and its boundary clause are dropped; only the pure-support case is used.
- **B4.** The detector controls are replaced by two controls on the archived update of each key: a support $\{x,Fx\}$ with $g(x)\ne0$, and a support with $g=0$ (§7). C-shift is relabelled as an implementation check.
- **B5.** The NONCLASS-ORIGIN overlap and the #1059 part (b) pause and designated writer are put to the owner as OQ-1 and OQ-2 (§1). A generated-text guard is added (§8).
- **Non-blocking.**
  - C-ring and C-LP are dropped (N1).
  - Stage B checkpoints are added to the §A.41 table (N2).
  - Reporting is per key (N4).
  - All outcomes are framed against `papers/Main.md` line 60, as dependence on the realization prior $\mu_H$, never as evidence for or against posit (iv) (N5).

## 1. Goal link, Issues, owner questions

- **Goal link (§A.47).** #1059 (Foundational) with #914 row 1e. For the six preserved BORN-GEOM inputs (14 keys), the work would decide whether the exclusion of a simultaneous quadratic representation holds for every realization prior of full support on the record-defined preparation sets, or depends on the uniform prior. It decides nothing about the Born exponent, a physical measure or physical measurement sourcing.
- **Framing.** `papers/Main.md` line 60 states that a realization carries its own hidden prior $\mu_H$, that the emergent law is a function of $(\varphi,\text{partition},\mu_H)$, and that "the counting measure is the default, not a constraint on representations". Every BORN-NAT, BORN-GEOM and prep-extension computation used that default on the sets $S_c$. This unit asks whether the BORN-GEOM conclusion is a property of the default or of every prior with the same support. No outcome is evidence for or against posit (iv), which stays unchanged.
- **Accountable Issue:** #1059. Related: #914.
- **Owner questions, to be decided before execution. They are not cleared by this plan.**
  - **OQ-1 (NONCLASS-ORIGIN adjacency).** NONCLASS-ORIGIN (#1059 c.7509965783; not authorized) asks how native dynamics, records, preparation geometry and effect geometry relate to nonclassicality. This unit studies how the preparation completion, the update and the effect geometry fix the rank-four relation (I4) and the quadratic exclusion. Those 14 fragments are also the LP-nonclassical cohort. Does this unit fall inside NONCLASS-ORIGIN, and may it run separately?
  - **OQ-2 (part (b) and writer).** The unit is adjacent to #1059 part (b), the hidden-sector measure. Part (b)'s measure analysis is recorded as paused (#1059 c.6651648653), and its designated writer is `writer-born`. Does this unit fall under that pause? If it may run, who is the writer?

## 2. Question and definitions

**Setting (per key).**
- $E$ is the eventual-image carrier and $F$ the archived update, with $F^4=\mathrm{id}$ on $E$.
- $S_0,S_1\subset E$ are the record-defined preparation sets: $x_3+x_0=c$ at preparation index 3, and $x_0+x_1=c$ at index 5 (prep-extension `RESULT.md` §2).
- **Parameter space.** $\Pi=\Delta^\circ(S_0)\times\Delta^\circ(S_1)$, the product of the open simplices, so that $\mu_0$ and $\mu_1$ vary **independently**. Its closure $\bar\Pi$ is the space of all laws supported in $S_0$ and $S_1$. $\dim\Pi=|S_0|+|S_1|-2$.
- **Rays and effects.** For $\mu=(\mu_0,\mu_1)$, the rays are the delayed laws $F^t_\#\mu_c$ ($c=0,1$, $t\in\mathbb Z/4$). The effects are the stored unit and the eight single-site delay outcomes. Write $a_c(\tau)=\mu_c\{x_0(F^\tau x)=0\}$. Ray $(c,t)$ has signature $(1,a_c(t),\dots,a_c(t+3))$.
- **Archived fragment.** It is the point $\mu^{\mathrm u}$ of uniform laws.

**Q.** For each key, does every $\mu\in\Pi$ exclude a simultaneous quadratic representation of its rays, its native action and all nine effects, in the class BORN-GEOM tests? That class is: a real-linear injection onto the span of rank-one PSD images; a field-linear amplitude lift; PSD effect representatives. Q is asked over $\mathbb R$ and over $\mathbb C$, at every amplitude dimension. If some $\mu\in\Pi$ admits such a representation, Q asks for an exact witness.

**Ingredients of the BORN-GEOM route** (`born/born-geom-1059-20261208/RESULT.md` §§1–3), in logical order.
- **Equality ingredients** (linear in $\mu$). For these, invariance on $\Pi$, on $\bar\Pi$ and pointwise on $S_c$ coincide.
  - (I1) The zero incidences of effect 6.
  - (I4) The relation $p_0=p_1-p_2+p_3$ on all eight rays. It is equivalent to $N_c(\mu_c):=\sum_\tau(-1)^\tau a_c(\tau)=\mathbb E_{\mu_c}g=0$ for $c=0,1$, where $g(x)=\sum_\tau(-1)^\tau 1[x_0(F^\tau x)=0]$.
  - The **annulling set** is $A=\{\mu\in\Pi:N_0=N_1=0\}$.
- **Identity ingredient.**
  - (I6) The ray permutation by the native action, which holds on $\bar\Pi$.
- **Strict ingredients** (open conditions, classified on $\Pi$).
  - (I2) The **sign** of effect 6 on the third ray: strictly positive. Its value is not an ingredient.
  - (I3) Eight distinct rays.
  - (I5) Linear rank exactly four, no ray deletion lowering rank, and no isolated-ray split.
  - (I3) and (I5) are BORN-GEOM hypotheses that presuppose (I4), so they are classified **on $A$ only**.
- **Generic on a set $X$** means: the ingredient holds on $X$ except on $X\cap Z(P)$, for an explicitly stated polynomial $P$ in the weights that does not vanish identically on $X$.

**Why this is the highest-yield non-gated question.**
- BORN-SELECTION-NEXT's $27/64$ line is gated by construction on a common eight-donor joint loading (`reconstruction/observer-sourcing-results-914-20261209/BORN-SELECTION-NEXT-RESULT.md`, "Physical scope and stop").
- BORN-GEOM's exclusion has never been tested against its own preparation law: prep-extension records "H-prep remains an inherited conditional input" (§5).
- Q quantifies over all priors, so no loading source is needed to decide it.
- EXCLUSION-SURVIVES would make the exclusion independent of whatever full-support law a future source supplies.
- EXCLUSION-COMPLETION-DEPENDENT would identify the realization-prior condition the exclusion needs, which states the loading-source gate precisely.

## 3. Prior results and what is ruled out

- **BORN-NAT** (`born/born-nat-1059-20261207/`): 14 LP-nonclassical keys, concluded inconclusive with no AMEND-5 (#1059 c.7510004136). Not reopened. LP labels are not recomputed.
- **BORN-GEOM** (`born/born-geom-1059-20261208/`): exclusion over both fields at the archived point. It is a preserved, reviewed record and is not established (§A.46). Here it is the theorem whose domain is extended. Its §1 dimension method and the kernel lemma `psd_eq_zero_of_span` (`born-nat-1059-20261207/lean/BornNat.lean`) are reused.
- **prep-extension** (`reconstruction/prep-extension-914-20261208/`): the (I4) identity on the archived span; H-prep is a conditional input; `check_allocations.py` is the replay reference.
- **load-contraction, BORN-SELECTION-NEXT, physical-law-selection** (`born/…`, `reconstruction/observer-sourcing-results-914-20261209/`): source-gated stops. Not reopened.
- **BORN-W6-SYMP through BORN-PHYS** (`born/…`): not reopened. W6-SYMP §7's marker is respected, since $F$ is fixed by the archived rule.
- **Ruled out:**
  - collision-routing and scale-dependent studies;
  - NONCLASS-ORIGIN material (OQ-1);
  - loading-source or preload assessment;
  - exponent searches;
  - new rules or preparation families.

## 4. Inputs and premises

No new premise is adopted.

| Input | Status | Use |
|-|-|-|
| A1; bijective finite representative (Main §1.2 Remark, Lemma 3) | posited / representation choice | finite $E$, bijective $F$ |
| Realization prior as datum (Main line 60) | Main remark | defines $\Pi$ as the realization priors on the record sets |
| Posit (iv) (Main ledger, line 750) | posited | identifies the default point $\mu^{\mathrm u}$; never a premise of a label |
| R4 class with its departures from (xi), (xiii) | inherited scope | defines $F$ |
| Record sets $S_c$ (H-prep supports) | inherited conditional input | the support restriction |
| BORN-GEOM theorem, certificates, §1 method | preserved record, reviewed, not established | applied on $A$; method reused off $A$ |
| `psd_eq_zero_of_span` | kernel-checked | PSD incidence step |
| Wolpert (Main ref. [50]) | cited theorem | motivation only; no verdict depends on it |

## 5. Method

**Stage A — preamble, largely settled a priori (≤ 30 min).**
1. **C-replay.** Recompute the uniform completions from `born-nat-1059-20261207/comp/rules.py` and `frag.py`, as `check_allocations.py` does. Confirm the stored rays, unit, nine effects and action at all 14 keys.
2. **A priori.** The archived law has full support on $S_c$, so the stored zero incidences mean the event contains or misses $S_c$ pointwise. Therefore:
   - (I1) holds on $\bar\Pi$;
   - (I2) holds on $\Pi$;
   - (I6) holds on $\bar\Pi$.
   This is recorded as consequences of the archived data, not as measurements. The one-line pure-support lemma is: $\mathbb E_\mu h$ is constant on $\Delta(S)$ iff $h$ is constant on $S$, and an event has positive probability under every full-support law iff it meets $S$.
3. **(I4).** Evaluate $g$ pointwise on $S_0$ and $S_1$, after the B4 controls pass. Report per key and per $c$:
   - the values of $g$;
   - $A$, an affine slice of $\Pi$, and $\dim A$, or $A=\emptyset$ when $g$ has one strict sign;
   - whether $A$ is a single point, and if so whether it is $\mu^{\mathrm u}$.
4. **(I3), (I5) on $A$.** Using the circulant structure (the $\mathbb Z/4$ Fourier modes of $a_c$), state the exceptional polynomial conditions on $A$ (ray coincidence, rank $<4$, rank-lowering deletion, isolated ray). On $A$ minus that set, BORN-GEOM's theorem applies verbatim, and the exclusion holds there at BORN-GEOM's evidence level.

**Stage B — main question, off the annulling set (≤ 150 min).** The region is $R=\Pi\setminus A$, where some $N_c\neq0$, together with any exceptional subset of $A$.
1. **Rank.** Give the rank of the eight signatures as a function on $R$ by the Fourier decomposition: unit and mode 0, mode $\pm1$, Nyquist mode. State where the rank is 5 and where it is lower.
2. **Amplitude dimension.** Bound $m$ following BORN-GEOM §1, in the rank-5 case. Independent amplitudes give real-independent projectors, so $m\le5$. Then:
   - Exclude $m=5$, since axis projectors leave only five rays.
   - Exclude $m=2$ over $\mathbb C$ and $m\le2$ over $\mathbb R$ by dimension ($\dim\mathrm{Herm}_2=4$, $\dim\mathrm{Sym}_2=3$).
   - Analyse $m=3$ and $m=4$ over both fields, by placing independent amplitudes on axes and examining the off-diagonal projection of the image.
   Carry the analysis parametrically in $\mu$. Use the native action (eigenvalues $1,1,\pm i,-1$ on the rank-5 span) to restrict the amplitude lift.
3. **Effect incidences.** Use the a priori zero sets of all eight outcome effects. Effect $e$ is zero on rays $Z_e$, and $u-e$ is zero on $Z_{u-e}$. A PSD $e$ kills the amplitude span of $Z_e$. If that span meets the span of $Z_{u-e}$ in a vector on which $u$ is positive, there is a contradiction. These incidences are $\mu$-independent, so a contradiction derived from them alone covers all of $R$ at once.
4. **Per key and field, either:**
   - a proof covering all of $R$ (possibly by a finite exact decomposition of $R$); or
   - an exact admitting witness at one point of $R$:
     - rational weights strictly positive on $S_c$;
     - exact amplitudes in $\mathbb Q$ or a stated number field;
     - an exact $B$;
     - PSD representatives for all nine effects, certified by exact principal minors or an exact $LDL^\top$;
     - every BORN-GEOM relation checked exactly; or
   - the residual exact constraint system, with the covered sub-cases stated.
5. **Exceptional subset of $A$.** Treat it with the same three options. If time does not allow, leave it UNDECIDED and state it separately.

## 6. Preregistered decision rule

Labels are generated by code or by the result's stated proof, per key and per stored-input group. They are produced only over green controls.

- **Stage A, per key.**
  - **ROUTE-CONDITIONAL** if $A\neq\Pi$. Generated text: "BORN-GEOM's four-dimensional theorem applies on $A$ (dimension $d$) off the stated exceptional set; it does not apply on $\Pi\setminus A$, where $N_c\neq0$." Nothing is said about the exclusion.
  - **ROUTE-INVARIANT** if $A=\Pi$, i.e. $g\equiv0$ on both sets.
- **Stage B, per key and per field.**
  - **EXCLUSION-SURVIVES**: a proof for all of $R$, all $m$, in that field, plus the exclusion on $A$ off its exceptional set, with the exceptional set either covered or stated.
  - **EXCLUSION-COMPLETION-DEPENDENT**: an exact admitting witness as in Stage B step 4, checked by the script. Generated text names the witness prior and states that the exclusion at that key holds for the uniform prior but not for every full-support prior.
  - **UNDECIDED**: otherwise. Partial coverage is stated, e.g. "survives over $\mathbb R$; $\mathbb C$, $m=3$, residual system attached".
- **Cohort.**
  - A key-by-key table is required.
  - No extrapolation is made between keys, including within a stored-input group, because the $S_c$ and $F$ differ.
- **Void conditions.** A failed C-replay voids everything. A failed detector control voids the (I4) labels. A failed Stage B control voids the Stage B labels.

## 7. Controls

| Control | Type | Pass criterion (fixed in advance) | Guards |
|-|-|-|-|
| C-replay | exactness / faithfulness | uniform completions from archived code reproduce stored rays, unit, effects and action entrywise at all 14 keys | the tested objects come from the actual construction |
| C-pair+ | detector, archived $F$ | per key, pick $x\in E$ with $g(x)\neq0$; on support $\{x,Fx\}$ the uniform average of $g$ is 0, since $g\circ F=-g$; the pointwise test must report "identity fails" | the test separates "average zero, pointwise nonzero" |
| C-zero− | detector, archived $F$ | per key with a point where $g=0$ (pattern $a_0+a_2=a_1+a_3$), on the support of such points the test must report "identity holds"; it must pass at every key where constructible and at at least one key, and keys without such a point are listed | the test can return "holds" under a nontrivial $F$ |
| C-shift | implementation check (not a guard) | $g\circ F=-g$ on $E$ | delay indexing |
| C-qubit | Stage B machinery, $\mathbb C$ | BORN-GEOM §4 cube/Pauli control passes the complex-linear lift test; its one-coordinate reflection fails | the lift test is not vacuous |
| C-rebit | Stage B machinery, $\mathbb R$ | the amended rebit control (BORN-NAT AMEND-1, as reused in BORN-GEOM §4) passes; the archived square fails | real-field branch not vacuous |
| C-rank5 | Stage B machinery, $m=3$ | supplied benchmark: two orbits of four real unit vectors in $\mathbb R^3$ under a quarter-turn, with exact rank-5 span (rank checked, not assumed). (+) every ambient PSD effect admitted. (−) an effect vanishing on three rays whose amplitudes span $\mathbb R^3$ and positive on a fourth is reported excluded by the incidence step | the rank-5, $m=3$ analysis and the incidence certificate can return both answers |

**Invariant → checkpoint (§A.41).**

| Invariant | Checkpoint |
|-|-|
| Exact arithmetic everywhere, Stage B code included | script asserts no float in any computed quantity; witnesses are verified by exact substitution |
| Objects derived from the archived construction | C-replay before anything else; abort otherwise |
| Labels follow the preregistered rule | labels generated from recorded booleans and certificates; rule text frozen at the plan SHA |
| (I4) detector discriminates | C-pair+ and C-zero− pass before any (I4) label |
| Stage B witness valid | weights rational and strictly positive on $S_c$; exact rank computed; every PSD certificate exact; every BORN-GEOM relation substituted exactly |
| Stage B parametric proof valid | independent result review checks each case of the $m$-analysis and each region of any decomposition (no computational control substitutes) |
| Stage A lemma and the (I3)/(I5) exceptional set correct | reviewed in the result review |
| No nonclassicality material | no LP is run; the generated-text guard (§8) is checked by the reviewer |
| No premise adopted; no file outside the result directory changed | reviewer checks the file list |

## 8. Scope and stops

- **EXCLUSION-SURVIVES at a key** would establish, at BORN-GEOM's evidence level, that the exclusion holds for every full-support realization prior on the record sets (exceptional set as stated). It would therefore not depend on the default counting prior. It would **not** establish a physical source for $S_c$, a physical measure, Born-law selection, the exponent, or anything beyond that key.
- **EXCLUSION-COMPLETION-DEPENDENT at a key** would establish that the exclusion at that key needs a prior condition the default satisfies and the witness violates. It would **not** establish that the quadratic law is physically realized, nor say anything about the support-level structure of other keys.
- **ROUTE-CONDITIONAL** states only the domain of BORN-GEOM's theorem. It says nothing about whether the exclusion holds off $A$.
- **Generated-text guard.** The result contains no sentence about nonclassicality, its origin or the LP labels. (I4) is described only as a BORN-GEOM hypothesis.
- **Stops.**
  - C-replay failure.
  - Any control failure, which voids the labels it guards.
  - A missing or unparsable archived file.
  - The cap reached: report coverage and the residual system.
  - Conflict with a preserved record: report it, do not repair it.
  - Any step that would need an LP nonclassicality computation, a new premise, a physical source claim or a GitHub write.
  - No execution before OQ-1 and OQ-2 are decided.
- Physical measurement sourcing remains **NOT PASSED**. R-SEL remains conditional on D1. NONCLASS-ORIGIN remains unauthorized. Posit (iv) is unchanged.

## 9. Budget

- **Executor.** Stage A ≤ 30 min. Stage B ≤ 150 min, comparable to BORN-GEOM's accepted 120 min for the narrower archived-point question. The total cap is 3 h. A high chance of partial UNDECIDED in Stage B (especially complex $m=3,4$) is accepted in advance; no extension without an owner decision.
- **Compute.** One standard-library exact Python script, ≤ 20 CPU minutes in total. It covers replay, pointwise $g$, rank polynomials, witness and PSD checks, and the controls. Archived code is imported from the pinned BORN-NAT directory. There is no search or grid; any numerical search for witness candidates is excluded, and witnesses must be exact. Lean is optional (≤ 20 min) for a decisive dimension lemma.
- **Review.** One independent non-author result review covering Stage A, the Stage B case analysis or witness, and the guard.

## 10. Deliverables

Under `verification/programmes/oi-qm/born/born-restrict-1059-<date>/` (§A.36):
- `PLAN.md` (as accepted);
- `RESULT.md`, containing the per-key tables of $g$, $A$ and $\dim A$, the exceptional sets, the Stage A and Stage B labels, the certificates or residual systems, the controls and the recipe;
- `comp/restrict.py` and `comp/restrict.out` (deterministic; pinned input commit stated);
- `RESULT-REVIEW.md`.

Landing, preservation or merge each need a separate owner decision.
