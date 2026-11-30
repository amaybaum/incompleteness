# FACT-PHYS under #914: report of the execution of plan rev 1.2

## Standing

- **What this is.** The execution record of the accepted plan `verification/programmes/substratum/fact-phys-914-20261130/PLAN.md` rev 1.2 (commit `35c42745`), lane 4. Model-written and paper-only: corpus and kernel reading, and derivations on paper. No computation, enumeration, simulation or Lean build was run. Nothing in the manuscripts, kernel, census, registry or Issues was changed. No premise is adopted, withdrawn or reclassified.
- **Authorization.** Owner `amaybaum`, recorded at #914 comment 7283685716 (2026-11-30T15:50:36Z): "Confirmed. Increase the execution cap from five to eight lanes and authorize all five new investigations". The record lists "FACT-PHYS under plan `35c42745` (lane 4)" and states "No physical premise is adopted through these acceptances."
- **Pin.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, as in the plan. `Main:n` is a line of `papers/Main.md` at the pin. No cited line differed from the plan's quotations, so S-5 was not triggered.
- **Order.** Stage 1 (§1) and Stage 2 (§2) are fixed before any yield is scored (§3 onward). They were not committed as separate checkpoints (deviation D-1, §11).
- **Layer.** Each result below is one of two kinds:
  - a derivation on paper made in this report (marked "PP-here");
  - a reading of a cited source, at the standing stated for that source.

  The report is model-written. After review it will be model-reviewed, which is evidence of review, not independent mathematical verification (§A.46 item 8).

## 1. Stage 1 (Q-INV): which consumer uses which component

The components are those of PLAN §1:
- V1: product structure with $|I| \ge 2$;
- V2a: spatial reading (regions are subsets of $I$);
- V2b: selection of $\beta$ under E0;
- V3: coupling graph read in $\beta$;
- V4: finite alphabet;
- V5: uniform alphabet;
- V6: cardinality of the site set.

"Proof uses" lists the components that a proof uses. "Reading uses" lists those needed only to read the result as a statement about physical space.

| Location | Consumer | Proof uses | Reading uses | V4 / V5 / V6 | Kind |
|---|---|---|---|---|---|
| Main:370 | Coupling-graph causal cone, finite-site form | V1, V3 | V2a, V2b | V4 and finite site set stated. The kernel's `iterate_dependsOnlyOn_ball` (`RegionTower.lean`:283) lies in a section with `variable {ι Q : Type} [DecidableEq ι]` (:246) and no `Fintype Q`. | Main; kernel |
| Main:370 | Cone, finite-reading-set form | V1, V3 | V2a, V2b | Site set of any cardinality; finite reading sets; finiteness of the alphabet not used | Main |
| Main §3.3, Main:420–422 | Bell ceiling (finite site set); Bell–lattice corollary | V1, V3 (wing and readout regions, cones). The corollary also uses the nearest-neighbour cubic graph (x), and hence one designated $\beta$. | V2a, V2b | Finite site set (ceiling); any cardinality (corollary) | Main |
| Main:276, Main:600, Main:724 | Continuous path of $*$-automorphisms; quasilocal completion and its uniqueness (`canonEquiv`) | V1, V3 (finite range). Stages are full matrix algebras on `Conf Λ Q`. | V2a, V2b ("finite regions of the fixed-spacing lattice") | `[Fintype Q] [Nonempty Q]` with one `Q` (V4, V5); `ι` arbitrary (V6). `q3_countermodel` needs `[Infinite ι]` (`InstrumentAvailability.lean`:335). `depth_two_circuit` is on `ι → Q × Q` (`SecondOrderCircuit.lean`:313). | Main; kernel |
| Main:296, Main:306–328 | §3.2 results on $\mathbb F_2^\Lambda \times \mathbb F_2^\Lambda$ | V1, V3 of one designated $\beta$, with (x) and (xiii) | V2a, V2b | $\mathbb F_2$ (V4, V5); finite $\Lambda$ | Main |
| Main:754–772 | §4.6: $\Sigma_{\rm loc}(V)$; "any partition $V$ of bounded coupling-graph diameter" | V1, V3. The observer's partition $V$, a fixed partition of $S$, is read as a region of $\beta$. | V2a, V2b | Finite $(S,\varphi)$ | Main |
| Main:226 | $(L_H/\epsilon)^3$ positions | V2b, V4, with an assumed $\epsilon$ | — | V4 | Main; recorded only |
| Main:264 | "the spatial symmetries of an observer-centered partition are factorization-breaking" (the visible/hidden factorization) | The spatial symmetries are read through V2b | V2b | — | Main |
| Main:680–686 | Rest-frame lemma, corollary and converse | None of V1–V3: it uses the horizon partition $T$ and $O(3,1)$ | — | — | Main |
| Main:738 (ix)–(xi), (xiii) | Ledger items stated relative to (viii) | V1, V3; clause 2 of (xi) uses the identification | — | (xiii): a finite abelian group (V4, V5) | Main |
| Main §3.4 (R6) | Characterization theorem and finite-horizon equivalence | None of V1–V3 (§1.1) | — | — | Main; kernel |
| SM:68, :70, :348; Sub:96, :98, :133, :157, :459; GR:112 | Companion consumers | As stated in EVIDENCE §3.1 | — | SM:94, alphabet hypothesis (V4, V5) | Companion; recorded, not re-read (D-6) |
| Main:20, :220, :740, :784 | Restatement sites | — | — | — | Listed for Stage 5 |

