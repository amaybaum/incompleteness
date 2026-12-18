# Independent review · F1-G general register incompatibility, and the position of the OI–QM programme

**Reviewed object.** `amaybaum/incompleteness`, draft pull request #1985, commit `866a0ef45a2a75de0f292c4b7d380355a20848b1`, directory `verification/programmes/oi-qm/reconstruction/register-incompatibility-914/`.

| File | SHA-256 |
|---|---|
| `SCOPE.md` | `ce5628c9ff42cc7066f9377e8e83e00507f4cb227dfddd1ff6e2cd5f08913823` |
| `CONTACTS.md` | `a69ee4fc052b0c24356600b954b9dc01b26fc5105c3e17d28df18a39e0fe4e5b` |
| `RESULT.md` | `fdd9606f5793630a48a1e02db8371a48b87925a91cedb162024de395d94c2ef6` |
| `VERIFY.md` | `3123ccec885f942c84176c6dfea66e91f8744dfd4ad897db90485aee1028085a` |
| `RegisterIncompatibility.lean` | `26476cc14809cdf819ba63c2c019b6e3736509b6b03d770f2a0d7e79af81f947` |

**Authorization and method.** Owner authorization of 2026-12-18: independent analytical review, no blind requirement, 90-minute ceiling. Work began 2026-12-18T10:08:23Z; the text was fixed at 2026-12-18T10:23:02Z. Reading and hand derivation only. No Lean or Lake execution, no computation, no enumeration. Also read: the public review comment on #1985 (7836012119) and its axiom addendum (7835910204), the F1-A3 result note at `9757a99e4cbd8b550a11bcb03ddc303ac9a452c0`, the #1981 result note, the public planning notes on #914 and #1958, and `papers/Main.md` §3.3–§3.4 as it stands at `f8160907d9db2ac5ebcbd056a3bc16fb884b4d2d`.

**Prior involvement.** I wrote the two F1 design reviews and the F1-A review published in this directory. I took no part in the design, proof or internal review of F1-G.

**Labels.** Each conclusion is marked *established*, *conditional*, *conjectural*, *refuted* or *unresolved*. Its source is marked **[R]** reconstructed here by hand, **[P]** taken from the existing evidence, or **[N]** a new analytical observation that has had no second reader. Literature is marked *verified* (bibliographic record and abstract-level content checked during this review) or *recollection*.

***

## 1. Executive verdict

1. **The mathematics of F1-G is correct.** The exact threshold, both quantitative inequalities, the shear family, the nine-symbol optimum of 54/81 and the two controls all survive an independent hand derivation. *Established* [R], and kernel-certified for the state machine the Lean file defines [P].
2. **The result is a classical resource statement about one wiring.** The conflict exists because the supplied schedule makes the archive's late content the same quantity that masks the incoming signal, and because the controller that knows the old label is allowed only two translations. Change either and both duties succeed. The result note says this itself, and says it accurately. *Established* [R].
3. **The threshold measures how far the gate is from normalizing the control group.** $D_f$ is the set of translations that $f$ conjugates into translations. This is standard group theory and matches known constructions in symmetric cryptography. The mathematics is elementary and of a known kind; the packaging as a register-reuse theorem appears to be new. *Established* for the identification [N]; the novelty judgement is from recollection and four verified references, without a systematic search.
4. **F1-G does not bear on the quantum question.** It contains one positive probability distribution, commuting observables and no interference. Every bypass is an ordinary classical resource. It reaches L1 and L2, reaches L3 and L4 only inside the proved interface, and cannot reach L5 by any extension of the same kind. *Established* for the levels; the last clause is *conditional* on the argument of §4.3.
5. **The proposed successor should be changed.** The question "which physical constraints prevent an embedded apparatus from obtaining the assistance that restores successive observation?" presupposes that such constraints exist. The result already exhibits a reordered schedule with the same final deadline and the same symbol stock that restores both duties. The best positive outcome of that line is a space–time budget theorem, which is not a quantum restriction.
6. **Recommended next investigation.** Determine the interference order of embedded ports and the origin of quadratic detection (§8). It addresses the Feynman objective directly, has a sharp witness that separates classical, quantum and post-quantum composition, admits a clean Lean target, and can fail.

