# BORN-MIX: minimum readout-mixing conditions for the §18.2 mechanism, with measure and exponent kept separate (plan, draft 2)

**Standing.** Draft plan, paper only, model-written. Revision 2 applies the independent review of draft 1 (REVISE; B-1 to B-7, N-1 to N-12). It authorizes nothing (§A.45 rule 3), adopts no premise and changes no manuscript or record. No scripts or simulations. Constructions are checked by hand at $|\mathcal C_V|\le 3$, $|H|\le 4$.

**Owner direction.** `amaybaum`, 2026-12-05, #914 comment 7446188258: "Born probabilities: the minimum readout-mixing conditions needed by the existing §18.2 mechanism, distinguishing measure selection from exponent selection". The owner added that invariance of the uniform ensemble "does not explain why physical preparations select it", and that measure, mixing and exponent "must remain distinct scientific questions".

**Goal link (§A.47).** #1059 (Foundational), parts (a) and (b); #914 row 1e. The unit decides three things:
- (X) which readout-mixing condition is necessary, and which is sufficient, for §18.2's stable statistics;
- (M) what posit (iv) supplies toward measure selection, and what it leaves open;
- (B) whether any existing OI principle bears on the quadratic exponent.

(B) is authorized under #1059 (a) and O5 by the owner at #914 comment 7447093116. **Accountable Issue:** #1059.

**Inputs.**
- On `main`: Book §18.2; Main §3.1, §3.4 and §4.5 (iv), (v); GR §3.3; `BS-PLAN.md` and `BS-PAPER-RESULT.md`.
  - Main §3.4 parts used: the C2 quantitative-mixing and process-form theorems, the Remarks *(C2)'s role* and *(passive scope)*, and check 6.
- BORN-SRC-1, the reviewed audit at #914 c.6567852459.
- Off `main`, traced under §A.42 item 8 before any landing:
  - RECONCILE-18-2 at `0cb18277`, branch `research/bs-c1-1059-20261205`;
  - QR-LAW-RESULT at `64909ad0`, PR #1768;
  - the C1 RESULT, as provenance only. It bears on none of W1–W8 (RECONCILE §4).

**Fixed setting.** The unit uses the coupling-step model (M1) of Main §3.4 (W2), with:
- a finite $\mathcal C_V$, $n_V\ge2$, and the kernel $K$;
- a horizon $K_{\max}$. Every condition and target below is quantified over $k\le K_{\max}$.

Three laws are kept distinct:
- **$\pi_H$**, the hidden reference, which defines $\bar K_x=\int K(x,h;\cdot)\,\pi_H(dh)$;
- **$\mu$**, the actual joint law. It is not identified with $\pi_H$: no first-coupling condition is assumed unless stated;
- **$\nu$**, the typicality measure under which a single history is judged.

(X) is stated for arbitrary stated $\pi_H$, $\mu$ and $\nu$. Choosing counting for any of them is a question for (M).

(X) is passive: the closed law $P(X_0,\dots,X_K)$ (Main §3.4, Remark *(passive scope)*). Controlled settings enter only through (M)'s fibre $K_c$ and the classical comb result of §3.4.

For a $\mu$-positive history $x_{\le k}$ define:
- the readout residue $r_k := \|P(X_{k+1}\mid x_{\le k})-\bar K_{x_k}\|_{\mathrm{TV}}$. Under (M1) this is identically the W3 left-hand side;
- the history dependence $d_k := \|P(X_{k+1}\mid x_{\le k})-P(X_{k+1}\mid x_k)\|_{\mathrm{TV}}$.

Let $f(t)=t\log(n_V-1)+h(t)$ on $[0,1-1/n_V]$, and $g(t)=f(\min(t,1-1/n_V))$.