### 1.1 R6 check (PLAN §2)

**What was read.** Main §3.4 (Main:441–600) and `Equivalence.lean`, which Main:532 cites for `S_imp_D`.

**What was found.**
- The realization's carrier is `V × Hid V K` (`Equivalence.lean`:426–445). This is the two-factor visible/hidden product, not a product over sites.
- A search of Main:441–560 for "site", "region", "coupling graph" and "lattice" finds no use in the statements or proofs of the theorem and the equivalence.
- The quasilocal completion at Main:600 belongs to R3, not R6.
- The typed interface at Main:600 ("uniform finite attachment", "factor readout") composes carriers and uses no site set.

**Result.** R6 uses none of V1–V3. It does use the visible/hidden product, which is a V1-type structure with $|I| = 2$ fixed by the observer's partition.

### 1.2 Covariance of R1–R5 (PP-here)

Let $C(\varphi)$ be the centralizer of $\varphi$ in $\mathrm{Sym}(S)$. Take $c \in C(\varphi)$ and any identification $\beta$. Then $(\beta c)\varphi(\beta c)^{-1} = \beta\varphi\beta^{-1}$.

R1–R5 are statements about this coordinate form: its coupling graph, its cones, its regions as subsets of $I$, and the stated update in coordinates. Each of them therefore holds verbatim in $\beta c$ whenever it holds in $\beta$.

Their proofs use V1 and V3 only. V2b, which member of $\{\beta c\}$ counts as space, enters only how they are read. In Main, the one non-coordinate datum tied to $\beta$ is the observer's partition $V$ in §4.6.

## 2. Stage 2: premises, motivations, flags and physical labels (fixed before scoring)

**Common choices.**
- Reading sets exclude the coordinate itself, and degree counts edges to other coordinates (PLAN §7).
- **$k$ and $D$ (I-1)** are fixed by a rule (D-2):
  - $k$ is the minimum, over identifications of the route's shape, of the maximum reading-set size;
  - $D$ is the minimum layer depth.

  Neither refers to the designated identifications.
- **I-4 parameters:**
  - reference law $\mu$: the uniform law (ledger (iv), native), and separately the class of all $\varphi$-invariant laws;
  - windows: $w = 0$ (is $\beta_*\mu$ a product law?) and $w = 1$;
  - flow measure: the sum over factors $i$ of the conditional mutual information between factor $i$'s next value and the other factors' present values, given factor $i$'s present value;
  - criterion: minimal total flow.

  The corpus contains no non-invariant law that is motivated independently of sites: the records-conditioned law of (iv) is invariant by construction (Main:738 (iv)). So no non-invariant law is scored (§6, H-PREP).

