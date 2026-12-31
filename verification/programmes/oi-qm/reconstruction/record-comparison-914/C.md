# C. When a calibrated marker predicts a later path

**Goal link (§A.47).** For #914, #1723, #1958 and #1973 M1–M3, distinguish identifying a single-arm preparation from predicting a direct result on a balanced coherent input. For #1994 the issue is whether the observed joint laws justify using the first quantity in a bound on unsorted visibility.

## Inputs and event convention

A finite transcript $r$ is available before an independent late choice between direct read and recombination. Pool all occurrences of the same observable label before taking absolute differences. `Alphabet` lists each label once. `Direct` has two cells per label. Keep a failure to deliver and physical absence distinct whenever the reader can distinguish them. Each table is normalized per attempt.

Use joint marker and direct-read tables $P,Q$ on the two single-arm preparations and $B$ on a balanced coherent input. Let $a,b$ be the marker marginals of $P,Q$ respectively, $J=(P+Q)/2$, and $T_{r,+}=a_r/2$, $T_{r,-}=b_r/2$. The latter is the table tagging the **input** under fair calibration. Let
$$
D=\tfrac12\sum_r|a_r-b_r|,\quad e=\tfrac12\sum_r(P_{r,-}+Q_{r,+}),\quad
\delta=\mathrm{TV}(B,J),\quad K=\sum_r|B_{r,+}-B_{r,-}|.
$$
Joint TV is half the sum of absolute differences over both cells of every marker. These definitions use the actual direct experiment. No exclusive path prior on the coherent launch is required.

## Decoder and transfer

**Conditional result.** The strongest prediction advantage on $B$ is $K$. The calibration decoder $f$ chosen from $a,b$ before seeing $B$ satisfies
$$
1+D-2(e+\delta)\le 2\Pr_B(f(r)=t)\le1+K,
\qquad |D-K|\le2(e+\delta).
$$
The two optimum decoders may differ.

* `Direct.optimal` chooses the larger cell per row, with plus on ties. Summing the row maxima gives success $(1+K)/2$ on $B$ and $(1+D)/2$ on $T$. The latter follows from `tagged_value`.
* `Direct.transport` bounds the difference in success for a fixed decoder by joint TV. Twice the row difference of winning cells is at most the sum of absolute cell differences plus the row mass difference. The latter differences sum to zero.
* `calibration_cost` gives $\mathrm{TV}(J,T)\le e$. The plus cell changes by $(Q_{r,+}-P_{r,-})/2$, the minus cell by its negative. Triangle inequality gives $\mathrm{TV}(B,T)\le e+\delta$. Carry the optimum on $T$ to $B$ for the first bound (`frozen`). Carry the optimum on $B$ back to $T$ for the reverse bound (`transfer`).
* `fill_normal` and `fill_cost` treat a specified mathematical fill of invalid direct results. At marker $r$ split the missing mass equally between plus and minus. The marker marginal is preserved including that missing mass. On the two single-arm preparations with failure masses $F,G$, the mean error rises by $(F+G)/4$ above the raw valid wrong-answer mass averaged across arms. Compute $\delta$ on the resulting tables. Keep the original failures as failures for physical service. If the filled law lacks the matched readout below, the visibility conclusion does not apply. Deleting failures and renormalizing would change the inputs.

## Common two-mode readout