**Premise flags (none adopted).** P1–P5 come from RECONCILE-18-2 §3:
- P1: a non-counting law in W1/W4;
- P2: a non-counting typicality measure, or W5 read as a posit separate from (iv);
- P3: W3 asserted as derived for the native rule, or fresh external randomness at each coupling;
- P4: R8's closed relaxation law, or a value of $\lambda$;
- P5: requiring trajectory typicality (T-strong).

Added here:
- P6, H-NM: non-monomial reversible operations act on readout amplitudes;
- P7: $|U|^p$ tables normalized without renormalization;
- P8: an identification of the mod-$q$ quadratic invariants with real amplitudes (a lift of residues);
- P9: requiring prior-insensitive mixing for every invariant prior, which strengthens (v).

**Stop S2** applies when a step needs a flagged item or any other new premise. A construction that exhibits a non-implication is not a premise, and S2 does not apply to it.

***

## (X) The readout-mixing condition

**Targets, kept apart.**
- **T-X1(η)**: uniform next-step stability, $\sup d_k\le\eta$.
- **T-X2**: the R14 memory bound, $I(X_{<k};X_{k+1}\mid X_k)\le$ a stated function of the tolerance.
- **T-X3**: frequency stability of conditional transition frequencies in one history, judged under $\nu$.
- **T-X4(ε′)**: $\sup_{k,x}\|P(X_{k+1}\mid X_k=x)-\bar K_x\|\le\varepsilon'$. This is the identification with $\bar K$, and it carries $\pi_H$.

**Candidate hierarchy.** Each arrow is proved on paper or refuted, and each converse is examined separately (§A.34):
(v) full-TV conditional mixing ⇒ W3 ($\sup r_k\le\varepsilon$) ⇒ X-H ($\sup d_k\le 2\varepsilon$) ⇒ X-A ($\mathbb E_\mu d_k\le\eta$) ⇒ X-C (Cesàro-averaged signed conditionals near a fixed kernel outside a set of $\nu$-measure $\delta$).
- X-A ⇒ X-C needs a time-homogeneous $P(X_{k+1}\mid X_k)$, stated or taken from W1. It also needs a Markov-inequality step, $\delta=\eta/\eta'$.
- X-H and T-X1 are the same statement, so the weakest condition for T-X1 is trivial (a non-gem under §A.31). The substantive minimality questions are about T-X2 and T-X3.

**Sufficiency to check.**
- (v) ⇒ W3, by data processing.
- W3(ε) ⇒ T-X1(2ε) and T-X4(ε). Main's proof uses only the pushforward.
- X-H(η) ⇒ $I\le f(\eta)$, by Fannes–Audenaert against $P(\cdot\mid X_k)$. The factor is 1 and $\pi_H$ is not used. W3 gives Main's $2f(\varepsilon)$.
- X-A(η) ⇒ $I\le g(\eta)$, by Jensen, since $g$ is concave and nondecreasing.
- X-C ⇒ T-X3, by Azuma–Hoeffding.
  - Increments lie in predictable intervals of length 1, giving $2n_V^2\exp(-2Nt^2)$ for pair counts normalized by $N$.
  - Conditional frequencies $N_{xy}/N_x$ deviate by at most $\varepsilon+t/f_x$, where $f_x=N_x/N$. Otherwise a lower bound on visit frequency is stated.
  - The ε term comes from the entrywise ≤ TV step.

**Necessity to check.**
- T-X1(η) and T-X4(ε′) ⇒ W3(η+ε′). The converse is W3(ε) ⇒ T-X1(2ε), T-X4(ε). These are two implications with different constants, and each is labelled separately.
- T-X3 ⇒ X-C, through the same martingale decomposition.
- T-X2 does not imply X-H uniformly (rare histories); a construction is required.

