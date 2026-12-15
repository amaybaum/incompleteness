# First loss of a read under repeated regional projection

**Goal link (§A.47).** For [F1][f1], could mixing suppress a fresh mark before an embedded observer uses it? Apply the [registered test](SCOPE.md) to the *same* update, law, read, projection and processing interval for each claim. [Main §4.6][main] makes effective mixing a physical hypothesis. Its setup mentions a gap and its argument uses decay of correlations. We test a quantitative, uniform reading of decay and keep track of what a narrower correlation claim could show.

## 1. What the projection loses

Take a measurable deterministic update $T$ preserving a probability $\mu$. Write $U f=f\circ T$, $P=\mathbb E_\mu[\,\cdot\mid\mathcal A]$ for one fixed regional sigma algebra and $K=PUP$. Work on the centred regional space $\mathcal H_0=L^2_0(\mathcal A,\mu)$. Invariance gives $\lVert Ug\rVert_2=\lVert g\rVert_2$ and preserves the mean. Conditional expectation is an orthogonal projection that also preserves the mean. Thus $K$ contracts $\mathcal H_0$ into itself, as in [P8-M][p8]. These facts require no inverse.

Fix a unit read $f\in\mathcal H_0$. For $j\ge 1$ define $d_j=(I-P)U K^{j-1}f$ and $\ell_j=\lVert d_j\rVert_2^2$. Decompose $U K^{j-1}f=K^jf+d_j$ orthogonally. Isometry gives $\ell_j=\lVert K^{j-1} f\rVert_2^2-\lVert K^j f\rVert_2^2$. Summing gives the exact balance

$$
\lVert K^n f\rVert_2^2=1-\sum_{j=1}^n\ell_j .
$$

Let $m$ be the first $j\ge1$ for which $U^j f$ has no $\mathcal A$-measurable version, or infinity if none. Then $m$ is exactly the first strictly positive loss. Indeed, as long as each $U^j f$ is measurable in the region, induction gives $K^jf=P U^j f=U^j f$ and $d_j=0$. Conversely, if the norm at $n$ is one, all losses through $n$ vanish. Each update then gives $K^j f=U K^{j-1}f=U^j f$ in the region. For finite $m$ the preceding equalities imply

$$
K^m f=P U^m P f,\qquad
\ell_m=\lVert (I-P)U^m f\rVert_2^2>0 .
$$

Thus the norm stays strictly below one thereafter. The exact pullback always has norm one. For the endpoint $E_n=P U^n P$ one gets, by iterating the decomposition and projecting,

$$
E_n f-K^n f=\sum_{j=1}^{n-1}P U^{n-j}d_j .
$$

Discarded components can return to the region. Endpoint agreement at the first loss supplies no general agreement at later times. The [history controls][hist] also give an example with agreement at every positive lag and a conditional next-read gap of $1/3$.

### Which fields suffice?

