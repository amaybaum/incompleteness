# The preregistered native layouts fail their reference control, so the parity-oblivious test returns no verdict

Paper execution of the accepted [plan](01-NATIVE-CONTEXTUALITY-PLAN.md) (blob `9d9c86b3`) under #914, as approved by owner `amaybaum` in the coordinating Claude session, received by 2026-12-04 17:00 UTC and recorded at [#914 c.7418317260](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7418317260): "Approve execution of the independently accepted native contextuality plan at cd23cf77, plan blob 9d9c86b3. Report both the preparation-noncontextual and quantum benchmarks. Retain exact operational-equivalence tests for every deadline." Goal link: the research target of §A.29, as stated in the plan. Physical measurement sourcing remains **NOT PASSED**.

## Outcome

Three preregistered controls are red. The classical positive control (K4) gives $S_{\max}=1/2$ for the reference encoding at $t_R$ in both arms, not $3/4$. The native countercontrol (K6) is red in arm L: no receiver procedure recovers the label parity from the label cells at any deadline. The plan voids the verdict when a control is red and stops when a countercontrol is red, without revising the layout. No verdict is given, and the plan's decision rule is not applied. The per-deadline table below is reported as computed.

## Execution

`python3 check_native_contextuality.py`, run from this directory, recomputes every value and control below in exact integer and rational arithmetic, using the standard library only. It runs in 44 s on one core, and exits 2: every value equals the recorded one and a preregistered control is red. Exit 0 would mean all controls green, and exit 1 a changed value or a failed internal check. Two mutations were checked. Flipping the sign of $x_i(t-1)$ in the arm N rule exits 1, at the reduction check and at the recorded table digest. Dropping one neighbour from the arm L rule exits 1 at the recorded table digest.

**K7.** The layout, deadlines, 30 hyperplanes, list rule and reference encoding are serialized, and the 810,000 ordered quadruples hashed, before any E or score computation. The digests are: layout `d415315d…68e9`, list `3e9f1ef0…b3b1`, combined `6af8a13828c3c00b1a36760e563952d5d1e9aac101d9c949a3e3a8a57a125048`.

**E over all of $\mathcal C_t$.** A receiver procedure reads $R$, then may overwrite it, at every tick. A tick without a write equals rewriting the value just read, so constant writes chosen adaptively cover every adaptive or randomized procedure. A policy's record probability is its choice probabilities times an open-loop word probability (Tzeng 1992). E at $t$ is therefore the orthogonality of the parity-mixture difference to every open-loop row $h_{w,o}$. The checker builds those rows in $\mathbb R^{64}$, indexed by label and carriers. At $t\le t_R$ every row is label-independent in both arms, so the test reduces to the plan's $\mathbb R^{16}$. Row spaces are held in exact reduced echelon form over $\mathbb Q$.

