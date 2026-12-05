# BORN-MIX: minimum readout-mixing conditions for the §18.2 mechanism, with measure and exponent kept separate (plan, draft 1)

**Standing.** Draft plan, paper only, model-written, unreviewed. It authorizes nothing (§A.45 rule 3), adopts no premise and changes no manuscript or record. No scripts or simulations; constructions are checked by hand at $|\mathcal C_V|\le 3$, $|H|\le 4$.

**Owner direction.** `amaybaum`, 2026-12-05, #914 comment 7446188258: "Born probabilities: the minimum readout-mixing conditions needed by the existing §18.2 mechanism, distinguishing measure selection from exponent selection". The owner added that invariance of the uniform ensemble "does not explain why physical preparations select it", and that measure, mixing and exponent "must remain distinct scientific questions".

**Goal link (§A.47).** #1059 (Foundational), parts (a) and (b); #914 row 1e. The unit decides three things: which readout-mixing condition is necessary, and which is sufficient, for §18.2's stable statistics (X); what posit (iv) supplies toward measure selection and what it leaves open (M); and whether any existing OI principle bears on the quadratic exponent (B). **Accountable Issue:** #1059.

**Inputs.** Book §18.2; Main §3.1, §3.4 (C2 quantitative-mixing and process-form theorems, Remark *(C2)'s role*, check 6) and §4.5 (iv), (v); GR §3.3; `BS-PLAN.md`, `BS-PAPER-RESULT.md`. Off `main` (traced under §A.42 item 8 before any landing): RECONCILE-18-2 and C1 RESULT at `0cb18277`, branch `research/bs-c1-1059-20261205`; QR-LAW-RESULT, PR #1768.

**Fixed setting.** The coupling-step model (M1) of Main §3.4 (W2), finite $\mathcal C_V$, $n_V\ge2$, kernel $K$, hidden reference $\pi_H$, $\bar K_x=\int K(x,h;\cdot)\,\pi_H(dh)$. For a positive-probability history $x_{\le k}$:
- readout residue $r_k(x_{\le k}) := \|P(X_{k+1}\mid x_{\le k})-\bar K_{x_k}\|_{\mathrm{TV}}$, which under (M1) equals the W3 left-hand side;
- history dependence $d_k(x_{\le k}) := \|P(X_{k+1}\mid x_{\le k})-P(X_{k+1}\mid x_k)\|_{\mathrm{TV}}$.

**Premise flags (from RECONCILE-18-2 §3; none adopted).** P1 a non-counting law in W1/W4; P2 a non-counting typicality measure, or W5 read as a separate posit; P3 W3 asserted as derived for the native rule, or fresh external randomness at each coupling; P4 R8's closed relaxation law or a value of $\lambda$; P5 requiring trajectory typicality (T-strong). A route that needs a flagged item stops at that item and records it (stop S2).

***

## (X) The readout-mixing condition

**Targets, kept apart.** T-X1 uniform next-step stability ($\sup d_k\le\eta$). T-X2 the memory bound of R14, $I(X_{<k};X_{k+1}\mid X_k)\le 2[\eta\log(n_V-1)+h(\eta)]$. T-X3 frequency stability in one history (W5), relative to the counting law. T-X4 identification of the stable law with $\bar K$; this uses $\pi_H$ and is where the measure enters.

**Candidate hierarchy** (each arrow to be proved on paper or refuted, and each converse examined separately, §A.34):
(v) full-TV conditional mixing ⇒ W3 uniform ($\sup r_k\le\varepsilon$) ⇒ X-H uniform ($\sup d_k\le 2\varepsilon$) ⇒ X-A average ($\mathbb E\,d_k\le\eta$) ⇒ X-C (Cesàro-averaged signed conditionals near a fixed kernel outside a set of measure $\delta$).

- **Sufficiency to check.** (v) ⇒ W3 by contraction of total variation under $K$. W3 ⇒ T-X1, T-X2 (Main's proof uses only the pushforward). X-H alone ⇒ T-X2, with Fannes–Audenaert applied against $P(\cdot\mid X_k)$ and no reference to $\pi_H$. X-A ⇒ T-X2 by concavity of the bound, which needs a monotone extension beyond $1-1/n_V$. X-C with bounded increments ⇒ T-X3 by Azuma–Hoeffding; the constant in RECONCILE W5 is to be re-derived.
- **Necessity to check.** Under (M1), W3 ⇔ T-X1 together with T-X4: this is an identity, recorded as a restatement (a non-gem under §A.31). T-X3 ⇒ X-C through the same martingale decomposition (the martingale part is controlled without any hypothesis). T-X2 does not imply X-H uniformly, because small mutual information allows rare histories with large $d_k$; a construction is required.
- **Strictness to exhibit.** Retained readout-blind bit: full TV at least $1/2$ and $r_k=0$, so W3 does not imply (v). Hidden prior that is non-counting but history-independent: X-H with $\eta=0$ and W3 failing, so X-H does not imply W3. Rare-history example: X-A without X-H.
- **Correction bound from $\varepsilon$ (W3).** Next step $\le\varepsilon$; departure from Markov $\le 2\varepsilon$; $\|T^{(k)}-T^k\|\le (k-1)\varepsilon$; memory as T-X2 with $\eta=\varepsilon$; frequencies within $\varepsilon+t$ outside a set of measure exponentially small in $Nt^2$. Observed memory forces $\varepsilon\ge\varepsilon_{\min}(M_k,n_V)$ (persistence form), so W3's $\varepsilon$ is bounded below by measurable data; the full-TV residue of (v) is not.

**Expected structure, not a result.** The weakest condition for stable statistics is reference-free (X-H, or X-C for frequencies). W3 adds T-X4, which carries the measure through $\pi_H$.

**Success.** Each arrow, each converse and each strictness claim is labelled Pp (proved on paper), REFUTED (by an explicit construction) or OPEN, over green controls. **Failure.** An arrow stays OPEN after one recovery attempt; that is recorded with the precise gap, and the claim is not presented as proved.

## (M) Measure selection

**Routes from existing items only.**
- M-a, posit (iv): supplies the counting reference $\pi_H$ (W1), counting on the preparation fibre $K_c$ (W4) and, on Main §4.5 (v)'s reading, the typicality measure for W5. It does not supply why physical preparations follow it.
- M-b, invariance (Lemma 3; `BS-PAPER-RESULT` Q1 NO-FOR-CLASS): necessary for stationarity; does not select.
- M-c, symmetric selection (QR-LAW J3/N3): transitive classes reduce to counting on an item-generated $K'$. This relocates the selection to the group and the fibre; it does not source it physically.
- M-d, prior insensitivity: whether X relative to the counting reference can hold for preparations drawn from a non-counting invariant prior. Requiring it for every prior is P3, so it is not entered. Single-cycle priors are a stated obstruction. Which priors qualify is QR-LAW J4 and is deferred.

**Separation lemma to state (formal basis for K1).** The static bath with counting prior satisfies (iv) and fails X. A refreshed non-counting prior satisfies X-H and fails (iv). Hence (iv) and (v) are logically independent.

**Labels.** SOURCED: an existing result fixes preparation laws on $K_c$ to counting, or to within $\varepsilon$ in the readout, without a flagged item. ITEM-NAMED: the selection rests on (iv) alone, with its open physical selection stated. GAP: an unsourced parameter is needed. FLAGGED: P1 or P2 is needed. **Success:** a label per route over green controls; GAP or FLAGGED is a finding. **Failure:** SOURCED for a route that passes CC-static or CC-classical.

## (B) Exponent selection

**Readiness.** #1059 (a) is "blocked: owner questions" (O1). B is limited to mapping, does not touch O1 (Gleason-type context independence, (d)), and is skipped if the owner rules that mapping falls under O1.

**Routes.**
- B-a, exponent-blindness: Main §3.4 check 6 (permutation unitaries give the same table under $|U|^p$ for every $p>0$). To state on paper: every object of (X) and (M) (counting pushforwards, monomial coherent lifts, GR §3.3 `reversibleExtension_conj_monomial`) is invariant under $p\mapsto p'$. Expected label: NOT-BEARING.
- B-b, non-monomial dynamics: for a unitary with a row having two nonzero entries, $\sum_j|U_{ij}|^p=1$ for all $i$ forces $p=2$; norm-preserving linear maps for $p\ne2$ are monomial (cited: Aaronson, quant-ph/0401062; to be checked against the source). This is CONDITIONAL on a named hypothesis H-NM: non-monomial reversible operations act on readout amplitudes. OI's only candidate source is the coherent extension (GR §3.3 conditions (iii)–(v), within complex matrix kinematics taken as given; open). Representation within that kinematics is not derivation (§A.29).
- B-c, the conserved quadratic invariants of the linear rule (`papers/SM.md` §4.2): mod-$q$ forms; any link to real amplitudes needs a lift of residues, a free choice. NOT-BEARING without a new identification premise (flagged, not adopted).

**Labels.** SELECTS (an existing principle excludes $p\ne2$ on the substratum's own operations; this would move row 1e), CONDITIONAL (on a named hypothesis with its status), NOT-BEARING, OPEN. **Success** is a label per route over green controls. **Failure** is any route labelled SELECTS while it passes CC-p.

***

## Countercontrols (run at every stage; a verdict prints only over green controls)

| Control | Construction | Required outcome |
|-|-|-|
| CC-static | canonical dilation, $\tau_B=\infty$, counting prior, $M_k>0$ | satisfies (iv) and fails W3 and X-H with $\varepsilon\ge\varepsilon_{\min}(M_k,n_V)$; a candidate X condition that passes it is void |
| CC-static-blind | the same with a readout-blind record | passes W3 and fails (v): separates X from Main's hypothesis |
| CC-classical | classical i.i.d. or Markov law, fresh randomness (X5) | passes X-H and lies in $Q_{\mathrm{fb}}$; must not yield SOURCED in M or SELECTS in B |
| CC-p | the same records under a dictionary $|U|^p$, $p\ne2$, on monomial dilations | every X and M label unchanged; no route may label SELECTS |
| CC-blind | QR-LAW's backward-solved $\cos^2(\pi/8)$ | a parameter solved to fit a weight is GAP, never SOURCED |

## Stages

| Stage | Content | Decision rule | Bound |
|-|-|-|-|
| 0 | Freeze definitions, targets, labels and controls (this plan) | owner authorization, then independent review of the plan | one review cycle |
| X1 | (v)⇒W3⇒X-H; W3⇒T-X1, T-X2; strictness constructions | label each arrow and converse Pp, REFUTED or OPEN | about 4 pages; two review cycles |
| X2 | X-A, X-C; T-X3 sufficiency and necessity; Azuma constant; correction bound | as X1 | about 4 pages; two cycles |
| M1 | supply map of (iv); routes M-b to M-d from existing records; separation lemma | first-match: SOURCED > ITEM-NAMED > GAP > FLAGGED | about 3 pages; one cycle |
| B1 | B-a lemma; B-b citation check and H-NM statement; B-c | label per route | about 2 pages; one cycle; skipped if O1 applies |
| R | Generated verdict text per question; §A.42 item 8 trace | text generated from the labels; no valence beyond them (§A.22) | one cycle |

**Stops.** S1: a control fails, so the stage is void, nothing is labelled, and the owner is told. S2: a step needs P1–P5 or any other new premise; the item is recorded and the route ends. S3: the work enters C2, R-SEL D2, J4 classes or the cone fibre $K'$; the unit stops at that boundary. S4: the bound is exceeded; partial state is published and the owner is told. S5: every target, route and control is labelled; the unit ends. A refuted arrow is recorded and does not stop the unit.

## Invariant → checkpoint (§A.41)

| Invariant | Checkpoint |
|-|-|
| X, M and B are decided separately; no label of one is used as evidence for another | stage R: CC-p and CC-classical rows unchanged across questions |
| No new premise | every stage: P1–P5 scan of the stage text; S2 |
| Necessary and sufficient directions are separate | X1, X2: one label per direction in the table |
| Verdicts only over green controls | controls table, filled before each stage's labels |
| Off-`main` support traced | stage R: §A.42 item 8 classification |
| No computation | stage review confirms constructions are hand-checked at the stated sizes |

## Deferred (not decided here, and nothing here depends on them)

- BS-NL C2.
- R-SEL D2.
- QR-LAW's further stages: J4 classes on $K'$, which C1 does not construct.
- Propagation of K1–K8 (owner item 7, separate).
- O1 and #1059 (c), (d).