**Strictness constructions.** Each has a stated model and horizon.
- **W3 without (v).** Finite bijective model; the cyclic-shift bijection $(x,a,b)\mapsto(a,b,x)$, $n_V=2$, $|H|=4$, counting law, $K_{\max}=1$ (records $X_0,X_1,X_2$). Read cells retain point masses, so full TV ≥ 1/2, while $r_k=0$ and $M_k=0$.
- **X-H without W3.** General (M1) kernel model, with $\pi_H$ kept distinct from $\mu$'s hidden marginal.
- **X-A without X-H.** Rare histories.
- **X-C without X-A.** Signed deviations that alternate and cancel in the Cesàro average. If no construction is found, that converse is labelled OPEN.

**Correction bounds from W3(ε).**
- Next step ≤ ε, and departure from Markov ≤ 2ε.
- $\|T^{(k)}-T^k\|\le(k-1)\varepsilon$ under Main's first-coupling condition, and ≤ kε without it.
- Memory ≤ $2f(\varepsilon)$.
- Frequencies as under X-C.
- Both W3's ε and the full-TV residue are bounded below by $\varepsilon_{\min}(M_k,n_V)$ (persistence form, and full TV ≥ $r_k$ by contraction). Only W3's ε is also bounded above by visible-law data: the full-TV residue can be ≥ 1/2 when $M_k=0$.

**Expected structure, not a result.** T-X1 and T-X2 are reference-free. T-X3 needs a stated $\nu$. W3 adds T-X4, which carries the measure through $\pi_H$.

**Success.** Each arrow, converse and strictness claim is labelled Pp (proved on paper), REFUTED (by an explicit construction) or OPEN, over green controls. **Failure.** An arrow stays OPEN after one recovery attempt. That is recorded with the precise gap, and the claim is not presented as proved.

## (M) Measure selection

**Routes from existing items only.**
- **M-a, posit (iv).**
  - It supplies $\mu=\pi_H=$ counting (W1) and counting on the preparation fibre $K_c$ (W4). Label: ITEM-NAMED.
  - It supplies $\nu=$ counting for W5 only on Main §4.5 (v)'s reading of (iv), which K1 contests. Label: ITEM-NAMED on that reading, or FLAGGED (P2) if W5 is read as a separate posit.
  - It does not supply why physical preparations follow the counting law.
- **M-b, invariance** (Lemma 3; `BS-PAPER-RESULT` Q1 NO-FOR-CLASS). Necessary for stationarity; it does not select.
- **M-c, symmetric selection.** The recorded QR-LAW J3/N3 result is cited, not extended: transitive classes reduce to counting on an item-generated $K'$. This relocates the selection to the group and the fibre; it does not source it physically.
- **M-d, prior insensitivity.** The question is whether X, relative to the counting reference, can hold for preparations from a non-counting invariant prior.
  - Requiring it for every prior is P9, and that requirement is not entered.
  - Single-cycle priors are an obstruction (QR-LAW J4, X1).
  - Which priors qualify is J4, and it is deferred.

**Separation lemma.** It is stated in the finite bijective model with horizon $K_{\max}$, and it is the formal basis for K1.
- **Witness 1.** The canonical dilation with $\tau_B=\infty$, the counting prior and $M_k\ge m_0>0$. It satisfies (iv). Its sup full TV ≥ sup $r_k$ ≥ $\varepsilon_{\min}(m_0,n_V)>\varepsilon$, so it fails (v).
- **Witness 2.** $K(x,h;\cdot)=\delta_{\sigma(x)}$ with $\sigma$ a permutation of $\mathcal C_V$, so nothing hidden is read; $\mu=u_{\mathcal C_V}\otimes w$, with $w$ a non-uniform law on a conserved, unread hidden label. $\mu$ is $\varphi$-invariant, the hidden conditional equals $\pi_H=w$ for every history at every $k$, so (v) holds with ε = 0 at every horizon, and (iv) fails because its maximum-entropy law compatible with the records is uniform on the label.
- **Scope.** The lemma separates (iv) and (v) as propositions. It does not by itself address Main's "same open dynamical question".