| Route | Premises, stated physically | Motivation (written before scoring; cites none of R1–R5) | Flags | Provenance | Physical | Empirical |
|---|---|---|---|---|---|---|
| I-1 | Each elementary interaction involves at most $k$ other elementary degrees of freedom | Observed interactions are few-body. This is a regularity of the emergent description, so applying it to the substratum needs an interface (SK-3). | None: the bound-variable exemption applies, since the criterion is one formula over all identifications of the shape | NAT criterion; EMP motivation | PROVISIONAL | ABSENT (not distinctive) |
| I-1Q | The dynamics has a generator whose spectrum is generic | Cotler–Penington–Ranard (from memory, D-4) | — | AMB-Q | PROVISIONAL | ABSENT |
| I-2 | Parts are what an independent family of accessible operations acts on; the family is given | Operational independence (Zanardi, from memory); classical form on partitions of $S$ | None for the principle. CIRC-O/CIRC-L for any family specified as "operations at site $x$" | AMB-Q / NAT | PROVISIONAL; ABSENT for a family specified by site | ABSENT |
| I-3 | Many embedded observers exist; the common refinement of their visible factors gives the parts. Two readings: (a) visible-law conditions under the uniform prior; (b) partitions given as data | Observers exist (Main:34). The compatibility rule is motivated by plausibility only. | None | NAT | PROVISIONAL | ABSENT |
| I-4 | Persistent parts exchange least information under the dynamics, for the law and windows fixed above | Stability of systems (Zurek; Carroll–Singh, from memory); classical form native | None (bound-variable exemption) | NAT / AMB-Q | PROVISIONAL | ABSENT |
| I-5 | Some $\Gamma \le C(\varphi)$ permutes the factors freely and transitively | Observed homogeneity of the law, at the emergent level | None (bound-variable form) | NAT criterion; EMP motivation | PROVISIONAL | ABSENT |

**A-0 label (fallback, fixed now).** PROVISIONAL. Its motivation is "locality of observed physics": an emergent-level regularity, with no interface shown.

**Alternative labels.**
- A-2 (region-indexed observables, Haag–Kastler; classical form native): PROVISIONAL.
- A-3 (observer-relative access, Main:662): PROVISIONAL.
- A-4 (location carried by the state or preparation; obs-emerge G2): PROVISIONAL.

## 3. Lemmas used in scoring (PP-here)

The scoring rests on five lemmas, A to E.

**Lemma A (translation by the dynamics).**

*Statement.* Let $\mu$ be $\varphi$-invariant, and let a criterion $K$ depend only on the shape, on $\beta\varphi\beta^{-1}$ and on $\beta_*\mu$. Then $K(\beta\varphi^n) = K(\beta)$ for every $n$.

*Proof.* $(\beta\varphi)\varphi(\beta\varphi)^{-1} = \beta\varphi\beta^{-1}$, and $(\beta\varphi)_*\mu = \beta_*\varphi_*\mu = \beta_*\mu$.

*When the two are distinct.* $\beta\varphi = (\beta\varphi\beta^{-1})\beta$, so $\beta\varphi$ is E0-equivalent to $\beta$ exactly when $\beta\varphi\beta^{-1}$ lies in the E0 group. Every element of that group makes each new coordinate a function of exactly one old coordinate.

*Consequence.* If $\varphi$ couples two distinct factors in $\beta$, then $\beta\varphi$ is an E0-inequivalent identification with the same score. Hence:
- such a criterion has Y-ID no whenever its passing set contains an identification with coupling;
- it has Y-SP no whenever the designated identification has coupling. Either the designated identification passes together with $\beta\varphi$, or it is not yielded.

This holds for every bijection $\varphi$ and every shape. It generalizes C-2.

**Lemma B (centralizer closure and counting).**

*Closure.* Let $C_\mu = \{c \in C(\varphi) : c_*\mu = \mu\}$. Under the hypotheses of Lemma A, the passing set is closed under $\beta \mapsto \beta c$ for every $c \in C_\mu$.

*Counting.*
- The orbit of $\beta$ under this map has $|C_\mu|$ elements, because $\beta c = \beta$ forces $c = \mathrm{id}$.
- Each E0 class has $|G_{E0}|$ elements, because the E0 group acts freely by post-composition.
- So the orbit meets at least $|C_\mu|/|G_{E0}|$ E0 classes.

For the uniform law, $C_\mu = C(\varphi)$.

**Lemma C (numbers for M-W).**

*Mode blocks.* In the mode basis of C-1, $\varphi$ decomposes into $2\times2$ companion blocks $\begin{pmatrix}0&1\\-1&\lambda\end{pmatrix}$ over $\mathbb Z/3$, with characteristic polynomial $x^2-\lambda x+1$:

| $\lambda$ | Characteristic polynomial over $\mathbb Z/3$ | Block | Order |
|---|---|---|---|
| 2 | $(x-1)^2$ | unipotent, not the identity | 3 |
| 1 | $(x+1)^2$ | minus a non-trivial unipotent | 6 |
| 0 | $x^2+1$, irreducible; the block squares to $-I$ | — | 4 |

So $\varphi$ has order 12.

*Cycles.* Every cycle length divides 12, so there are at least $6561/12 > 546$ cycles, that is, at least 547. Six lengths are possible, so some length occurs on at least 92 cycles.

*Size of the centralizer.* $C(\varphi)$ contains the permutations of equal-length cycles, so $|C(\varphi)| \ge 92! > 10^{142}$.

*Size of the E0 group.*
- pair shape: $|G_{E0}| = (9!)^4 \cdot 4! < 4.2 \times 10^{23}$;
- component shape: $|G_{E0}| = (3!)^8 \cdot 8! < 7 \times 10^{10}$.

*Result.* For uniform-law criteria, the closure orbit of any passing identification meets more than $10^{118}$ E0 classes, at either shape. With classes enlarged by powers of $\varphi$ (at most 12), it still meets more than $10^{117}$.

**Lemma D (order obstruction, M-W, component shape).**
- A coordinate form with no coupling is a product of eight permutations of 3-element sets, so its order divides 6.
- $\varphi$ has order 12.
- So no identification of component shape has $k = 0$.

The mode identification of C-1 has $k = 1$. Hence $k_{\min} = 1$ at this shape.

At pair shape, the decoupled mode identification has $k = 0$: each factor is $(c_j(t-1), c_j(t))$ and evolves alone.

**Lemma E (homogeneity and the mode identification, M-W, pair shape).**
- The factor maps of the decoupled mode identification have orders 3, 6, 4 and 4.
- Suppose $\gamma \in C(\varphi)$ permutes the factors, with $\gamma = \sigma \circ (g_i)$ and $\varphi$ in coordinates equal to $\times f_i$. Then $f_{\sigma(i)}$ is conjugate to $f_i$, so the two have equal orders.
- So no $\Gamma$ acts transitively on these factors, and I-5 excludes this identification.

Whether some other decoupled pair-shape identification has mutually conjugate factor maps depends on the cycle type of $\varphi$. That question is OPEN (S-2).

## 4. Stage 3: route table (E0 only)

| Route | Model / shape | Y-F1 | Y-ID | Y-SP | Y-N | Mathematical | Notes |
|---|---|---|---|---|---|---|---|
| I-1 (any $k$, $D$) | M-W pair | yes | no (Lemma B) | no: $\beta_{\rm pair}$ has reading sets of size 2, against the minimum of 0 | none | VALID | Its minimizers include the non-spatial decoupled mode identification |
| I-1 | M-W component | yes | no (Lemma B) | no: $\beta_{\rm bit}$ has $k = 3$, against the minimum of 1 (Lemma D, C-1) | none | VALID | Distinguishing consequence checked: no identification with $k = 0$ exists (Lemma D) |
| I-1 | M-F2 pair / bit | yes | no if the minimizers have coupling (Lemma A); OPEN if the minimum is 0 (S-2) | no (Lemma A: $\beta$ has coupling through its neighbours) | none | VALID for Y-SP | — |
| I-1 with a fixed threshold $k$ | both | yes | no | no | none | VALID | The admitted set is closed under $C(\varphi)$, so the scores do not depend on $k$ (SK-4) |
| I-1Q | both | no | — | no | — | VALID | Rejected: the hypotheses fail. The eigenvalue 1 of the Koopman permutation unitary has multiplicity equal to the number of cycles (at least 547 on M-W), and no generator is exhibited (Main:276). Exact on the OI side. |
| I-2 (family given) | both | yes, relative to the family | yes, relative to the family | no: the corpus specifies no family for these models except by site | none | VALID | Relocates the selection to the family. A family "at site $x$" is CIRC-O/CIRC-L (flagged, printed). |
| I-3 (a) visible-law reading | M-W | yes if a partition satisfying C1–C4 exists (OPEN, S-2) | no (C-4, Lemma B) | no | through cones | VALID for Y-ID, Y-SP | — |
| I-3 (b) partitions given as data | both | relative to the data | relative to the data | undetermined: no observer family is specified for either model | — | — | Relocated; candidate H-OBS (§6). Recorded under S-4, not scored. |
| I-4, $w = 0$, uniform law | both | no (C-3) | no | no | — | VALID | — |
| I-4, $w = 1$, uniform or any invariant law | M-W | yes | no (Lemma B for the uniform law; Lemma A for invariant laws) | no: decoupled modes have zero flow, while $\beta_{\rm pair}$ has positive flow (a neighbour sum that is uniform given the site) | none | VALID | Its minimizers include non-spatial mode identifications |
| I-4, $w = 1$ | M-F2 | yes | no if the minimizers have coupling (Lemma A); OPEN otherwise (S-2) | no (Lemma A) | none | VALID for Y-SP | — |
| I-5 | M-W pair | yes | no (Lemma B; $\beta_{\rm pair}$ passes via ring translations) | no | Cayley graph of $\mathbb Z/4$, equal to the ring for $\beta_{\rm pair}$ | VALID | Excludes the mode identification (Lemma E) |
| I-5 | M-F2 | depends on the boundary of $\Lambda$ | no (Lemma A whenever $\beta_{\rm pair}$ passes) | no | — | VALID | — |
| I-1 + I-5 | M-W | yes | no (Lemma B) | no | — | VALID | Whether $\beta_{\rm pair}$ minimizes among homogeneous identifications is OPEN (S-2) and not decisive |
| I-4 + I-5 | M-W | yes | no (Lemma B) | no | — | VALID | — |