Set $w_r=B_{r,+}+B_{r,-}$ and $w_r z_r=B_{r,+}-B_{r,-}$. A zero row has both cells zero and permits the coordinate triple $(0,0,0)$ (`Direct.condition`). On each occupied row require the direct and scan coordinates to refer to the same conditional ensemble. For a single pair of complex modes $a',b'$ represented by four real quadratures, set
$$
N=|a'|^2+|b'|^2>0,\quad Nz=|a'|^2-|b'|^2,\quad N(x+iy)=2\overline{a'}b'.
$$
`Modes.identity` expands the squares before normalization. Dividing gives $z^2+x^2+y^2=1$. For bounded admissible mixtures, normalize each pair before averaging. The variance identity in `Integral.twoMode` yields $z_r^2+x_r^2+y_r^2\le1$. The latter ball condition suffices independently of this particular construction. Positivity of two separate detectors alone would even permit a constant direct plus with a full fringe.

Use a common phase reference and scan law $(1+c x_r-s y_r)/2$ for a plus port at $c^2+s^2=1$. The weights, normalization, holding and marker must remain the same throughout. `row_fringe` checks the two port probabilities. `Direct.harmonic` sums them over the marker. With $X=\sum w_rx_r$, $Y=\sum w_ry_r$, put $V^2=X^2+Y^2$, $V\ge0$. `Direct.fringe` proves extrema $(1\pm V)/2$ over the unit circle, including $V=0$. Their difference divided by their sum equals $V$. Existence of the nonnegative square root and a scan covering the circle are part of the real interpretation.

## Two bounds and their scope

Taking variances with weights $w$, `Direct.decompose` gives
$$
1-K^2-V^2=\sum_r w_r(1-z_r^2-x_r^2-y_r^2)
 +\operatorname{Var}(|z|)+\operatorname{Var}(x)+\operatorname{Var}(y).
$$
Every term is nonnegative. The decoder estimate therefore implies
$$
K^2+V^2\le1,\qquad [D-2(e+\delta)]_+^2+V^2\le1.
$$
`Direct.disk` and `robust_disk` use the squared unsorted coefficient. Exact direct transfer $B=T$ suffices for $K=D$ and $D^2+V^2\le1$ (`exact_transfer`, `tagged_disk`). This comparison neither requires equal recombination laws across preparations nor establishes necessity of the cell identities.

The detector calibration, timing, delivery, coherent holding and joint input ensembles are hypotheses. A nonlinear detector, changed reference, additional timing record, active phase correction or unequal losses require checking them again. Sorting already measured ports by marker conditions on a subgroup and does not define the unsorted visibility. This calculation offers no empirical error estimates, apparatus construction or physical principle selecting the readout law.

## Kernel check

Use the distribution, clean directory and commands in [A](A.md#kernel-check). Add the following sources from the same revision and continue there.

```sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Marker.olean Marker.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Transfer.olean Transfer.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Quadratures.olean Quadratures.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Fringe.olean Fringe.lean
```

| File | Source SHA-256 | Combined output SHA-256 |
|---|---|---|
| [Marker](Marker.lean) | `0a38b6eebc75fffc1df47e7cb7f780aa87207d9b2acc6fb58f3e03a3cde17676` | `55ee0e1c441e4ff0f2ae1b084464a59bd16c6dd637b018203e80856d11feabcc` |
| [Transfer](Transfer.lean) | `7503182632aa895777c002ca0602da48cbbda8bfe4951032087df90740168009` | `27aef35789ed5712b603a2f8bd514d96ceff2ec2d48d908214dfe89481ecee6c` |
| [Quadratures](Quadratures.lean) | `f4fc2347526559ca2e7be46b889fffb61730ed0289f5e129649fcf71c1556804` | `388b9de141155eed60ee8829af875974e2a3415127cd344adbf35ce7a34c35af` |
| [Fringe](Fringe.lean) | `50ad83bc14940bcf2390b4e3db5e6e324dbe85efda2edadd0637b84d638bc43a` | `06e274e5475c37c7081c0e4121c788c175f4ac1aee2f19e471f29a5ccc866e6f` |

Each final command exited with status 0. The `#print axioms` commands name the principal declarations.
The reports list exactly `propext`, `Classical.choice` and `Quot.sound` for `Records.Direct.optimal`, `Records.Direct.zero_row`, `Records.jointTV_triangle`, `Records.Direct.transport`, `Records.calibrations`, `Records.tagged_value`, `Records.exact_transfer`, `Records.calibration_cost`, `Records.tagged_distance`, `Records.frozen`, `Records.transfer`, `Records.fill_normal`, `Records.fill_cost`, `Records.Modes.identity`, `Records.Modes.normalize`, `Records.Integral.variance`, `Records.Integral.slack`, `Records.Integral.mixture`, `Records.Integral.twoMode`, `Records.Integral.finite`, `Records.Direct.prediction`, `Records.Direct.decompose`, `Records.Direct.disk`, `Records.Direct.condition`, `Records.Direct.harmonic`, `Records.Direct.fringe`, `Records.row_fringe`, `Records.robust_disk`, `Records.tagged_disk`.

These are local checks of the displayed implications. Independent review and clean replay are separate checks.
