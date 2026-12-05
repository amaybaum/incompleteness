# The uniform input excludes all eight two-site, two-tick codes

All eight amplitude choices fail to return an encoded output for the uniform positive input. Flipping one neighbouring block also changes the target's physical state for every choice. The lattice transmits an influence in this comparison, but none of the proposed encodings defines a Boolean operation that can be iterated. [Accepted plan](https://github.com/amaybaum/incompleteness/pull/1777#issuecomment-7439965423) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7440095819)

## Update and read time

Set $q=65536$, $c=32768$ and write $x_t=c+y_t$. In a block $D_{i,j,k}$ the left and right sites have coordinates $(2i,j,k)$ and $(2i+1,j,k)$. Each block sign $s\in\{-1,+1\}$ gives deviations $(as,-as)$ at time $-1$ and $(bs,-bs)$ at time 0. The uniform amplitudes lie in $\{-1,0,1\}$ and at least one is nonzero. A return after two ticks requires the four deviations at times 1 and 2, left then right on each slice, to equal $(at,-at,bt,-bt)$ for one output sign $t$.

For an integer $m$ write $H(m)=\lfloor(m+1)/3\rfloor$. Equivalently, $m=3H(m)+r$ with $r\in\{-1,0,1\}$, so $H$ is odd. The six neighbours contribute a common $6c$ to their sum. The rounded native update therefore reads

$$
y_{t+1}(p)=H\!\left(\sum_{z\sim p}y_t(z)\right)-y_{t-1}(p).
$$

Indeed $|y_{-1}|,|y_0|\le1$ give $|y_1|\le 2+1=3$, then $|y_2|\le6+1=7$. Thus $c+y_t$ stays inside the representative range throughout this calculation. As a timing control, the isolated ternary register of UNIV-1 maps its two deviations $(p,r)\mapsto(r,-p)$ on its quiet exterior. Two ticks give $(-p,-r)$ and four ticks restore $(p,r)$. In the tiled comparison all six neighbours evolve with the same native rule. [Rounded rule](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/papers/SM.md#L294) · [Isolated register](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L289)

## Uniform input

Set every block sign to $+1$ and let $\epsilon=(-1)^x$ at physical coordinate $(x,y,z)$. A slice of the form $v\epsilon$ has neighbour sum $2v\epsilon$ since four transverse neighbours have the site's sign and two axial neighbours have the opposite sign. Starting from $a\epsilon,b\epsilon$ gives

$$
y_1=d\epsilon,\quad d=H(2b)-a=b-a,
\qquad y_2=e\epsilon,\quad e=H(2d)-b.
$$

Closure requires $(d,e)=(at,bt)$. Each row below covers both signs of its nonzero amplitude. The four rows exhaust the prescribed eight choices.

| Amplitudes | Observed $(d,e)$ | Required relation that fails |
| --- | --- | --- |
| $a=0,\ b=\pm1$ | $(b,0)$ | $d$ must vanish. |
| $a=\pm1,\ b=0$ | $(-a,-a)$ | $e$ must vanish. |
| $a=b=\pm1$ | $(0,-b)$ | The magnitude of $d$ must equal one. |
| $b=-a=\pm1$ | $(2b,0)$ | The magnitude of $d$ must equal one. |

The uniform field is an allowed infinite periodic input. Its failure at any block excludes a common logical rule for all inputs, independently of the proposed rule's neighbourhood size.

## Changing one neighbouring block

Keep the target $D_{0,0,0}$ positive and flip only $D_{0,1,0}$. The same minus sign now acts on both sites and both initial slices of this transverse neighbour. At either target site the change cancels the uniform current neighbour sum, giving $y_1(L)=-a$ and $y_1(R)=a$. The next step needs the actual time-one values at the six neighbours of $L=(0,0,0)$.

| Neighbour of $L$ | Time-one deviation | Reason |
| --- | --- | --- |
| $(1,0,0)$ | $a$ | Target right site, as above. |
| $(-1,0,0)$ | $-d$ | Its first-step inputs coincide with the uniform field. |
| $(0,1,0)$ | $H(4b)+a=b+a$ | Its right partner also flipped, changing its original sum from $2b$ to $4b$, and its own previous value is $-a$. |
| $(0,-1,0),(0,0,1),(0,0,-1)$ | $d$ at each | Their first-step inputs coincide with the uniform field. |

The sum is $a-d+(b+a)+3d=3b$, so $y_2(L)=H(3b)-b=0$. Reflection across $x=1/2$ exchanges left and right and negates the two input deviations everywhere in this particular field. Oddness of $H$ preserves that relation through both updates, giving $y_2(R)=0$. The resulting target tuple is $(-a,a,0,0)$.

For $b\ne0$ the changed field alters the target's first read slice from left value $b-a$ to $-a$. For $b=0$ it alters the second slice from left value $-a$ to 0. In the latter case this particular output is a valid sign reversal at the target, while the uniform input already fails for the same amplitudes. A successful read on one input cannot supply closure on reuse.

## Scope

There is no induced sign rule $G$ for these eight encodings, so there is no logical storage, transport, affine gate or nonlinear gate to classify for the whole input domain. The result uses the fixed tiling, small opposite amplitudes, the same sign on the two slices and a read every two ticks. It leaves other spatial codes, backgrounds and read periods open. UNIV-1 Definition U requires an unbounded halting reduction with a fixed native symbol (an ordered pair of successive scalars) at one site. Physical preparation and observer readout remain separate obligations. The comparison uses paper arithmetic on two inputs and introduces no physical premise. Physical measurement sourcing remains **NOT PASSED**. [Definition U](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L144)