**Rejection criteria.**
- I-1 is met: the competitor falls in the class of C-1 and C-2.
- I-1Q is met.
- I-2 is met for every specification of the family available in the corpus.
- I-3(a) is met: the class of C-4, under the visible-law reading.
- I-4 is met: the class of C-3 at $w = 0$, and non-spatial minimizers at $w = 1$.
- I-5's first clause is not met. Its second clause is met in the form "no premise picks one member of the centralizer orbit".

**Consistency check.** No row has Y-SP yes, so there is no scoring error.

## 5. Alternatives (PLAN §4; (ix)–(xiv) held fixed)

| Alt. | Comparison with (viii) | R1 | R2 | R3 | R4 | R5 | R6 | Physical |
|---|---|---|---|---|---|---|---|---|
| A-2 | Strictly weaker (see below) | carried (see below) | OPEN | OPEN | carried | OPEN | carried (§1.1) | PROVISIONAL |
| A-3 | Strictly weaker (forget the hidden factorization; a hidden sector of prime size is the witness) | formal only | hypothesis unsatisfiable | not carried | not carried (its boundary sites lie on both sides of the cut) | not carried ($\Sigma_{\rm loc}(V)$ needs hidden sites) | carried | PROVISIONAL |
| A-4 | Strictly weaker (constant assignment). Witness: invariant classes of sizes 4 and 9, so $|S| = 13$ | carried per invariant class ($G_\varphi^K$, Main:370) | OPEN | not carried: the quasilocal algebra is state-independent and has no per-class statement | carried | OPEN | carried | PROVISIONAL |

**A-2 comparison.**
- *Weaker:* the regions of a product give coordinate partitions, so every (viii)-model yields an A-2 model.
- *Strictly:* on $|S| = 13$ there are two independent two-class partitions that do not separate points, while no product with $|I| \ge 2$ exists.

**A-2, R1.** The net form of the induction carries it. Suppose the $R$-class of $\varphi(s)$ is a function of the $N(R)$-class of $s$. Then the $R$-class of $\varphi^k(s)$ is a function of the $N^k(R)$-class of $s$.

**A-2, R2, R3, R5 (OPEN).**
- R2 needs wing interventions that change only the wing's class while fixing the classes of disjoint regions. Without joint separation they may not exist, and the proof was not rebuilt.
- R3: `canonEquiv` is proved for product stages; a net whose union stage is not the tensor product of its parts' stages falls outside its hypotheses.
- R5 has the same status as R2.

A-2 nets are transported by $C(\varphi)$ exactly as products are, so A-2 leaves the selection problem of §4 unchanged.

**Note on R4.** R4 is carried trivially by every alternative, because it is a statement about one product model. It does not discriminate between them.

## 6. Candidate further premises (named, not adopted, not scored)

