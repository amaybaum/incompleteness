# H5 revision 4 | Mathematical and physical assessment

**Advisory paper arguments · 17 December 2026 · Independent verification pending**

This technical extract presents the scientific content of the revision 4 advisory review. Its author contributed to earlier arguments in this exchange. A fresh non-author check is still needed. No research scripts or formal proof checks were run for this review.

The central physical question is whether the same four-site system can move from exact equality to a violation of a proposed information bound after a read. Section 4 gives a conditional example with externally switched couplings. Section 2 addresses a separate mathematical question about permutations over prime fields.

### Source texts

The links below pin the evidence to commit `4a86e1ba3ba621afb9d648c0e1d00ca25652d272` in `amaybaum/incompleteness`.

- [Revision 4 assessment](https://github.com/amaybaum/incompleteness/blob/4a86e1ba3ba621afb9d648c0e1d00ca25652d272/research/h5-review-handoff/claude/ASSESSMENT-r4.md) gives the proposed arguments and apparatus. The references to §§3.1–3.3 and §5.4(c) below refer to that assessment.
- [Revision 4 proposal](https://github.com/amaybaum/incompleteness/blob/4a86e1ba3ba621afb9d648c0e1d00ca25652d272/research/h5-review-handoff/claude/NEXT-r4.md) defines the M2a, M2b and P1 questions.
- [Revision 3 assessment](https://github.com/amaybaum/incompleteness/blob/4a86e1ba3ba621afb9d648c0e1d00ca25652d272/research/h5-review-handoff/claude/ASSESSMENT-r3.md) defines the N1 and N2 examples.
- [Revision 2 proposal](https://github.com/amaybaum/incompleteness/blob/4a86e1ba3ba621afb9d648c0e1d00ca25652d272/research/h5-review-handoff/claude/PROPOSAL-r2.md) defines the product preparations and regional criterion.

## 1. What survives review

Use the cyclic alphabet with arithmetic modulo a prime $p$, write $L=\log_2 p$, and set

$$
y_i(t+1)=g\left(\sum_{j\sim i} y_j(t)\right)-y_i(t-1).
$$

The target is $(Z,X)=(y_0(t),y_0(t-1))$. The regional criterion is $H(Z\mid R_1)+H(X\mid R_2)\ge L$ for disjoint full-site regions excluding the target. Equality statements here use **complete** partitions of the exterior. Discarding information can turn equality into a strict inequality in the safe direction.

| Item | Advisory finding |
|---|---|
| Five symbols | Both arguments work. Each non-affine permutation has a tailored setting with the same approximately 0.391-bit deficit. Other settings can have different scores. |
| Inversion family | The exclusion works for all primes at least five. It covers 294 distinct maps at seven symbols. |
| Averaging and the two nonempty regions | The identity and the repaired partition survive. Constancy of entropy characterizes this two-tick test only. |
| M2a | A short proof below rules out the possibility that every test map is bijective for a non-affine permutation over an odd prime field. |
| P1 | Equal seeds are sufficient. For the five-symbol cube, both seeds nonzero also suffice, even when unequal. A switched read followed by conditioning can break equality. |
| N1 acquisition | The two switched readers work for the cube in the stated idealization. A fixed reciprocal graph, causal use, task costs and native control remain separate obligations. |

### Direct checks and corrections

For primes $p\ge5$, $A\ne0$ and $g(v)=A\,\mathrm{inv}(v+h)+C$ with $\mathrm{inv}(0)=0$, put $a=b=-h$ and $P=2C+h-\kappa$. The map $\Theta(v)=g(g(v+a)+g(v+b)-P)-v$ at $\kappa=0$ is $C-v/2$, a permutation. At $\kappa=-A$ the distinct inputs 3 and 4 both give $C-6$. The two entropies differ. The averaging identity then guarantees a failing setting, without identifying which of the settings is below the average. The explicit five-symbol witness in the revision 4 assessment (§§2.1 and 4.1) supplies its own margin. The leading and next coefficients of $A(v+h)^{p-2}+C$ fix $A,h$ and then the constant fixes $C$, giving $p^2(p-1)$ distinct maps.

The reductions to $d=b-a$ up to sign, the simultaneous input and output rescaling in §3.2, and the integer entropy test are correct. Equal entropy means equal products $\prod_{n>0} n^n$ over the positive fibre sizes, with multiplicities. At sizes five and seven this fixes the partition. For seven, any part 7 or 5 is detected by its prime factor. A 6 and a pair of 3s have different powers of 2 in their products. Among the remaining parts, a 4 contributes as much as four 2s, which need eight inputs. For larger primes the conclusion about a common fibre type in §3.3 needs correction. For instance, at 11, the partitions $(4,1,1,1,1,1,1,1)$ and $(2,2,2,2,1,1,1)$ have equal entropy. This illustrates the arithmetic issue without asserting that both arise in a particular family of maps.

The average in §3.1 is an average of conditional scores at **known** settings. Forgetting the settings changes the conditioning. Equality of that average does not automatically give equality for the pooled law.

## 2. A paper proof of M2a for independent checking

**Claim.** If $g$ permutes $\mathbb F_p$ for odd prime $p$ and all $\Theta_{a,b,P}$ are permutations, then $g$ is affine.

The fibre identity in §3.1 of the revision 4 assessment gives

$$
\#\{v:\Theta_{a,b,P}(v)=z\}
=\#\{Y:g(g(Y)+a-z)+g(g(Y)+b-z)-Y=P\}.
$$

Set $z=0$ and change variables to $u=g(Y)$. The hypothesis implies that for every $k,b$ the function

$$
u\longmapsto F_k(u)+g(u+b),\qquad F_k(u)=g(u+k)-g^{-1}(u)
$$

is a permutation. Here $g^{-1}$ denotes the inverse function.

### Elementary lemma

For functions $f,h$ on $\mathbb F_p$, suppose that $f(u)+h(u+b)$ permutes the field for every $b$. Then at least one of $f,h$ is affine.

Let $\omega$ be a primitive $p$th root of unity and write

$$
T_f(s)=\sum_u\omega^{f(u)-su}.
$$

This vanishes precisely when $f(u)-su$ is a permutation. Indeed, the polynomial whose coefficients are the multiplicities of the $p$ output symbols vanishes at $\omega$ only if it is a multiple of $1+x+\cdots+x^{p-1}$. This polynomial is irreducible since shifting $x$ by 1 gives the Eisenstein criterion at $p$. The multiplicities sum to $p$, so all must equal one.

A non-affine $f$ has a unique representing polynomial of degree $d$ between 2 and $p-1$ by interpolation. Set $p-1=jd+r$ with $0\le r<d$ and $m=j+r$. Then $m\le(p-1)/2$. For $j=1$ this follows from $d>(p-1)/2$. For $j\ge2$ use $r\le j(d-2)$, immediate for $d\ge3$ and true for $d=2$ because $r=0$.

In $\mathbb F_p[s]$ consider $Q(s)=\sum_u(f(u)-su)^m$. The coefficient at $s^r$ is

$$
(-1)^r {m\choose r}\sum_u u^r f(u)^j\ne0.
$$

The polynomial inside the sum has degree exactly $p-1$. Summing over the field kills every lower power and gives minus its leading coefficient. The binomial coefficient is nonzero since $m<p$. Each slope giving a permutation is a root of $Q$ since $1\le m<p-1$. Thus at most $(p-1)/2$ slopes have $T_f(s)=0$, so more than half have $T_f(s)\ne0$.

Now $\sum_u\omega^{f(u)+h(u+b)}=0$ for every shift $b$. Multiply by $\omega^{-sb}$ and sum over $b$. Substituting $v=u+b$ gives $T_f(-s)T_h(s)=0$ for each $s$. Two non-affine functions would each have support on more than half the slopes, forcing overlap. This proves the lemma.

### Apply the lemma

If $g$ were non-affine, the lemma would make every $F_k$ affine. Hence $F_1-F_0=g(u+1)-g(u)$ would be affine. The forward difference of a polynomial of degree $1\le d\le p-1$ has degree $d-1$, so $g$ has degree at most two. A genuine quadratic over an odd prime field takes the same value at opposite displacements from its vertex. It cannot be a permutation. This proves the claim.

**What remains.** The other endpoint, common entropy zero, is excluded for non-affine permutations by Claude’s argument. If all the Theta maps are constant, the fibre identity makes each Xi map constant, and subtraction gives constant differences of g. The possible surviving case is a common entropy strictly between zero and $L$. M2b remains open here. A proof that one setting is bijective would suffice, but any two different entropies also suffice. A pass would still leave other preparations and times open. Nothing in this argument extends automatically to the native composite alphabet.

## 3. A sharper answer to P1 on the four-site ring

Restrict first to the slice with all four currents fixed and all four previous values independently uniform. Denote the even and odd sums by $S_t,U_t$ and their initial values by $s,u$. Assume odd alphabet size. Each sum chain obeys

$$
x_{j+1}=2g(x_j)-x_{j-1}
$$

with seed $x_0=s$ or $u$ and a uniform $x_1$. The two chains alternate between even and odd positions. They are independent. The opposite-site differences obey $d_{j+1}=-d_{j-1}$ and their random values are independent uniform masks, since 2 is invertible.

**For $p=5$ and $g(v)=v^3$, equality at all times for every complete partition holds on this slice exactly when the two seeds are both zero or both nonzero.** This includes unequal seeds, for example $c=(1,2,0,0)$.

For sufficiency, the cube equals inversion with zero fixed. If $s,u$ are nonzero set $\lambda=u/s$. From a chain with seed $s$, multiply even-indexed entries by $\lambda$ and odd-indexed ones by $\lambda^{-1}$. The transformed chain has seed $u$, a uniform first draw and the same recurrence since $g(\lambda x)=\lambda^{-1}g(x)$. Thus corresponding one-time entropies agree. Both-zero seeds have identical chain laws directly.

Here is why the entropy matching suffices. After known shifts, multiplication by 2, and exchange of requests at odd ticks, the target, opposite site and sides take the form

$$
(A,D+\delta),\quad(A,D-\delta),\quad(C,B+\eta),\quad(C,B-\eta).
$$

The independent chain pairs $(A,B),(C,D)$ each have joint entropy $L$, and $\delta,\eta$ are the independent masks. The opposite site in the A region gives score $0+L$. With the opposite site in the other region and at most one side in the A region, the score is $H(A)+L-H(C)$. With both sides in the A region it is $L-H(B)+H(D)$. Corresponding marginal entropies match by scaling. This sufficiency argument also works for inversion over any odd prime field.

For necessity at five symbols, define $h(s)=H(2g(2g(V)-s)-V)$ for uniform $V$. The zero-seed map is constant. At seed 1 its outputs are $(3,1,3,1,2)$ in input order. Scaling makes $h(s)=L-4/5$ for every nonzero seed. At tick three put site 2 in the Z region and sites 1 and 3 in the X region. The score is

$$
h(u)+L-h(s).
$$

Indeed, the opposite current is an independently masked share of $S_3$ and its previous slot is independent of that chain. The variable $U_1$ is uniform and determines X bijectively. The sum of side currents gives $U_3$, a many-to-one function of $U_1$. Other side data add no information about $U_1$. Thus exactly one zero seed breaks equality. When $u=0,s\ne0$ the score is $4/5$ bit. Reversing the seeds raises this particular score above $L$. Rotating the target to the other parity then gives the violation.

**Scope.** This classifies equality on one preparation slice. It leaves mixed choices of known slots open. In fact, fixing the even currents and the odd previous slots while leaving the complementary slots independent uniform gives another all-time equality example for any g. Each site has one fixed slot and one independent uniform symbol. At the first step, the odd currents become deterministic, and the even currents are masked by independent uniform previous symbols. The new even currents and old odd currents together form a bijective image of the full uniform block. The roles swap at every step. This is an example of equality with no useful exterior prediction of the unknown slot.

## 4. A conditional failure of closure under a specified read

**New paper witness.** Stay within the switched reciprocal model of revision 4. Start the four-site cube ring in the symmetric zero-current preparation. Add four readers, one adjacent to each site, all at current zero with independent uniform previous values. Keep those edges for the updates from ticks 0 to 1 and 1 to 2. Disconnect them before the update from tick 2 to 3. This intervention uses four parallel reads and external timing.

1. At tick 1 the ring currents $C_i$ and the reader currents $B_i$ are eight independent uniform symbols. All previous currents were zero.
2. At tick 2 each reader stores $g(C_i)$ in its current slot. This identifies $C_i$. The ring state has previous slots $C_i$ and currents $g(C_{i-1}+C_{i+1}+B_i)$. Conditional on the full recorded vector $C=c$, these currents are independent uniform symbols, because g permutes the alphabet.
3. This conditional ring law is exactly the law one tick after starting an isolated ring with currents $c$ and independent uniform previous slots. In that reference law subtracting the independent previous values gives the same uniform currents. All later ring laws therefore match under disconnection. The isolated readers still carry the record at tick 4, up to sign.
4. At actual tick 4 the regional score for the fixed target and split in §3 is $L+h(u)-h(s)$, where $s=C_0+C_2$ and $u=C_1+C_3$.

| Recorded seed class | Probability | Conditional score in bits |
|---|---:|---:|
| $s\ne0,\ u=0$ | $4/25$ | $4/5$ |
| $s=0,\ u\ne0$ | $4/25$ | $2L-4/5$ |
| Both zero or both nonzero | $17/25$ | $L$ |

The probabilities group **full-record** branches after computing each score. Conditioning only on the coarse class can lose the offsets needed for the predictions. A single explicit branch $c=(1,0,0,0)$ has probability $1/625$ and reproduces N1. The mean of the conditional scores is exactly $L$. If all records are ignored, the ring at tick 2 is fully uniform on both slices, hence stays uniform by the invertible update and the pooled regional score is $2L$.

**Interpretation.** Exact equality is not closed under this switched intervention followed by conditioning on the acquired record. A violation for a chosen branch does not establish an unconditional advantage. The four readers hold the conditioning record. They are not, just by doing so, the two predictors for the later targets. Neither common access to all four records nor an ability to select, route or act on the resulting branch has been established. The remaining physical question is whether one fixed apparatus can supply and use the required information with all costs and all outcomes counted.

Keep three meanings of closure separate. The class of arbitrary laws satisfying an all-future condition under free evolution is automatically forward invariant by time shift. The additional product restriction can fail as correlations develop. Closure under a physical read and conditioning depends on the actual menu of allowed reads. The example covers the specified parallel switched menu only.

## 5. Audit of the reader claims

**Correct the offset.** For the original N1 under the cube, $X=y_2(2)-1$ when $c=(1,0,0,0)$. The symmetric zero preparation instead gives $X=y_2(2)$. In general $X=y_2(2)-(c_0-c_2)$. For both named preparations $Z=-y_2(3)$. The additive control $g(v)=2v$ also gives this latter relation since $2g(2g(v))=v$ modulo five. Thus the extra side information about X is the nonlinear contrast. For N1 the extra information is $L-4/5$ bits and the best side prediction succeeds on $3/5$ of inputs. The comparison with the guessing-gain bound is arithmetic only. The hypotheses of the additive theorem do not follow.

**Switched acquisition.** With readers at zero at tick 2, the ring through tick 3 is unchanged. At tick 4 the two reader currents are $g(y_2(3))$ and $g(y_1(3)+y_3(3))$. This establishes sufficiency of two sites in the supplied model. There is no minimality proof or general necessity proof for switching. The second reader has simultaneous edges to two sites. That topology and the timing controller are resources. An isolated reader prepared with current zero at tick 0 returns to zero at tick 2 for the cube since $g(0)=0$. For arbitrary g its tick-2 current would be $g(0)$. Likewise indefinite sign-only cycling after disconnection uses $g(0)=0$. With continued coupling the previous slot guarantees one more tick. Loss of all decodable information later has not been proved.

**Referee.** In an X trial the referee needs current zero at tick 1. For the cube an isolated reader with known previous zero and uniform initial current supplies this. Its tick-2 current is an independent uniform kick conditional on the original ring trajectory. This changes the tick-3 target update while leaving the two predictor inputs at tick 3 intact. Uniform randomization of Z uses bijectivity of g. A constant g immediately refutes the claim for arbitrary g. A separate Z trial can start its read at tick 2. The proposed direct read disrupts one target. No impossibility proof for every joint verification scheme follows. The predicted frequencies still require a decoder, an actual comparison and an audit of other paths before they support native use.

**Fixed reciprocal coupling.** The $K_{2,3}$ calculation in §5.4(c) checks out for its stated preparation and tick. Write $s=\pi_0+\pi_2+\pi_m$ for the sum of the three initial previous slots. The two non-target currents on that side are $A=2s+\pi_2$ and $B=2s+\pi_m$. Then $A+B=-\pi_0$ and $Z=2s-A-B$. The change of coordinates from $(\pi_0,\pi_2,\pi_m)$ to $(s,A,B)$ is invertible. Any side site reveals s in its previous slot. Conditional on s, side data depend only on the independent side inputs. The previous slots at 2 and m depend only on those inputs too. Missing either A or B therefore leaves Z uniform. With both but no side site, s is still uniform. When the Z reader has all three necessary pieces, at most one side site remains. Its current has the independent difference mask, so X stays uniform there. This proves the claimed absence for this example.

The example has just **one added reader**. A single pendant enlargement likewise has only one. P2 should identify two disjoint apparatus outputs on a common graph or explicitly designate an existing site as one of the readers. The same-time bound on a larger graph alone does not settle a comparison with history targets at different ticks, a changed target law or a choice informed by earlier records.

**Quantum comparison.** N1 tests a proposed information restriction. Definite variables can be represented as diagonal, mutually commuting observables on a register indexed by the allowed classical histories, if the register and shared preparation resources are unrestricted. This gives no violation of a universal quantum benchmark. Calling the effect a failure of monogamy requires specifying the exact complementary observables, dimensional and resource assumptions, and measurements that would justify that benchmark. Use “extra information about X in a disjoint region” for the present result.