- **Arm L (Lemma Q).** The update is $\mathbb F_2$-linear. An overwrite adds $e_R(w_j-o_j)$, so $o_k=y_k+\sum_{j<k}[F^{k-j}e_R]_R\,(w_j-o_j)$ with $y_k=(F^kx_0)_R$. By induction every record is a function of the undisturbed read sequence $\lambda_t=(y_0,\dots,y_t)$ and the policy's label-independent choices. $\lambda_t$ is itself a record in $\mathcal C_t$, so E holds exactly when $\lambda_t$ has equal laws across parity. Then the posterior of each parity given $\lambda_t$ is $1/2$, and the bound argument of the restricted result gives $S_{\max}\le3/4$ (`verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/5-CONTEXTUALITY-RESULT.md` at commit `02aa9b11`, §"Uniform-query witness"). As a control, the checker enumerates all $2^{16}$ states and every write word at $t=0,\dots,4$. It confirms that the write-policy rows span exactly the $\lambda$ rows, and that the adaptive optimum found by direct search equals the $\lambda$ value for the reference and three further encodings at $t\le3$.
- **Lemma Q′.** For $t\le t_R$ the causal cone ([Main, coupling-graph cone](https://github.com/amaybaum/incompleteness/blob/02aa9b11/papers/Main.md#L370)) makes every record a function of the initial state on $B(R,t)$ and private randomness. $\Sigma\notin B(R,t)$, so that state is a noncontextual $\lambda$ whenever its laws are parity-equal, and the same bound applies. In the reference encoding both mixtures make the carriers uniform, so the bound is $3/4$ by proof.
- **Arm N.** Every tick overwrites site 0, so the unknown state is sites 1–4 ($4^8=65{,}536$ states). The read at tick $k+1$ is $(w_c,\;g(h_k)-w_p)$ with $g=\lfloor(c_1+c_4+1)/2\rfloor\bmod4$, the next hidden state depends on $h_k$ and $w_c$ only, and the read at tick 0 is uniform and independent. The checker validates this reduction against 3,000 random full-ring runs with random writes. It confirms bijectivity on all $4^{10}$ ring states and builds every open-loop row for $t\le5$. $S_{\max}$ is the exact optimum over adaptive policy trees.

## Per-deadline table

Each row covers all 810,000 listed encodings. Columns: the rank of the span of the $h_{w,o}$; whether any row depends on the label; the number of encodings with E; the first-check count, meaning encodings with E but parity-different laws on $B(R,t)$ (for $t\le t_R$ only); the largest $S_{\max}$ among encodings with E; the largest over all encodings; and the reference encoding's E and $S_{\max}$. "–" marks not applicable, and "nc" not computed.

| Arm | $t$ | rank | label | #E | first check | max $S_{\max}$, E | max $S_{\max}$, all | ref E | ref $S_{\max}$ |
|---|---|---|---|---|---|---|---|---|---|
| L | 0 | 1 | no | 810,000 | 0 | 1/2 | 1/2 | yes | 1/2 |
| L | 1 | 2 | no | 624,070 | 621,460 | 3/4 | 3/4 | yes | 1/2 |
| L | 2 | 2 | no | 624,070 | 621,460 | 3/4 | 3/4 | yes | 1/2 |
| L | 3 = $t_R$ | 2 | no | 624,070 | 621,460 | 3/4 | 3/4 | yes | 1/2 |
| L | 4 | 2 | no | 624,070 | – | 3/4 | 3/4 | yes | 1/2 |
| L | 5 | 2 | no | 624,070 | – | 3/4 | 3/4 | yes | 1/2 |
| L | 6 | 4 | no | 352,602 | – | 3/4 | 3/4 | yes | 1/2 |
| L | 7 | 4 | no | 352,602 | – | 3/4 | 3/4 | yes | 1/2 |
| L | 8 | 4 | no | 352,602 | – | 3/4 | 3/4 | yes | 1/2 |
| N | 0 | 1 | no | 810,000 | 0 | 1/2 | 1/2 | yes | 1/2 |
| N | 1 = $t_R$ | 2 | no | 394,470 | 391,860 | 9/16 | 9/16 | yes | 1/2 |
| N | 2 | 2 | no | 394,470 | – | 9/16 | 9/16 | yes | 1/2 |
| N | 3 | 7 | yes | 94,030 | – | 315/512 | 315/512 | no | 1/2 |
| N | 4 | 58 | yes | 0 | – | – | nc | no | 1177/2048 |
| N | 5 | 58 | yes | 0 | – | – | nc | no | 39549/65536 |

Where E fails, the distinguishing procedure is an open-loop write word with a record whose row has nonzero inner product with the parity difference. In arm L the undisturbed read sequence is always one such procedure. Every probability includes all assigned trials. The ideal automata have no failure branch, and the checker confirms that every word's records exhaust the trials (K3).

## Benchmarks

- **Preparation-noncontextual bound** (Spekkens et al., PRL 102, 010401, 2009): $3/4$ for every model respecting $\tfrac12(P_{00}+P_{11})\simeq\tfrac12(P_{01}+P_{10})$.
- **Quantum reference.** With qubit preparations $Z\pm$, $X\pm$ and reads along $(Z\pm X)/\sqrt2$, the score is $\tfrac12+\tfrac{\sqrt2}{4}=\cos^2(\pi/8)=0.8536\ldots$, computed exactly in $\mathbb Q(\sqrt2)$. The reads $Z$, $X$ give exactly $3/4$, and the two parity mixtures are both $I/2$.

## Controls

| Checkpoint | Status |
|---|---|
| K1 native law, no coin | green: bijective updates; label cells uniform and independent by construction |
| K2 exact automaton test | computed exactly; not valid for a verdict, since K6 is red in arm L |
| K3 failures counted | green |
| K4 classical control at $t_R$ | **red** in both arms: reference $S_{\max}=1/2$ |
| K5 quantum reference | green: $\cos^2(\pi/8)$ and $3/4$, exact |
| K6 tap fixture | green: separation $1/2$ |
| K6 native, arm N | green: label parity first recoverable at $t=4$; optimal guess $4251/8192$ with a label-independent carrier law |
| K6 native, arm L | **red**: label never enters a record law at any deadline |
| K7 digest first | green; digest above |
| K8 written proofs | Lemma Q and Q′ written above; non-author review not yet done |

**Why K4 is red in arm L.** Every computed row depends on the carriers only through $u_3+u_5$, and from $t=6$ also through $v_3+v_5$. The reflection $x\mapsto8-x$ fixes $R$ and $\Sigma$, commutes with the update and with every write at site 4, and so forces linear read functionals to weight $u_3,u_5$ equally and $v_3,v_5$ equally. The reference fixes $u_3$ or $u_5$ alone, which leaves both sums uniform under every label.

**Why K6 is red in arm L.** The linear map $x_0\mapsto\lambda_t$ has rank 8 at $t=6$ and $t=7$, so its row space is invariant under the update from $t=6$ on. The law of $\lambda_t$ does not depend on $u_0,v_0$ at $t\le8$, and therefore at no deadline. With a label-independent carrier law, E holds at every $t$.

**Why K4 is red in arm N.** At $t\le1$ the record carries only $g=\lfloor(c_1+c_4+1)/2\rfloor$. The reference fixes the previous values $p_1$ or $p_4$, which reach site 0 only at $t=2$, past $t_R$. Since $g$ is symmetric in $c_1,c_4$, under any assignment of the four carrier bits the reference scores at most $9/16$, and no listed encoding exceeds $9/16$ at $t_R$. The plan's statement that reading both carriers attains $3/4$ does not hold on either layout at $t_R$.

## Computed facts without a verdict

With the controls red, these entries are not a test of the plan's prediction or of any outcome class. At every $t\le t_R$ in both arms, encodings with E and parity-different laws on $B(R,t)$ exist, and none exceeds $3/4$: the maximum is $3/4$ in arm L and $9/16$ in arm N. In both arms each such record is a post-processing of one parity-equal statistic, $\lambda_t$ in arm L and $g$ in arm N. Past $t_R$ the bound is exceeded by no encoding with E, in arm N through $t=3$ and in arm L at every $t$; arm N has no encoding with E at $t=4,5$.

## Scope

The plan stops here without revising the layout. A revised layout, deadline or list is a rejected variant under this plan and would need a new plan and owner decision. The list-wide maximum of $S_{\max}$ in arm N at $t=4,5$ is not computed. Every encoding fails E there, so the noncontextual bound does not constrain it. An exact computation would take 810,000 policy-tree evaluations of up to 16,384 and 262,144 leaves; if it is wanted, it belongs in CI under its own authorization (§A.40). The preserved controls $S\iff D\iff Q_{\rm fb}$, the classical model of the observer law, the restricted-menu score and the coherence control are not touched; the tap separation is recomputed. The preparations are supplied, not native. Nothing here sources a measurement, derives the Born rule, or bears on a classical substratum. The update and rounded rule are those of [Main](https://github.com/amaybaum/incompleteness/blob/02aa9b11/papers/Main.md#L296-L300) and [SM](https://github.com/amaybaum/incompleteness/blob/02aa9b11/papers/SM.md#L294).