- **H-TT.** Identifications are physical only up to E0 and composition with powers of $\varphi$. Status: named hypothesis, open. It removes Lemma A's degeneracy. It is not sufficient on M-W: more than $10^{117}$ classes remain (Lemma C).
- **H-PREP.** The site factorization is selected by a preparation law that the dynamics does not leave invariant, specified without reference to sites. Status: named hypothesis, open, PROVISIONAL. It is the only exit from Lemmas A and B among law-type data. It connects (viii) to the low-entropy and preparation question already open at (iv) and in obs-emerge G2.
- **H-OBS.** The site factorization is constrained by requiring the actual observers' partitions to be regions of bounded diameter. Status: named hypothesis, open, PROVISIONAL, native. Main §4.6 already reads $V$ as such a region (Main:758–760). Given partitions are not closed under $C(\varphi)$, so H-OBS is not subject to Lemma B. Whether H-OBS yields uniqueness is open.

## 7. Controls (each re-derived and run in the route-table format)

| Control | Required | Obtained | Pass |
|---|---|---|---|
| C-1 | Y-SP no on M-W, component shape | The eigenvectors $(1,1,1,1)$, $(1,2,1,2)$, $(1,0,2,0)$, $(0,1,0,2)$ have eigenvalues 2, 1, 0, 0, and their coordinate matrix has determinant 1 mod 3. Each mode evolves alone, giving degree 1 against 3 for $\beta_{\rm bit}$ (Lemma D adds that degree 0 is impossible). Result: Y-SP no. | yes |
| C-2 | Y-ID no under E0 when some coordinate depends on two | Lemma A with $n = 1$ | yes |
| C-3 | Y-ID no (I-4, $w = 0$, uniform law) | A bijection carries the uniform law to the uniform law on the product, which is a product law, so every identification passes | yes |
| C-4 | Y-ID yes only if the centralizer orbits fit in one E0 class | Re-derived: $X_t = \pi_V((\beta\varphi\beta^{-1})^t(\beta s))$ with $\beta s$ uniform, so the visible law depends only on $\beta\varphi\beta^{-1}$, and closure follows as in Lemma B. On M-W the orbits do not fit (Lemma C). Result: Y-ID no. | yes |
| C-5 | Y-F1, Y-ID, Y-SP yes relative to $\beta_0$ | Re-derived as in PLAN §7. Check: $|C(\varphi)| = 6 \le |G_{E0}| = 2!\cdot3! = 12$, consistent with uniqueness | yes |
| C-6 | Y-ID no | No product on $\{0,1\}^2$ has order 4, so all 24 identifications are minimizers with degree 1. The binary pattern $\{x_0 \leftarrow x_0;\ x_1 \leftarrow x_0, x_1\}$ and the Gray pattern $\{y_1 \leftarrow y_2;\ y_2 \leftarrow y_1\}$ are E0-inequivalent. Result: Y-ID no. | yes |
| C-7 | Flags | "Points where the observer locates objects": CIRC-L, ABSENT. "Nearest-neighbour emergent Hamiltonian": CIRC-E, ABSENT. The C-5 criterion is exempt. | yes |
| C-8 | Detected | The constructed row (Y-SP yes, Y-ID no) is caught by the consistency rule | yes |

No control is vacuous. Each was scored as a route.

## 8. Maximum-skepticism pass

There are two favourable scorings: Lemma E, which is favourable to the spatial identification, and C-5.
- **SK-1 (centralizer).** Lemma E's exclusion is closed under the centralizer: $\beta c$ has the same factor maps.
- **SK-2 (linear rules).**
  - The zero eigenspace of M-W is two-dimensional, so its mode identification is not unique. Different splittings are E0-inequivalent and all decoupled.
  - For M-F2 over $\mathbb F_2$, mode identifications may need extension fields. That is OPEN (S-2), and it is not decisive given Lemma A.
- **SK-3 (interface).** No route is SUPPORTED-LINKED. Every motivation is either at the emergent level or imported.
- **SK-4 (hard to vary).** The negative scores do not depend on $k$, $D$, the window, the threshold or the invariant law. They are not tuning artefacts.
- **SK-5 (variants).** Lemma A holds for every bijection, the rounded non-linear rule included. Lemma B's counting is model-specific: for $\varphi$ with few long cycles (a single cycle has $|C| = |S|$), only Lemma A applies.

## 9. Decision (first match)