***

## 2. Claim-by-claim assessment of F1-G

Notation as in the result note: three $q$-state cells H, R, L over a finite abelian group $A$; old label $x$ among $N$; helpers of sizes $B$ at H and $E$ at R; a controller with tables $k,b,e,u$ of $x$ alone; fresh symbol $y$; gate $f$ a permutation. R receives $z=f(y+k(x))+u(x)$ with key $e(x)$, and H ends with $(b(x),k(x))$.

| # | Claim | Verdict | Basis |
|---|---|---|---|
| 1 | Each duty alone is always feasible | *Established* | [R]; `possible_H`, `possible_U` |
| 2 | Joint exact service implies $N\le B\,E\,\lvert D_f\rvert$ | *Established* | [R]; `pack_needs` |
| 3 | $N\le B\,E\,\lvert D_f\rvert$ implies joint exact service | *Conditional* on free loading of all four tables | [R]; `pack_from` |
| 4 | $D_f$ is a subgroup; a response class is a coset | *Established* | [R]; `Law.diff`, `shape_of_diff` |
| 5 | $s_J^2\le 1-\Delta(1-c)$ | *Established* under uniform product inputs | [R]; `Trial.joint`, `Contact.performance` |
| 6 | $\varepsilon_H+(2/\Delta)\,\varepsilon_U\ge 1-c$ | *Established* under the same inputs | [R]; `Trial.marginal` |
| 7 | Shear on $\mathbb F_p^2$: $\lvert D_f\rvert=p$, $r=p$, threshold $BE\ge p$ | *Established* | [R]; `Shear.only_vertical`, `Shear.sparse` |
| 8 | Nine symbols: optimum exactly 54/81, attained with continuous retention | *Established* | [R]; `Nine.original_bound`, `Nine.original_witness` |
| 9 | A three-state helper at either port restores 81/81 | *Established* | [R]; follows from `pack_from`; no nine-symbol instance in the file |
| 10 | One lagged slot removes the conflict for every permutation | *Established* | [R]; `lag_bypass` |
| 11 | Reordering the H–R exchange restores both duties at equal final deadline and stock, with moved contacts and parallel loading | *Established* | [R]; prose only |
| 12 | Two-point transposition: $\lvert D_f\rvert=1$ with error $2/q$ | *Established* | [R]; `Change.rarely_wrong`, `away_read` (pointwise) |
| 13 | Affine gates: no conflict | *Established* | [R]; `Change.affine` for identity transport |

**Directions and their assumptions (claims 2 and 3).** Necessity uses only that $f$ is onto, that the receiver's read depends on $(e,z)$ alone, that it must be right for every $y$, and that the tables depend on $x$ alone. It is an outer bound and holds for any controller, programmable or not. Sufficiency needs a controller able to load arbitrary tables, an injective code and an inverse of $f$. The two directions are separately witnessed in the kernel, as §A.34 requires.

**Reconstruction of necessity.** Fix a key $e$. If two labels $x,x'$ share it, exact receipt for every $y$ forces $f(y+k)+u=f(y+k')+u'$ for all $y$, so $k-k'\in D_f$. Retention at the cuts after the exchange needs $(b,k)$ injective. Hence $x\mapsto(b,e,k \bmod \text{coset representative})$ is injective.

**Tightness of the inequalities (claims 5 and 6).** The first bound is not tight in general. On the shear it gives $s_J^2\le 2/p-1/p^2$, which at $p=3$ is $s_J\le 0.745$ against the true $2/3$. The refined count gives $s_J^2\le s_J/p+(p-1)/p^2$, that is

$$
s_J\le\frac{1+\sqrt{4p-3}}{2p},
$$

which equals $2/3$ at $p=3$ and is attained there. For $p\ge5$ the attaining program still gives $2/p$, while the bound decays only as $p^{-1/2}$ (0.512 against 0.4 at $p=5$). The optimum for $p\ge5$ is *unresolved* [N]. The word "sharp" applies to nine symbols only; `Shear.sharp_lower` assumes all nonzero squares are equal, which holds only in $\mathbb F_3$.