Start with the fields $S_0$ needed to evaluate the read, including any selector of its site. For each field $i$ let $N(i)$ contain all old fields needed to compute its next value. Include the fields that set controls, activation, timing or choice of input whenever the rule uses them. Put $S_{j+1}=\bigcup_{i\in S_j}N(i)$. Agreement on $S_{j+1}$ gives agreement one tick later on $S_j$. By induction agreement on $S_j$ determines the read after $j$ ticks. This uses the direction of [RegionTower's dependence result][cone]. For finite input alphabets and finite sets of inputs this gives measurable dependence directly.

If the projection reveals the fields in $\bigcup_{j=0}^{n} S_j$, all the pullbacks through $n$ are measurable, so $m>n$. Use the union because successive sets need not be nested. This is a sufficient test. Omitting a field can leave the read unchanged, or the law can make that field predictable from others. The sharp test is measurability modulo $\mu$ above. A forward influence region from a partition need not contain the backward inputs of a read there. Even inclusion of the relevant sites leaves open which fields at those sites the projection reveals.

## 2. What the rate must accomplish

Specify the region and law, the first claimed tick $n_0\ge1$, the last claimed tick if finite, $\Delta t,\tau,C>0$ and $\eta\ge0$. At each claimed tick the test is

$$
\lVert K^n\rVert_{\mathcal H_0\to\mathcal H_0}
\le b_n=C\exp(-n\Delta t/\tau)+\eta .
$$

By the balance this holds exactly when every centred unit read loses at least $\max(0,1-b_n^2)$ in cumulative squared norm. One read with $m>n$ defeats any $b_n<1$. Early first loss for one read leaves its size and the other modes to check. For $\eta<1/4$ the earliest bound at most $1/4$ is at

$$
n_*=\max\left\{n_0,\left\lceil
\frac{\tau}{\Delta t}\log\frac{C}{1/4-\eta}
\right\rceil\right\}
$$

provided that tick is in scope. For $\eta\ge1/4$ there is no finite crossing. A crossing requires $m\le n_*$ for every unit read if the estimate is true, with loss at least $15/16$ by then. The inequality must also hold at earlier claimed ticks.

For the nine-tick diagnostic set $n_0=1$, $\tau=\Delta t/\log 2$, $\eta=0$. Require the bound to reach a quarter by tick three. With $C=1$ the first bound is $1/2$, the crossing is at tick two and the bound at nine is $1/512$. With $C=2^{18}$ the bound at nine is $512$, at 18 it is one and the extrapolated crossing is at 20, outside the processing interval. A large prefactor can make the estimate true while missing this deadline. The quarter and three ticks are sensitivity choices. They set no physical record threshold.

## 3. Translating bits with matched controls

For integer $H\ge3$ take $L=4H+1$ sites modulo $L$, independent fair bits and $(Tx)_i=x_{i+1}$. This permutation preserves the product law. Write $f_i=(-1)^{x_i}$. A bit at zero travels to $-1,-2,\ldots$, while $U^j f_0=f_j$ reads the input at $+j$. For example the forward set $[-H,0]$ from zero misses input $+1$.

### Full block

Observe all bits in $R=[-H,H]$ with $d=2H+1$. From a known block $y$, the next block has exactly two possible values

$$
(y_{-H+1},\ldots,y_H,0),\qquad (y_{-H+1},\ldots,y_H,1)
$$

each with probability $1/2$. The dropped bit is at the left. The input at $H+1$ is independent of the block. The iterated row after $n$ steps retains the last $\max(d-n,0)$ original bits in order and appends $\min(n,d)$ fresh fair bits. This follows by applying the same row at each step.

For the exact endpoint, position $i$ instead reads $i+n$ modulo $L$. Its value is known if that source is in $R$, and all remaining inputs are distinct independent fair bits. Up to $2H$ steps the new inputs have not wrapped back into $R$, so $E_n=K^n$ there. At $2H+1$ the last position reads the original $-H$ while the iterated row is uniform. In fact every translate of $R$ intersects $R$, since $2d>L$. Some one-bit read thus has endpoint norm one at each lag. Contraction gives centred operator norm one for $E_n$ at every lag.

For a subset $A\subseteq R$ let $f_A=\prod_{i\in A} f_i$. These products are orthonormal by independence and there are $2^d$ of them, the dimension of the block space. The empty product is constant. For nonempty $A$ the one-step compression shifts the set by one, killing the product if the rightmost input exits the block. Thus $K^n f_A=f_{A+n}$ while $\max A+n\le H$, and it stays zero once that test fails. On the centred space $K$ is nilpotent with index $2H+1$ since $f_{-H}$ survives through $2H$. Its spectrum is $\{0\}$, yet its power norm is one through $2H$ and zero thereafter. The full regional space adds eigenvalue one on constants.

The central read has $m=H+1$ and the boundary read $f_H$ has $m=1$. Each loses its entire norm at that tick. The table compares the two **on the same block**. Entries $f_i$ are functions of the initial block, and $0$ is the zero function.

| Lag $n$ | $K^n f_0$ | $E_n f_0$ | $K^n f_H$ | $E_n f_H$ | Centred power norm of $K^n$ |
|---|---|---|---|---|---|
| $H$ | $f_H$ | $f_H$ | $0$ | $0$ | 1 |
| $H+1$ | $0$ | $0$ | $0$ | $0$ | 1 |
| $2H+1$ | $0$ | $0$ | $0$ | $f_{-H}$ | 0 |
| $4H+1$ | $0$ | $f_0$ | $0$ | $f_H$ | 0 |

### Single bit, correlations and rate

Keep the central read and reveal only bit zero. The two transition rows are both $(1/2,1/2)$. The centred space is spanned by $f_0$, so $m=1$, the spectrum there is $\{0\}$ and every positive power has norm zero. At the four tabulated lags $E_n f_0$ is respectively $0,0,0,f_0$. This gives genuine uniform decay of the iterated description on this projection.

For either block read and the single-bit control, the exact autocorrelation $\langle f_i,U^n f_i\rangle$ equals one for multiples of $L$ and zero otherwise, by independence. The endpoint autocorrelation is the same by orthogonality of $P$. The iterated autocorrelation is zero at every positive lag, including the return. Even at lag $H$ this misses the unit cross-correlation $\langle f_H,K^H f_0\rangle$ on the block. The full update has $U^L=I$ with no earlier common return, since it cycles the $L$ independent one-bit functions. Its centred spectrum consists of all $L$th roots of unity by that cycle and the identity $U^L=I$.

At $H=9$ the four lags are $9,10,19,37$. The single-bit projection passes the $C=1$ bound and deadline. The block fails the bound already at tick one, even though one boundary read is lost immediately. Its first actual power norm at most $1/4$ occurs at tick 19. With $C=2^{18}$ both projections satisfy the estimate for every positive tick. Neither gets the required early guarantee from this estimate alone.

More generally, for this family with $b_n=C2^{-n}$ from tick one, testing $n=2H$ forces $C\ge 2^{2H}$ on the block. Equality suffices because the power vanishes next. Even restricting the test to $1\le n\le H$ forces $C\ge 2^H$. Hence no finite prefactor independent of $H$ suffices here. The conclusion depends on the rate, error, onset and family of regions.

## 4. Rounded recorder at delay 22

Here $B=(13,3,0)$ means the bridge site. The [existing recorder][rec] supplies the rule and arranged histories. We first test the bridge on a specified invariant law, then check what is used in the [actual relay][use].

### The stationary comparison

Take a periodic cube of side 512, with phase pair $(v,u)=(u_{t-1},u_t)$ at a cut. Each slot at each site is a centred residue modulo $Q=65536$. Use the uniform law on all such phase pairs. With $\rho$ denoting centred reduction and $G(s)=\lfloor(1+s)/3\rfloor$, the update is

$$
T(v,u)=(u,w),\qquad
w_i=\rho\left(G\left(\sum_{j\sim i}u_j\right)-v_i\right)
$$

where $j\sim i$ ranges over the six face neighbours. Given $(u,w)$ the same formula with $w_i$ in place of $v_i$ recovers $v_i$ by subtraction modulo $Q$. Thus the update is a permutation and preserves the uniform product law. In particular the current bridge indicator $X=\mathbf 1_{\{u_B=1\}}$ has mean $p=1/Q$ and the same centred unit read

$$
f_B=(X-p)/\sqrt{p(1-p)}
$$

can be used in both projections.

**Both slots throughout the radius-nine ball.** The next older slot needs the local current. The next current needs the local older slot and neighbouring currents. Induction puts the union of backward inputs through tick nine inside the two slots at all sites of face distance at most nine from $B$. In coordinates $[-256,255]^3$ this ball misses every periodic seam. The site and rule are fixed. The arranged controls below act through initial fields, with no new external setting during the nine ticks.

Thus $K^j f_B=U^j f_B=E_j f_B$ for $1\le j\le9$, so $m>9$. This one mode and contraction force the full centred power norm to be exactly one at every such tick. The $C=1$ estimate fails at tick one. Any uniform estimate below one within the window fails. The $C=2^{18}$ inequality holds trivially **in this window** and misses the deadline. No longer-time estimate on this ball is inferred.

**Only the current indicator.** Conditional on all currents $u$, the old value $v_B$ is independent uniform. Subtracting it makes $w_B$ uniform for every fixed neighbour sum. Thus the two rows for $X$ are both $(1-p,p)$, so $K f_B=0$ and $m=1$. This exhausts the centred space of the indicator. Every positive power has norm zero there, meeting the $C=1$ estimate and deadline. The larger prefactor still misses the prescribed crossing. The compression has discarded the old slot and neighbouring inputs. Iterating these rows averages afresh, while on a single microscopic history those inputs evolve with the record.

### What the arranged starts supply

Use the existing stock at delay $22$ with writer active. At cut zero the two initial slices $-1,0$ require two phased lines of 201 sites each, two seeds, a signed target $O=(9,3,0)$ and the specified blank surroundings. Specifically the lines lie at $(x,0,0)$ for $|x|\le100$ and $(13,5,z)$ for $|z+22|\le100$, with seeds at $(0,2,0)$ and $(13,3,-22)$. The nonblank inputs lie within $[-100,100]\times[0,5]\times[-122,78]$. Even enlarging this box by 26 sites in every direction through cut 25 leaves it strictly inside the chosen cube. Zero surroundings stay zero outside the expanding influence set. There is no return through a periodic boundary in the comparison.

At cut zero each matched pair of signs has identical complement of the target and a blank holder. Write $s=\pm1$ for the sign, $q=\mathbf 1_{\{s=-1\}}$, $b=\pm1$ for polarity, and $r=1$ for an active reader. Inactivity $r=0$ reverses the reader seed with its line still present. Put $h=q r\mathbf 1_{\{b=+1\}}$.

For clarity, the [stock ledger][rec] uses $c(k)=(-1)^{k/2}$ for even $k$ and zero for odd $k$. On the initial slices the two line currents are $c(t-x)$ and $b c(t-z-22)$, the two seed currents are $c(t)$ and $(2r-1)b c(t)$, and the target has current $s c(t)$. Other initial sites are blank. The following checks reuse the ledger up to contact.

1. At tick 14 the marked row at $(12,2,0)$ supplies $q$ and the first row at $(13,1,0)$ supplies one to $M=(13,2,0)$. The old holder slot is blank. The current at 15 is $G(q+1)=q$. Through the encounter the axial inputs at $M$ cancel and the remaining drive rounds to zero. The pair therefore cycles through $(0,q),(q,0),(0,-q),(-q,0)$ from 15, returning to $(0,q)$ at 19 and 23. Its support distinguishes the signs continuously, including the even ticks when the current vanishes. The original target persists and other copies are present.
2. The incoming row $V_z=(13,4,z)$ has current $rb$ at $z=-8$ at tick 15, exactly nine face steps from $B$. The active front first reaches $V_0$ at 23, giving pair $(0,b)$. With an inactive reader that pair is blank. The bridge has blank older slot and four blank in-plane neighbours. Its other inputs at 23 are $q$ from $M$ and $rb$ from $V_0$, so $B(24)=G(q+rb)=h$. Negative polarity cancels the marked input. Neither single input alone crosses the rounding threshold.
3. For $D=(13,3,1)$ the subtracted slot is zero. Its lower neighbour has seen at most $M$ alone and remains blank. The two lateral neighbours and the next site along $z$ are blank. The remaining inputs at 24 are $rb$ from $V_1$ and $h$ from $B$, so $D(25)=G(h+rb)=h$. Only the holder distinguishes the two targets at the first update among the bridge inputs, and at positive active polarity only the bridge distinguishes them among the inputs to $D$. The line and seed conditions and the blank environment are resources of this example.

| Reader | Polarity $b$ | Sign $s$ | $M(15)=M(23)$ | $V_0(23)$ | $B(24)$ | $D(25)$ |
|---|---|---|---|---|---|---|
| active | $+1$ | $+1$ | 0 | 1 | 0 | 0 |
| active | $+1$ | $-1$ | 1 | 1 | 1 | 1 |
| active | $-1$ | $+1$ | 0 | −1 | 0 | 0 |
| active | $-1$ | $-1$ | 1 | −1 | 0 | 0 |
| inactive | $+1$ | $+1$ | 0 | 0 | 0 | 0 |
| inactive | $+1$ | $-1$ | 1 | 0 | 0 | 0 |
| inactive | $-1$ | $+1$ | 0 | 0 | 0 | 0 |
| inactive | $-1$ | $-1$ | 1 | 0 | 0 | 0 |

The reader $(B,D)$ has two blank pairs at 23 and pairs $((h,0),(0,h))$ at 25. The positive active reader can decode the target then. Negative polarity and inactivity fail despite retention at $M$. Elapsed times from the mark at 15 are eight ticks to arrival, nine to the bridge and ten to use. The operator test stops at the bridge.

### Which information is used?

On the positive active pair the indicator is zero at 15 and remains zero through 23 on both histories. The two values at 24 differ. At 23 the old bridge slot is fixed blank and the adjacent holder current is decisive. The indicator projection omits that input and the incoming reader. Its stationary one-step averaging over a uniform old slot does not describe these conditioned inputs. The arranged starts belong to the full support of the finite law, so the two histories also witness that $U^9 f_B$ cannot be a function of $X$ alone. Neither averaging at the endpoint nor iterating the indicator projection can separate these histories given only the identical starting indicator. This comparison does not determine the stationary endpoint row at lag nine.

Conversely the wide projection includes the holder, the incoming signal, the original target four steps from $B$ and other copies. Its predictive norm does not identify the contribution of the write. For example $g=U^9 f_B$ is an allowed centred unit test in the ball, so $\langle g,K^9 f_B\rangle=1$. This $g$ can use the entire input cone. The specified reader $(B,D)$ has no demonstrated access to all those fields.

A bound restricted to selected correlations would have to include the contrast after the actual write and the later bridge read in the correct order, with the same controls and conditioning. A predictor on a whole ball need not be one of the allowed observables. [Main §4.6][main] gives no such estimate for this holder and reader. The local parent comparison explains the positive relay on the given starts. It gives no preparation law for those starts and no uniform erosion bound on history-conditioned reads. The stationary norm test and the arranged relay therefore decide different parts of the question.

[f1]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/history-origin-914/F1.md#L1-L11
[main]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/papers/Main.md#L767-L785
[p8]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/audits/foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md#L13-L24
[cone]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/lean-mathlib/OIBridge/RegionTower.lean#L254-L307
[hist]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/audits/foundations/a1-p8-history-bridge-20261119/RESULT.md#L91-L165
[rec]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L7-L46
[use]: https://github.com/amaybaum/incompleteness/blob/08c603a255b955ca6df581d39802660f71a648aa/verification/programmes/oi-qm/reconstruction/native-recorder-914-20261213/RESULT.md#L64-L90