| Line | Result |
|---|---|
| L0 | Every control passes; no scoring error; flags applied. The checkpoint clause is subject to D-1: read strictly ("committed and pushed"), CK-1 did not precede Stage 2 and 3 commits, and L0 VOID would apply. The line below is computed from the scores, for the owner's decision on D-1. |
| L1 | Not met. A-3 and A-4 are decided no. A-2 has R2, R3 and R5 OPEN. |
| L2 | Not met. No route has Y-SP yes. |
| L3 | Not met. No incomparable or equivalent alternative carries R1–R6: all three are strictly weaker. |
| L4 | Not met. A-2's OPEN cells could produce L1. |

**L5 INCONCLUSIVE.** The blocking cells are A-2 × {R2, R3, R5}.
- The line is the same under both answers to Q-O2: no AMB-Q route reaches yes.
- E0-failing routes and their candidate further premises are listed in §6.
- **Non-spatial selections:** the minimizers of I-1 and I-4 on M-W include decoupled normal-mode identifications. These are not unique, so the rule "Y-SP no with Y-ID yes" does not fire. They are printed as a finding.
- **Flagged:** I-2 with a family specified by site.
- **Coverage:** no route covers V2b for any consumer. A-2 carries R1, R4 and R6.

## 10. Findings (§A.31)

- **F1 — ELABORATING, with a new scope.** Lemmas A and B, exact.
  - No criterion determined by the dynamics and a law the dynamics leaves invariant can select, under E0, an identification in which the dynamics couples sites.
  - On M-W, non-uniqueness exceeds $10^{118}$ E0 classes, and $10^{117}$ even up to time translation.
  - This generalizes SM:68 (one criterion) and obs-emerge G2/G3 (location; visible-law conditions).
  - Consequence: V2b, if it is selected at all, is selected by non-law data. The candidates are a non-invariant preparation (H-PREP) or the observers' given partitions (H-OBS).
- **F2 — NEW.** §1.2: R1–R5 are covariant under $C(\varphi)$. (viii)'s selection content does not enter any proof in Main. It enters the reading of those results, and in Main the observer's partition in §4.6 is the only native datum tied to $\beta$.
- **F3 — ELABORATING, model-specific.** Lemma D: an order obstruction to decoupled identifications. This instance checks I-1's distinguishing consequence.
- **F4 — POSITIVE, narrow.** Lemma E: homogeneity excludes M-W's decoupled mode identification.

The productivity test is met by F1 and F2.

**Candidate correction for Stage 5 (separate approval needed).** Main:738 (viii) says "the dynamics alone has not been shown to select the identification", and SM:68 says the same. Lemma A supports a stronger statement, with an elementary proof that could sit in Main: the dynamics with any invariant law cannot select it under E0 when it couples sites. Not applied.

## 11. Deviations

- **D-1.** CK-1 and CK-2 were not committed or pushed before scoring. The session has no push authority, and file writes were refused. Stage order is attested only by the order of sections. Under a strict reading the line is L0 VOID (§9).
- **D-2.** $k$ and $D$ were fixed by rule, not as numerals. The scores are shown not to depend on them (SK-4).
- **D-3.** I-4's law, windows and measure were chosen in Stage 2. The plan required this, but the specific choices are the executor's.
- **D-4.** The literature was not read first-hand; the level is "from memory". The affected cells (I-1Q, the AMB-Q readings of I-2 and I-4) are decided by OI-side exact arguments that do not depend on the literature.
- **D-5.** REPORT.md was not written to a file: the session's tooling refused report-file writes. The full text is returned instead.
- **D-6.** Companion and book consumers were not re-read beyond EVIDENCE §3.
- **D-7.** S-2 cells were recorded OPEN: the cycle type of M-F2, homogeneous decoupled identifications on M-W, and the existence of C1–C4 partitions on M-W. None of them decides the line.

## 12. Off-`main` references (§A.42 item 8)

| Reference | Claim | Classification |
|---|---|---|
| #914 comment 7283685716 | Authorization | Provenance; quoted with author and time |
| Plan commit `35c42745` on `research/fact-phys-914-20261130` | Governing rules | Provenance until it lands with this report |
| As in EVIDENCE §6 | — | Unchanged |

Every result above rests on Main at `dac20314` and on derivations in this report. Nothing rests on content off `main`.