**Exact against approximate (claim 12).** The exact threshold is governed by $\lvert D_f\rvert$ and the achievable rate by $r/q$, the largest agreement between responses in different classes. These two quantities can sit at opposite extremes. The exact prohibition is therefore not robust, and the robust invariant is the differential spectrum of the gate. *Established* [R]. The rate $2/q$ is certified pointwise, not as a counted theorem.

**Hidden assumptions.**

1. *The controller is an uncharged memory of $x$.* Its tables are a complete copy of the old label, alive through the offset cut. The conflict depends on denying that copy every action except one translation before the gate and one after. An old-controlled arbitrary permutation after the gate, $\sigma_x=(f\circ T_{k(x)})^{-1}$, gives both duties at once. The result note concedes this in one clause. It is the decisive modelling choice and enters through the definition of `Program`. *Established* [R].
2. *The schedule is installed, not derived.* R adds its content into the carrier and is then exchanged into H. Claim 11 shows that the opposite order costs nothing in stock or final deadline.
3. *Uniform product inputs* set the scale of claims 5–8. Private randomness cannot raise an average success rate; shared randomness between controller and reader is a helper and is counted as one. [R]

No circularity was found. The incompatibility is not assumed anywhere in the model; it follows from the definitions.

**A sharper statement that the same proof supports [N].** Let $P$ and $Q$ be the groups of operations the old-label controller may apply before and after the gate. The necessity argument gives

$$
N\le B\,E\,\lvert P\cap f^{-1}Qf\rvert ,
$$

and for translations $P=Q=T$ this is $\lvert D_f\rvert$, since $T_d\in f^{-1}Tf$ exactly when $f(t+d)-f(t)$ is constant. The conflict vanishes exactly when $f$ normalizes $T$, that is when $f$ lies in the holomorph $A\rtimes\mathrm{Aut}(A)$, the affine permutations. With $Q$ the full symmetric group the intersection is $P$ and no conflict remains. The abstract `room_necessary` already covers this form; the note does not state it. Requires a second reader.

***

## 3. Lean certification and semantic coverage

1. **Trust base.** One file, 1,844 lines, importing `Std` only. No `sorry`. 113 theorems: 111 axiom reports in the file and two more in the public addendum, all within `propext`, `Classical.choice`, `Quot.sound`. The file digest equals the one in `VERIFY.md`. I did not run the kernel and rely on the recorded replay for the fact that it accepts the file. [P]
2. **Do the definitions say what the prose says?** Yes. `Program` is four tables of $x$. `run` hard-codes the eight cuts. `Retain` demands one reader correct at every cut for every $(x,y)$. `Receive` demands one reader of $(e,z)$ at the due cut. `Pack` is an injection into $B\times E\times D_f$. In the counted part, readers return `Option` values, so invalid answers are covered, and a joint success means retention at every cut together with a correct receipt. I read lines 45–561 in full and every later theorem statement; I did not read the counting proofs line by line. [R]
3. **Non-vacuity.** The hypotheses of `conflict` and `performance` are instantiated by closed terms in `Nine.separate`, `Nine.original_bound` and `Change.rarely_wrong`. [R]
4. **What "all programs" means.** All four-table programs of the old label, and all functions of the stated local views. It does not include controllers that see $y$, controls other than translations, other contact orders, or extra cells. Each of these is a different `run`.
5. **Prose claims without a kernel counterpart.** The reordered schedule; the controller that knows $y$; the one-way fan-out comparison; the three-state helper row as a nine-symbol instance; the counted rate $2/q$; the remark on an infinite exterior; every physical reading. None of these is doubtful mathematically, and the note does not present them as certified.
6. **What the kernel cannot certify.** That any physical or OI-native apparatus is a `Program` running this `run`. The certified statements are implications inside the model.

**Proportion.** The kernel effort is sound but protects the part of the result that was least at risk. The arithmetic is short enough to check by hand in minutes. The open risk lies wholly in the definitions, which a kernel accepts as given.

***

## 4. Foundational significance and limitations