**Labels.** First match, in this order:
- FLAGGED: P1, P2 or P9 is needed;
- GAP: an unsourced parameter is needed;
- ITEM-NAMED: the selection rests on (iv) alone, with its open physical selection stated;
- SOURCED: an existing result fixes preparation laws on $K_c$ to counting, or to within ε in the readout.

**Success.** A label per route over green controls; GAP or FLAGGED is a finding. **Failure.** A route that labels SOURCED the static-bath counting preparation law or the CC-classical fresh-randomness law is void.

## (B) Exponent selection

**Readiness.** Authorized (#914 comment 7447093116); B1 runs in parallel with X1–M1. Stage R follows all stages.
- BORN-SRC-1 (#914 c.6567852459) found the relevant lemma already known: Logiurato–Smerzi, arXiv:1202.2728; Aaronson, quant-ph/0401062; Masanes–Galley–Müller, arXiv:1811.11060.
- O5, BORN-1 to a cited scope remark, is open.
- B does not touch O1 (Gleason-type context independence, (d)).

**Routes.**
- **B-a, exponent-blindness.** Main §3.4 check 6: permutation unitaries give the same table under $|U|^p$ for every $p>0$.
  - To state on paper: every object of (X) and (M) is invariant under $p\mapsto p'$. These objects are counting pushforwards and monomial coherent lifts (GR §3.3, `reversibleExtension_conj_monomial`).
  - Expected label: NOT-BEARING.
  - W6 is the identification of counting pushforwards with $|\langle x|\psi\rangle|^p$ for a non-basis $\psi$. It is where measure and exponent meet, it lies outside (X) and (M), and it stays open. NOT-BEARING is therefore not read as independence of the two questions.
- **B-b1, row-sum lemma (proved in this plan).** Let a unitary $U$ have a row with at least two nonzero entries. Then $\sum_j|U_{ij}|^p=1$ for that row forces $p=2$.
  - The row is a unit vector in the 2-norm, and for $p\ne2$ its $p$-th power sum differs from 1 unless it has one nonzero entry.
  - Example: a Hadamard row sum is $2^{1-p/2}$.
- **B-b2, isometry theorem (cited).** For $p\ne2$, linear isometries of $\ell_p^n$ are monomial.
  - Aaronson §2 proves the real case; the complex case is only sketched there.
  - Lamperti (1958, *Pacific J. Math.* 8) is the rigorous source for the complex case.
- **B-b, label.** CONDITIONAL on P6 (H-NM) and P7 (normalization without renormalization).
  - OI's candidate sources of non-monomial operations are GR §3.3 condition (iv), full reversible control (within complex matrix kinematics taken as given, open), or layer-flow executability (GR §3.3, `exists_nonMonomial_of_layerFlowExecutable`).
  - The SM §4.1 observer-level lift is not proved.
  - Representation within that kinematics is not derivation (§A.29).
- **B-c, quadratic invariants.** The conserved quadratic invariants of the linear rule (`papers/SM.md` §4.2) are mod-$q$ forms, and any link to real amplitudes needs P8. Label: NOT-BEARING without P8.

**Labels.**
- SELECTS: an existing principle excludes $p\ne2$ on the substratum's own operations. This would move row 1e.
- CONDITIONAL: on named flags with their status.
- NOT-BEARING.
- OPEN.

**Success.** A label per route over green controls. **Failure.** Any route labelled SELECTS that passes CC-p's monomial arm.

***

## Countercontrols (a verdict prints only over green controls)

| Control | Construction | Required outcome |
|-|-|-|
| CC-static | finite bijective model; the swap bijection $\varphi(x,h)=(h,x)$ ($n_V=2$, $|H|=2$, $\tau_B=\infty$, counting law; $X_{k+2}=X_k$, $M_1=M_2=1$ bit; $\sup r=\sup d=1/2$) | satisfies (iv); $\sup r\ge\varepsilon_{\min}(M_k,n_V)$, so W3 fails below that ε; $\sup d\ge f^{-1}(M_k)$, so X-H fails below that η; a candidate X condition that passes it is void |
| CC-static-blind | the cyclic-shift bijection $(x,a,b)\mapsto(a,b,x)$, $n_V=2$, $|H|=4$, counting law, $K_{\max}=1$ (records $X_0,X_1,X_2$) | passes W3 ($r_k=0$, $M_k=0$) and fails (v) (full TV ≥ 1/2): separates X from Main's hypothesis |
| CC-classical | classical i.i.d. or Markov law with fresh randomness (X5), general (M1) model | passes X-H and lies in $Q_{\mathrm{fb}}$; must not yield SOURCED in (M) or SELECTS in (B) |
| CC-p | monomial arm: the same records under $|U|^p$, $p\ne2$, on monomial dilations, used only as a filter on SELECTS. Live arm: a non-monomial unitary (Hadamard), row sum $2^{1-p/2}\ne1$ for $p\ne2$ | a (B) route that does not flag the live arm is void; no route that passes the monomial arm may label SELECTS |
| CC-repro | reproduction of QR-LAW's disclosed backward-solved parameter (`cos^2(pi/8)`, θ = 4.482173; not blind) | a parameter solved to fit a weight is GAP, never SOURCED |

## Stages

The writer is the designated writer named in the owner's authorization. The reviewer is an independent non-author reviewer.

| Stage | Content | Decision rule | Bound |
|-|-|-|-|
| 0 | Fix definitions, targets, labels and controls (this plan) | independent review, then owner authorization to freeze (§A.50 item 5) | at most one cycle |
| X1 | (v)⇒W3⇒X-H; the two W3/T-X1/T-X4 implications; T-X2 bounds; strictness constructions | label each arrow and converse Pp, REFUTED or OPEN | about 4 pages; at most two cycles |
| X2 | X-A, X-C; T-X3 sufficiency and necessity; Azuma constant; correction bounds | as X1 | about 4 pages; at most two cycles |
| M1 | supply map of (iv); routes M-b to M-d from recorded results; separation lemma | first match as listed under (M) | about 3 pages; at most one cycle |
| B1 | B-a lemma; B-b1 proof; B-b2 citation check; B-c | label per route | about 2 pages; at most one cycle; runs in parallel with X1–M1 |
| R | after all stages: generated verdict text per question; §A.42 item 8 trace | text generated from the labels; no valence beyond them (§A.22) | at most one cycle |

**Stops.**
- **S1.** A control fails: the stage is void, nothing is labelled, and the owner is told.
- **S2.** As stated under the premise flags.
- **S3.** New work on C2, R-SEL D2, J4 classes or the cone fibre $K'$ stops at that boundary. Citing recorded J3 is allowed.
- **S4.** The bound is exceeded: the partial state is published and the owner is told.
- **S5.** Every target, route and control is labelled, and the unit ends.
- **S6.** A finding that contradicts a statement of Main goes to the owner at once (§A.47 item 2), without waiting for stage R.

A refuted arrow is recorded and does not stop the unit.

## Invariant → checkpoint (§A.41)

| Invariant | Checkpoint |
|-|-|
| X, M and B are decided separately | stage R dependency trace: each label cites only its own question's arrows and routes, plus the listed inputs |
| Criteria and labels fixed at stage 0 | each stage's review compares its labels and decision rules with the frozen plan |
| No new premise | every stage: P1–P9 scan of the stage text; S2 |
| Necessary and sufficient directions are separate | X1, X2: one label per direction |
| Verdicts only over green controls | controls table filled before each stage's labels |
| Off-`main` support traced | stage R: §A.42 item 8 classification |
| No computation | stage review confirms the hand checks at the stated sizes |

## Deferred (not decided here; nothing here depends on them)

- BS-NL C2.
- R-SEL D2.
- QR-LAW's further stages: J4 classes on $K'$.
- The four consistency findings identified for the owner: K1, K3, K5 and K6 (owner item 7, separate).
- O1, the owner's decision on O5, and #1059 (c), (d).