### 4.1 What was found

A receiver can undo a mask applied before a gate only for those masks that the gate turns into an allowed correction. If the archive is made to end up holding the mask, the archive wants many distinct masks and the receiver wants few. The count of masks both can tolerate is $\lvert D_f\rvert$.

### 4.2 Relation to known theory

| Known structure | Correspondence | Status of the reference |
|---|---|---|
| Single-permutation cipher with a key added before and after a public permutation (Even and Mansour, *J. Cryptology* 10 (1997) 151–161) | $z=f(y+k)+u$ is this construction over a group. The receiver is asked to decrypt without the key; the helper $e$ is a partial key. | *Verified* |
| Linear structures of a function | $D_f$ is the set of linear structures of $f$. | *Recollection* |
| Differential uniformity (Nyberg, EUROCRYPT '93, LNCS 765, 55–64) | $r$ is the differential uniformity of $f$; $\Delta=1-r/q$. | *Verified* |
| Planar, or perfect nonlinear, functions (Dembowski and Ostrom) | $s\mapsto s^2$ is planar; the Lean hypothesis is named `Planar`. | *Verified* through secondary sources |
| Normalizer of the regular representation | Conflict-free gates are exactly the holomorph. | Standard group theory |
| Tracking a Pauli mask through Clifford gates | A mask can be corrected after a gate exactly when the gate normalizes the mask group. The same statement, classically. | *Recollection* |
| Johnson-type pair counting | The proof of claim 5. | *Recollection* |
| Zero-error decoding with side information | Exact receipt at a common key. | *Recollection* |

*Conclusion.* F1-G restates, in the language of registers, the fact that a mask commutes through a gate only up to the gate's normalizer. The identification is *established* [N]. I am not aware of this exact register-reuse formulation in print; that is a statement of recollection, not of a search.

### 4.3 The hierarchy L1–L5

| Level | Reached? | Reason |
|---|---|---|
| L1 one program | Yes | `Nine.original_witness` |
| L2 all programs of one apparatus | Yes | `Nine.original_bound`, `Nine.separate` |
| L3 across sizes | Only inside the fixed schedule and control set | `pack_needs`, `pack_from` |
| L4 across laws | Memberwise for permutation gates in the same interface | $\lvert D_f\rvert$ and $r$ depend on $f$ |
| L5 from observational incompleteness alone | No | The note says so |

**Can L5 be reached by this route?** *Conditional* answer: no. The model itself begins by copying the old label into two cells, and the controller holds a third copy. Where a definite value can be copied into a blank, a pair of duties that are separately feasible can generally be made jointly feasible given enough blanks, time and wiring: copy the old label aside at first acquisition and then run the installation that serves the second duty. A restriction can then come only from a budget on those three, and a budget theorem is a statement of complexity. Observational incompleteness restricts what a part can read of the whole. It does not fix the order of contacts or forbid a spare cell. The condition is that copying into calibrated blanks stays available in the apparatus class; every F1 installation so far satisfies it.

### 4.4 Can the restriction be defeated?

Yes, by each of the following, all checked by hand: a lagged slot; a helper of size $\lvert A\rvert/\lvert D_f\rvert$ at either port; exchanging H and R before the shift; a controller that sees $y$; an old-controlled general permutation after the gate; a second carrier line; an affine gate. The reordered exchange is the most telling because it adds no cell, no symbol and no later deadline; it moves contacts and loads two disjoint cells in parallel.

***

## 5. Uncertainty and noncommutativity

1. **The marginal inequality is not an uncertainty relation of the Robertson kind.** Robertson bounds the spreads of two observables in every state, with no apparatus in the statement. Claim 6 bounds the error rates of two tasks for one wiring under uniform inputs. In every run both $x$ and $y$ are definite. *Established* [R].
2. **It is closer to a joint-task or information–disturbance trade-off**, and differs from the quantum ones in the essential respect: adding apparatus removes it. No added apparatus measures two sharp noncommuting quantum observables jointly. *Established* for F1-G; the quantum half is textbook *recollection*.
3. **Noncommuting operations are present; noncommuting observables are not.** $D_f$ records the failure of $f$ to commute with translations up to a translation. Permutations fail to commute throughout classical mechanics. The observables of the model are functions on one state space and commute. *Established*.
4. **The known classical precursor of the commutator is different.** In reversible dynamics a copying contact moves the target by the source and moves the conjugate variable of the source by the conjugate variable of the target. That alone restricts nothing, because the probe can be prepared sharp in both. Adding a limit on what can be known about the probe yields uncertainty relations and a large part of quantum phenomenology, but the resulting theory is noncontextual: Bartlett, Rudolph and Spekkens, *Phys. Rev. A* 86 (2012) 012103 (*verified*) reconstruct exactly the Gaussian subtheory this way and no more. *Conditional*: if the F1 line derives such a knowledge limit from embedding, its ceiling is a theory of that restricted kind.
5. **The corpus already states where the ceiling is.** `papers/Main.md` §3.3 proves that causal-local installations with setting-independent ensembles are local hidden-variable models with $\lvert S_{\rm CHSH}\rvert\le2$, and §3.4 notes that reproducing a Kochen–Specker family requires contextual value assignment. F1 installations are built from causal-local contacts with independent late inputs. *Conditional* on that membership, which appears to hold by construction and should be proved once: no F1 installation of the present kind reproduces Bell-violating correlations, whatever resource restriction is added, and a restriction that classical local models satisfy cannot be what distinguishes quantum mechanics.

***

## 6. Feynman histories and classical emergence

1. **F1-G has no connection to amplitude composition.** One positive measure on histories describes every run. *Established*.
2. **#1981, read with care, points the other way.** Its obstruction is to one coherent description: no single pair of path-controlled isometries reproduces the two-contact table when the impulse sign is available. Ordinary positive trajectories carrying both fields reproduce everything. The table therefore constrains a quantum-style ansatz and not a classical account. Its fringe comes from a supplied port response $d_y=(1+y\cos(\phi+\Delta))/2$. The origin of that response is the open physical question. *Established* [P], interpretation [N].
3. **What is and is not classical in Feynman's rule [N].** Let each history carry a label in an abelian group $G$, with $\mu$ the measure of labels. Then:
   - exclusive alternatives add: $\mu=\sum_i w_i\,p_i$;
   - independent successive segments multiply: labels add, measures convolve, and every character value $\hat p(\chi)$ multiplies.

   Both rules hold in ordinary probability. The complex numbers $\hat p_i(\chi)$ already obey "sum over alternatives, product over segments". The single nonclassical ingredient is that a detection probability is quadratic in $\mu$ where probability theory makes it linear. *Established* as mathematics; its use as a framing is *conjectural*.
4. **A lemma on finite carriers [N].** Suppose route contributions are elements of a finite abelian group, a closed route contributes zero, and the port statistic is a real function $g$ of their sum. Write $I_2(a,b)=g(a+b)-g(a)-g(b)+g(0)$. The three-route sum rule for all contributions says exactly that $I_2$ is additive in each argument. Every element has finite order $n$, so $n\,I_2(a,b)=I_2(na,b)=0$. Hence the absence of third-order interference forces the absence of second-order interference. Quantum composition, with $I_2\ne0$ and $I_3=0$, cannot arise run by run from additive finite carriers; it can arise only at the level of measures. *Established* by this proof; unreviewed.
5. **A classical statistic that is exactly quadratic [N].** Take two independent carriers, each with label measure $\mu_S=\sum_{i\in S}w_ip_i$ over the open routes $S$, and a port that fires with probability $\tfrac12(1\pm\mathrm{Re}\,\chi(g-g'))$ on the pair of labels. Then

   $$
   P_S(\pm)=\tfrac12\Big[\big(\textstyle\sum_{i\in S}w_i\big)^2\pm\big\lvert\textstyle\sum_{i\in S}w_i\,\hat p_i(\chi)\big\rvert^2\Big].
   $$

   The port difference is a squared modulus of summed complex amplitudes that multiply along segments. $I_3=0$ and $I_2\ne0$. This is a pair correlator and is wholly classical. It shows that second-order composition is cheap, and that the quantum peculiarity is narrower than usually stated: single records behave as pair correlators with no background term. *Established* as a calculation; as a physical proposal for OI it is *conjectural* and no premise is proposed for adoption.
6. **Classical emergence.** In this framing, ordinary probabilities suffice exactly when the port statistic is linear in $\mu$, for instance when a retained record makes one carrier's label known. F1's work on when a record is acquired and retained would connect to the Feynman question at this point and, so far as I can see, only at this point. *Conjectural*.

Sorkin's hierarchy of sum rules (gr-qc/9401003, *verified*) is the natural yardstick: level 1 is classical, level 2 contains quantum mechanics, and a violation of the third-order rule is post-quantum.

***

## 7. Assessment of the proposed successor programme

| Proposal | Assessment |
|---|---|
| P1 physical resource restrictions | The risk is selection on the outcome: restrictions are added until the desired conflict survives. Proceed only if one candidate restriction is named in advance, with an independent physical reason and a test it can fail. "No such restriction" must be preregistered as a full result. |
| P2 adversarial bypass investigation | Largely answered by the result: the reordered exchange restores both duties at equal final deadline and stock. A wider search will add bypasses and decide nothing new. |
| P3 general quantitative measurement theorem | The general form exists (`room_necessary`, `room_sufficient`, and the normalizer form of §2). Further generality yields more classical resource theory. It does not move the quantum objective unless tied to §8. |

**Is the programme progressing toward a physical explanation of quantum mechanics?** F1-A through F1-G are sound and carefully scoped, and they answer a real question about classical register reuse. They have not moved toward noncommuting observables, contextuality, Bell-type correlations or amplitude composition, and §4.3 and §5.5 give reasons why the same method will not. *Established* for the record to date; *conditional* for the forecast.

**The strongest obstacle** is stated in the corpus itself. By `papers/Main.md` (abstract and §3.4), every finite stochastic law has a finite reversible realization. OI therefore represents the quantum set and also laws outside it. A derivation of quantum mechanics must supply a condition, specified independently of the result, that selects quantum composition among realizable laws. No restriction of the F1-G kind can do this, because classical noncontextual models satisfy all of them.

**Recommendation.** Preserve #1984 and #1985 as they stand. Close the register-incompatibility line there. Redirect the next principal unit as in §8.

***

## 8. Independent research recommendation

### 8.1 Primary · Interference order of embedded ports and the origin of quadratic detection

| Field | Content |
|---|---|
| Central question | For an embedded port in the OI contact class, with routes that an independent setting opens or closes, what is the order of the port statistic in Sorkin's hierarchy, and what physical feature of the port fixes it? |
| Strongest plausible theorem | (a) *Characterization.* A port statistic that depends on the routes through their summed measure has $I_3=0$ for all route families exactly when it is a polynomial of degree at most two in that measure. Where its second-order kernel is translation-invariant and positive semidefinite, it is a positive combination of squared moduli of character amplitudes. (b) *Run-level exclusion.* The lemma of §6.4. (c) *Realization* (conjectural). A port statistic of degree two with nonzero $I_2$ arises exactly when the port event depends on two conditionally independent carriers. |
| Existing results | #1981's table and its supplied port response; the two non-interacting parity sectors and the two time layers of the second-order rule, both recorded in the F1 design reviews; `papers/Main.md` §3.1–§3.4. |
| Missing physical assumptions | What makes one recorded event a function of two carriers; why no background term appears; independence of the two carriers; which group the labels live in. Each would be a named hypothesis under §A.29 and none is assumed here. |
| Strongest competing explanation | Second-order statistics are generic for pair correlators in classical wave and particle physics, so (c) would explain the algebra and not the absence of background. Schrödinger's bridge construction also yields a density that is a product of a forward and a backward factor, without interference (*recollection*). |
| Strongest objection | Order two does not select quantum mechanics: it leaves the state space and the Born normalization open, and a classical pair correlator already has it. |
| Smallest decisive comparison | One three-route installation, analysed by hand, with three ports: a single-sector additive port, a two-sector coincidence port, and a nonlinear single-sector control. Compute $I_2$ and $I_3$ symbolically for each. |
| Positive criterion | A port specified before the calculation, by a rule that does not mention interference, has $I_3=0$ and $I_2\ne0$ for all route measures. |
| Negative criterion | Every natively specified port is of order one or has $I_3\ne0$. Then quantum composition is not selected by embedded additive carriers, and that route is closed and recorded with the same care. |
| Lean target | Part (a): vanishing third difference at the origin is equivalent to a biadditive second difference, with the torsion corollary. Pure algebra over a commutative group; Mathlib's quadratic-map and polarization material should carry most of it. |
| Expected value | High in either direction. It replaces "why amplitudes" by one checkable property of a port, and tells F1 which property of a record matters. |
| Resource ceiling | Design and one independent design review; then a hand analysis of a few pages and one Lean file of the order of two hundred lines. No enumeration is needed. |

### 8.2 Complementary A · Membership of the F1 class in the corpus's own exclusions

State and prove once that every F1 installation satisfies the hypotheses of `papers/Main.md` §3.3, and record the consequence: its statistics are Bell-local. This turns §5.5 from *conditional* to *established* at the cost of a page, and gives every later F1 unit a fixed control: before a result is read as bearing on quantum mechanics, exhibit that no classical model with the same access reproduces it.

### 8.3 Complementary B · Hidden memory as the bridge from registers to contextuality

Classical simulation of sequential contextual statistics has a memory cost: for the Peres–Mermin square a three-state automaton is reported as memory-optimal by Kleinmann, Gühne, Portillo, Larsson and Cabello, *New J. Phys.* 13 (2011) 113011 (*verified* at the level of the record and summary; the lower-bound proof was not read). F1's register accounting is the right tool to ask whether the hidden predictive memory that `papers/Main.md` requires under C4 supplies that cost natively, and at what stock. This would connect the measurement theory to noncommutativity. Its limit should be stated in advance: it tests representation and not selection, so by itself it cannot show why the quantum bound is not exceeded.

***

## 9. Methodological recommendations

1. **Add a classical-explanation control to every unit.** A result is read as bearing on quantum mechanics only if a stated witness (a Bell or noncontextuality inequality, or the third-order sum rule) separates it from classical models with the same access.
2. **Distinguish budget-relative from budget-independent restrictions** in the level ladder. A restriction removed by a spare cell or a reordered contact is the former, whatever its generality across sizes and laws.
3. **Run the literature step before the proof step** (audit Step 4). The form of the F1-G threshold is predictable from the cryptographic literature on linear structures.
4. **Apply §A.41 to formalization.** Certify statements whose proof is at risk. Where the risk is in the model, spend the effort on an adversarial review of the definitions and on a table that maps each prose claim to a theorem or to "prose only".
5. **Preregister the null.** A unit that asks which constraint enforces a restriction should name "none" as an outcome with equal standing.
6. **State, for each unit, which open question of `papers/Main.md` it bears on**: the common representation of coherent interventions, or the source of ontic parameter dependence. A unit that bears on neither is housekeeping for the quantum objective under §A.47.

***

## 10. Limitations and unresolved questions

**Limitations of this review.**

- No kernel run. The claim that the file compiles rests on the recorded replay.
- Counting proofs were checked by independent derivation of their statements, not line by line.
- Four references were verified at the level of the bibliographic record and abstract; one more through secondary sources; the rest are recollection. No systematic novelty search was made.
- `papers/Main.md` was read at `f8160907d9db2ac5ebcbd056a3bc16fb884b4d2d`; later changes on `main` were not checked. The companion papers and the signed internal report were not read.
- The observations marked [N] in §2, §4.2, §6 and §8 have had no second reader. They are offered for review and adopt no premise.

**Unresolved.**

1. The optimal joint rate on the shear for $p\ge5$.
2. Whether any independently motivated physical condition forbids the reordered exchange.
3. Whether the F1 class provably satisfies the hypotheses of `papers/Main.md` §3.3.
4. What makes a recorded event quadratic in the history measure, and why without background.
5. What selects the quantum set among the laws OI can realize.
