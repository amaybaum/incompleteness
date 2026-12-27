# Which constraints on the second write come from the installed arms?

**F1-A3 · Analytical argument · #914, row 20**

**Goal link (§A.47).** For #1973 M1, separate what exact delivery of the second symbol demands of the actuator from what the physical return permits, and determine whether the first symbol can remain readable at the archive through the same deadline.

## 1. The physical readout

Use the [fourteen-site installation](../archive-second-write-914/SCOPE.md). Fix all 26 stock slots before either label is known. The only variable slots are the current $a_S=x$ and lag $b_Y=y$. Both symbols have independent uniform support in $K=\mathbb F_5$, including occupied zero. At each cut the view is the ordered pair of current and lag. Each edge in

~~~text
S — h1 — h2 — H — R — F
S — f1 — f2 — F
F — d1 — d2 — d3 — d4 — d5 — Y
~~~

contributes its opposite endpoint once. At each tick $t=0,\ldots,6$ the rule is $i_{t+1}+i_{t-1}=g(\sum_{j\sim i} j_t)$ with $g(t)=t^3$. This specifies one trace by induction from the two slices. The cube is an involution since $t^4=1$ off zero and $g(0)=0$. We will often recover the other sum by applying $g$.

**Read and ignorance (T2, L2).** A decoder forces equal target values on equal views. Conversely, assign to every attained pair the target of any preimage. Agreement makes this well defined and arbitrary values extend it to unused pairs. This test pools the other label across all its values. In contrast, for ignorance fix the other label. The entire earlier joint prefix of both recipients' views is deterministic once both labels are given. Conditional independence forces the resulting point masses to agree for all values of the target, since each has positive conditional probability. Equality of the prefixes gives independence in return. Checking only a late view could miss an earlier leak. A pair $(x+y,0)$ fails to decode $y$ since $(0,1)$ and $(1,0)$ as inputs give the same pair.

Give colour zero to $S,h2,f2,R,d1,d3,d5$ and one to the other sites. Every operand preserves colour plus tick modulo two. Both labels have parity zero, including the lag at Y. The other parity evolves from fixed data alone. At H and F the variable slot can therefore only be the current for an odd cut or the lag for an even cut. For a full-range target, its five possible labels require five disjoint nonempty subsets of that slot's five values. Each subset must be a singleton. Thus an exact read forces a permutation of the target alone in the slot, and inverting any such permutation supplies a decoder. This argument uses the fixed opposite slot. A constant current with an exact lag suffices.

An initial current cannot arrive before graph distance and an initial lag takes an extra tick, by induction on the operands. The unique first paths from S reach both recipients at 3. The Y lag cannot reach F before 7 or H before 9. The prefixes required by P and U are therefore independent as specified. Along a unique first path, every other operand is fixed when the incoming label varies. Translation, lag subtraction and the bijective drive propagate a permutation. Consequently P holds for every calibration. H requires the additional archive reads at 4 through 7. U requires the additional first read of $y$ at F at 7. Both use the same physical trace if imposed together.

## 2. Operands that reach the deadline

Use the notation of [COVERAGE §§2–4](../joint-calibration-914/COVERAGE.md). For any given physical start extract

$$
(p,q,u,v,w,z,C,d,D)=(a_{h2},a_{f2},b_{h1},b_{f1},H_1,F_1,R_2,(d1)_2,(d2)_3).
$$

All nine entries precede both label influences at their respective sites. We need only this direction of extraction. With $r,s$ the tick-one sites next to S and $V=S_2$, the two arms obey

$$
\begin{aligned}
r&=g(x+p)-u, & s&=g(x+q)-v, &V&=g(r+s)-x,\\
P_2&=g(r+w)-p, & Q_2&=g(s+z)-q,\\
h&=g(P_2+C)-w, & f&=g(Q_2+C+d)-z,\\
\alpha&=g(V+P_2)-r, & \beta&=g(V+Q_2)-s,\\
L&=g(\alpha+h)-P_2, & M&=g(\beta+f)-Q_2,\\
T&=g(h+f)-C, & Z&=g(\alpha+\beta)-V,\\
j&=g(L+T)-h, &\gamma&=g(Z+L)-\alpha, &\delta&=g(Z+M)-\beta .
\end{aligned}
$$

Here $P_2,Q_2$ and $L,M$ are the currents at h2 and f2 at ticks 2 and 4, $h,f$ the first inscriptions at H and F at 3, and $\alpha,\beta$ and $\gamma,\delta$ the currents at h1 and f1 at 3 and 5. Also $T=R_4$, $Z=S_4$ and $j=H_5$. All displayed currents depend on at most $x$ for fixed stock.

The delay contributes $e=(d1)_4=g(f+D)-d$ and $\eta=(d3)_4$. The first is a permutation of $x$, the second a permutation of $y$ independent of $x$ by the unique first path from Y and the distance from S. Write $B=F_5$ and $A=(f2)_6+R_6$. The remaining updates into the readers give

$$
\begin{aligned}
B&=g(M+T+e)-f,\\
(h2)_6&=g(\gamma+j)-L, & (f2)_6&=g(\delta+B)-M, & R_6&=g(j+B)-T,\\
(d2)_5&=g(e+\eta)-D, & (d1)_6&=g(B+(d2)_5)-e,\\
H_7&=g((h2)_6+R_6)-j, & F_7&=g(A-e+g(B-D+g(e+\eta)))-B .
\end{aligned}
$$

In particular $B,A$ and $H_7$ are independent of $y$. For each calibration the same relabeling $y\mapsto\eta$ applies at every $x$.

## 3. What the last equation demands (T5, L2)

**Necessity.** U makes $F_7+D$ one permutation $W$ of $\eta$ common to all $x$, by §1. Only commonality will be used below. Put $a=A-e$, $b=B-D$. At each $x$ we have

$$
W(\eta)=g(a+g(b+g(e+\eta)))-b.
$$

Choose $k=g(W(0))$. There is a unique $x_*$ with $e=k$. At that input $W(0)=g(k)$, so applying $g$ to $W(0)+b$ gives $a=0$ by cancellation. Involution then gives $W(\eta)=g(k+\eta)$ for all $\eta$.

Now fix any input $x$ and put $t=g(k-e)$. At $\eta=-e$ and $\eta=-k$ invert the outer drive in turn, using oddness. The two equations are

$$
a=g(b+t)-g(b),\qquad a=g(b)-g(b-t).
$$

Thus $0=g(b+t)+g(b-t)-2g(b)=6bt^2$. This is the step using the specific nonlinearity of the cube and $6\ne0$ in $K$. When $e\ne k$ it forces $b=0$ and $a=k-e$. At $e=k$ we already have $a=0$. Hence $A=k$ everywhere and $B=D$ except possibly at $x_*$. The other four inputs will be called regular.

**Sufficiency.** Conversely, those two conditions give $W(\eta)=g(k+\eta)$ everywhere by involution, using $a=0$ at $x_*$ even with arbitrary $b$. This gives a permutation of $y$ and §1 supplies P and prior ignorance. Thus U follows.

**A test of the explanation.** Treat just the final equation with independent formal ports. Give $A$ the constant value $k$, put $B=D$ on the regular inputs and $B=D+c$ at $x_*$ for any $c\ne0$. Keep $e,\eta$ separate permutations. This still gives $F_7=g(k+\eta)-D$ on every input. Full support and an exact five-symbol read by themselves leave this freedom. The assignment makes no claim to be a physical preparation.

## 4. The two contacts that must agree (T6, L2)

Assume only U. Write $f_*=f(x_*)$ and set

$$
\epsilon=M+T-d=g(\beta+f)+g(h+f)-g(f+z).
$$

The second expression follows from $Q_2+C+d=g(f+z)$. Substituting $e$ in the update at F gives

$$
g(f+B)=g(f+D)+\epsilon.
$$

Thus $B=D$ gives $\epsilon=0$, and $\epsilon=0$ gives $B=D$ by injectivity. To disprove clearing one would need $\epsilon\ne0$ at exactly the one eligible input. We now impose that hypothesis for contradiction.

There is a second constraint. The return through f2 and R at tick 6 gives

$$
g(\delta+B)+g(j+B)=A+M+T=g(f_*+B). \tag{1}
$$

On regular inputs the middle expression is $k+d=g(f_*+D)$ since $M+T=d$. At the star it is $e+M+T=g(f_*+B)$ by the update at 5. In particular a check at the star must use its actual $B$.

**One scalar relation at both contacts.** Define
$\rho_t(a)=g(g(t)-g(t+a))-t$.
For any $a,t$, the equation $g(t+a)+g(t+b)=g(t)$ has the unique solution $b=\rho_t(a)$, by applying the involution to the isolated term. Conjugation by $a\mapsto g(t+a)$ takes $\rho_t$ to reflection about $g(t)/2$. Its unique fixed point is $a=t$ since $2g(2t)=g(t)$. At $t=0$ it acts by negation. Otherwise it interchanges $0$ with $-t$, and must interchange $2t$ with $-2t$ since these are the only remaining symbols. This includes all zero-operand cases.

The two contacts use this same relation with different operands. At the first, every regular input requires $h-z=\rho_{f+z}(\beta-z)$. At the second, every input requires

$$
a=\delta-f_*,\qquad b=j-f_*,\qquad t=f_*+B,\qquad b=\rho_t(a). \tag{2}
$$

The other arms of these two equations are tied together by $\alpha,L,T,Z$ and the subtracted lags in §2. An independent prescribed value of $j$ or $\delta$ would lose that constraint.

## 5. Recover the first archive map from the regular contacts

**Projection of every physical candidate.** We work with the equations from §2. Set $\sigma=v-z$ if that difference is nonzero, and $\sigma=1$ otherwise. Use the new variable $x'=\sigma(x+q)$ and map the extracted parameters to

$$
\left(\sigma(p-q),0,\frac{u+z}{\sigma},\frac{v-z}{\sigma},
\frac{w+z}{\sigma},0,\sigma(C-q),\sigma d,\frac{D-z}{\sigma}\right).
$$

Here is the substitution check before the scale. Shift $x$ to $x+q$ and use the displayed parameters with scale one. Then the following entries change by the amounts shown.

| Amount added | Entries |
|---|---|
| $-z$ | $r,h,\beta,\gamma,B,H_7$ |
| $z$ | $s,f,\alpha,\delta,j,F_7$ |
| $-q$ | $V,L,M$ |
| $q$ | $P_2,Q_2,T,Z$ |
| zero | $\epsilon,e,A,\eta$ |

For instance, $Q_2+C+d$ is unchanged, giving the indicated shift in $f$. Both $h+f$ and $\beta+f$ stay fixed, so $M+T$ stays fixed. So do $f+D,B-D$ and $A+M+T$. The remaining scale multiplies even-cut quantities by $\sigma$ and odd-cut quantities by $1/\sigma$. This respects each update because $g(\sigma)=1/\sigma$ and the lag scales with the output. The delay coordinate becomes $\sigma\eta(y)$ independently of $x$. Thus one nonzero $\epsilon$ remains one nonzero $\epsilon$ and (1) is preserved. This is a necessary projection of the physical comparison. It needs no assertion that every projected tuple has been prepared. Both alignments are retained.

Drop primes. Now $q=z=0$ and $v$ is 0 or 1. Put $\ell=C+d$ and $\mathcal Q_c(t)=g(g(t)+c)$. For either $v$, three numbers $p,u,\ell$ give

$$
s=g(x)-v,\qquad r=g(x+p)-u,\qquad f=\mathcal Q_{\ell}(s),\qquad
\beta=g\big(g(r+s)-x+g(s)\big)-s.
$$

Use $r$ as the argument, recovering $x=g(r+u)-p$. Distinguish the **predicted** and **physical** archive maps

$$
\widehat h(r)=\rho_f(\beta),\qquad
h(r)=\mathcal Q_c(r+w)-w,\qquad c=C-p.
$$

The first contact forces these to agree except at $r_*=r(x_*)$, where they differ. The second map is a permutation. It is the identity for $c=0$, and a five-cycle otherwise, since $g(h(r)+w)=g(r+w)+c$. This uses the additive order of a nonzero element of $K$. It makes no requirement on $j$.

**Unique repair.** The one missing value $m$ of $\widehat h$ is $h(r_*)$. Indeed every other physical value is still attained on its old argument and $\widehat h(r_*)\ne h(r_*)$. If $h$ is the identity, $r_*=m$ and $\widehat h(m)$ is fixed by $\widehat h$. For a five-cycle, starting at $m=h(r_*)$ the first four successive edges of $\widehat h$ are unchanged. Their endpoints are $h^2(r_*),h^3(r_*),h^4(r_*),r_*$, where superscripts denote iteration. In particular $\widehat h(m)$ is not fixed. Thus testing whether $\widehat h^2(m)=\widehat h(m)$ separates the cases. Otherwise $r_*=\widehat h^4(m)$. Restore $m$ at that argument and retain the other four entries. An absent missing value or an incorrect physical map would refute the proposed deviation.

**Recovering the ports in the five-cycle case.** For $c\ne0$ the map has a unique centre $t$ satisfying $h(t+1)+h(t-1)=2h(t)$. In fact, reducing by $r^5=r$ gives $\mathcal Q_c(r)=r+3cr^2+3c^2r^3+c^3$. Completing the cube gives

$$
t=3g(c)-w,\qquad h(r)=3c^2(r-t)^3+2g(c)-w.
$$

Its second difference at $r$ is $18c^2(r-t)$, proving uniqueness. The centre and its image now give

$$
c=g(t-h(t)),\qquad w=2(t+h(t)),\qquad C=p+c,\qquad d=\ell-C.
$$

Hence the three upstream numbers determine every term needed from the arms, including $j$ and $\delta$, before the last delay. The identity case drops $w$ from $h$ and requires a separate test at the first contact. Applying the centre formula there would be invalid.

## 6. Recover the delay from four inputs without any archive requirement

The following argument concerns any singleton candidate satisfying the regular returns. It is independent of the normalization. Retain $a,b$ from (2) for each input and write $y_0=f_*+D$, $\lambda=g(y_0)$. The symbol $y_0$ here is a constant, distinct in role from the variable second input $y$.

**An individual constraint.** For any regular input with $a+b\ne0$, the scalar relation in §4 gives

$$
\lambda=-(a+b)(a^2+b^2). \tag{3}
$$

In fact either one of $a,b$ is zero and the other $-y_0$, or $a=b=y_0$. In the latter case the right side is $-4y_0^3=y_0^3$ in $K$. No condition of distinctness on the regular archive values has entered.

**If every regular sum vanishes, $\lambda=0$.** Two consequences of the physical equations are needed here. The first holds at all inputs or none, the second at exactly one input.

- Comparing $g(\delta+\beta)=Z+M$ and $g(f+\beta)=Q_2+M$ propagates $\delta=f$ in either direction to $Z=Q_2$. Next compare $Z+V=g(\alpha+\beta)$ and $Q_2+V=g(s+\beta)$ to obtain $\alpha=s$. The comparisons $P_2+V=g(\alpha+r)$ with $x+V=g(s+r)$, then $P_2+p=g(r+w)$ with $x+p=g(r+u)$, give $P_2=x$ and then $w=u$. All steps reverse by cancellation and injectivity.
- Comparing $g(j+h)=L+T$ with $g(f+h)=C+T$ propagates $j=f$ to $L=C$. Then $L+P_2=g(\alpha+h)$ and $C+P_2=g(w+h)$ give $\alpha=w$. Comparing $V+P_2$ with $p+P_2$ gives $V=p$, and finally $V+x=g(r+s)$ with $p+x=g(r+u)$ gives $s=u$. Every comparison reverses, and $s$ is a permutation.

Suppose $y_0\ne0$. A regular pair with $b=-a$ must then have $a=\pm 2y_0$ by the scalar relation. At the regular input with $f=f_*+y_0$ this rules out $\delta=f$, so the first comparison rules it out everywhere. Now take the two distinct regular inputs with $f=f_*\pm2y_0$. At each, $\delta$ and $j$ are those same two possible values in some order. Since $\delta\ne f$, both require $j=f$. This contradicts the second comparison.

**The physical check.** Use (3) at the first regular input with $a+b\ne0$, or zero if there is none. This determines $\lambda$ from the regular contacts alone, as in [Nine.forced](Delay.lean). For the final test use

$$
D=g(\lambda)-f_*,\qquad
f_*+B=g(\lambda+\epsilon)
$$

with $\epsilon$ evaluated at each input. The second equality uses $\epsilon=0$ on regular inputs and $f=f_*$ at the star. Equation (2) must hold for these actual values, including the star. Recovering the delay gives a necessary value. It does not imply the returns are consistent.

## 7. Why the first contact alone is insufficient

Here is a symbolic family of solutions to the arm equations through the first contact. This section tests the mechanism analytically, independently of the finite exclusion. It does not presuppose U.

Use $q=z=v=0$, choose $i^2=-1$ in $K$ and leave $p$ arbitrary. Set

$$
u=1+2i,\qquad w=1-i,\qquad C=p+3+2i,\qquad d=i-2.
$$

Then $Q_2=x,\ \beta=r,\ Z=P_2$ by §2. Substitution in $h=\mathcal Q_{C-p}(r+w)-w$ and $f=\mathcal Q_{C+d-p}(r+u)$ gives the cycles

$$
h=(0, i,-i,1,-1),\qquad f=(0,-i,-1,1,i)
$$

on argument $r$. For example, these follow by expanding $\mathcal Q$ as in §5 with $i^2=-1$. The four arguments $0,i,1,-1$ have $h=\rho_f(r)$. At $r_*=-i$, $h_*=1$, $f_*=-1$ and $\epsilon_*=3-2i\ne0$. Thus even a singleton deviation in $B$ is compatible with the first contact. Giving the final equation the formal sum $A=e(x_*)$ would release $y$. Can the return supply it?

Use subscripts here for arguments $r$. Put $E_r=g(r+w)-g(r+u)=ir^2+(2i-1)r-1$. Then

$$
\begin{aligned}
s&=g(g(r+u)-p),& \alpha&=g(g(r+s)+E_r)-r,\\
\delta&=g(g(r+f)+E_r)-r,& j&=g(g(\alpha+h)-g(h+w)+g(h+f))-h .
\end{aligned}
$$

In particular $(\delta_0,\delta_i,\delta_1,\delta_{-1},\delta_*)=(2+2i,-1,0,1+i,1)$. Since $\delta_i=f_*$, (1) requires $D=-j_i$.

- **$i=2$.** At $s=u=0$ we have $r=g(p)$ and $j=f$ by §6. At $r=0,1,-1$ the resulting offset pairs $(a,b)$ would respectively be $(2,-1),(1,-2),(-1,2)$. Each violates §4 for every $t$. Thus $r=\pm 2$ there and $p^2=-1$. Reducing the displayed formulas by this identity gives $(\alpha_i,\alpha_1)=(p+1,2p-1)$ and $(j_i,j_1)=(1-2p,1-p)$. At $r=1$ the left side of (1) minus its right side is $g(2p-1)+g(p)-g(2p-2)=p\ne0$.
- **$i=-2$.** Now $\delta_{-1}=\delta_i$ requires $j_{-1}=j_i$ by (1). But the formulas give $j_i=2-s_i=2+g(p)$ and $j_{-1}=3-s_{-1}=3+g(p-1)$. To see this, expand $\mathcal Q_{-2}(\mathcal Q_1(t)-1)=2-t$ using $t^5=t$, then invert to get $\mathcal Q_{-1}(\mathcal Q_2(t)+1)=2-t$. The equality therefore requires $p^2=p$. At the star this gives $\alpha_*=1+2p$, $j_*=p-2$ and $f_*+B_*=g(g(2-p)+2)=2p$. The discrepancy in (1) is $g(2p+2)+g(3p-1)-g(2p)=2+2p\ne0$.

**Why check the actual star?** In the equations of §2 drop only the update specifying $j$, retaining the physical $\delta$ from this family. Choose $y_0=\delta_*-f_*$ and $D=y_0-f_*$. Prescribe $j=f_*+\rho_{y_0}(\delta-f_*)$ everywhere. Equation (1) holds on all regular inputs and the fictitious test $g(\delta_*+D)+g(j_*+D)=g(f_*+D)$ also passes. But $j_*=\delta_*$ since $y_0$ is the fixed point of $\rho_{y_0}$. The actual star equation would require $y_0$ to be fixed by $\rho_{f_*+B_*}$, impossible since $B_*\ne D$. This failure of the shortcut is in the relaxation only. It does not establish that the full installation can pass all regular returns with a deviation.

In that same relaxation change just $j_*$ to $f_*+\rho_{f_*+B_*}(\delta_*-f_*)$. This restores (1). Now $A=g(f_*+B)-M-T=e(x_*)$ everywhere, using $M+T=d$ off the star and $M+T+e=g(f+B)$ at it. Thus §3 permits exact release with a deviation when the update for $j$ is removed. The missing condition is a physical return through H, independent of any demand that H be readable.

## 8. Independent feedback and separate witnesses

**Feedback (T7, L2).** No release condition is needed to propagate $H_7=B$ to $z=v$ or back. In each row the displayed equality on the left passes to the one on the right by comparing the two sums in the middle. Each comparison reverses by cancellation and injectivity.

| Given | Compare | Result |
|---|---|---|
| $H_7=B$ | $H_7+j=g((h2)_6+R_6)$ and $B+j=g(T+R_6)$ | $(h2)_6=T$ |
| $(h2)_6=T$ | $(h2)_6+L=g(\gamma+j)$ and $T+L=g(h+j)$ | $\gamma=h$ |
| $\gamma=h$ | $\gamma+\alpha=g(Z+L)$ and $h+\alpha=g(P_2+L)$ | $Z=P_2$ |
| $Z=P_2$ | $Z+V=g(\alpha+\beta)$ and $P_2+V=g(\alpha+r)$ | $\beta=r$ |
| $\beta=r$ | $\beta+s=g(V+Q_2)$ and $r+s=g(V+x)$ | $Q_2=x$ |
| $Q_2=x$ | $Q_2+q=g(s+z)$ and $x+q=g(s+v)$ | $z=v$ |

The inverted updates use the same drive on both sums. There is no global reflection of the installed graph in this argument. If $B=D$ everywhere, then $H_7$ is constant at $D$ when $z=v$ and omits $D$ otherwise. Neither can encode all five first labels. The lag is fixed at this cut by §1. This rules out even a final archive read, independently of all its intermediate reads. A missing exact decoder need not mean zero retained information.

**Individual success (T3–T4, L1).** In the order $(b_{h1},a_{h2},b_H,a_R,b_F,a_{f2},b_{f1},a_{d1},b_{d2},a_{d3},b_{d4},a_{d5})$ take $(-1,1,-1,-1,-1,0,0,0,2,0,-2,0)$ and set the other stock slots to zero. The nine entries are $(1,0,-1,0,1,0,2,2,0)$. Substituting $x=g(r-1)-1$ and reducing by $r^5=r$ gives $h=-g(x-1)$, $L+T=1+r+2r^2+r^3$, $j=4+3r^3$ and $B=r$. Since $z=v$, the final archive current is also $r$. These are permutations where required, including the carried lags at 4 and 6. Thus H holds. At F at 7, $(x,y)=(0,1),(1,0)$ share $(0,0)$, defeating U.

With all stock zero, §2 gives $h=f=g(x)$, $j=-g(x)$, $A=B=D=0$, $\eta=-g(y)$, and hence $F_7=-y$. Thus U holds, and the archive still reads through 6. At 7 it gives $(0,0)$ on both $(0,0)$ and $(1,0)$ as inputs. This separates the time of the intermediate clearing from the cut at which the archive read fails.

## 9. Exclusion and scope (T6, T8–T9, L2)

[Exclusion.coverage](Projection.lean) maps every deviation under U to a true value of `possible` for a triple $(p,u,\ell)$ at $v=0$ or $1$. The test requires an omitted value and agreement of the repaired map with its recovered physical formula on all arguments. It retains any identity repair without requiring a choice of $w$. For a five-cycle it restores the delay by §6 and requires $A(x)=e(x_*)$ on **all** inputs using the actual $B(x)$. This one-way test may keep excess candidates. It cannot reject a genuine deviation.

[Exclusion.aligned and Exclusion.unaligned](Clearing.lean) reject both domains by kernel reduction, $5^3$ triples each. This is the finite part of the proof. It includes the identity possibility and both alignments of $w,u$. Together with the structural reduction it yields $F_5=(d2)_3$ for every input under U. By §8 this precludes the archive read at 7, hence J. The two physical witnesses establish the separate existences.

| Supplied condition | First use and limit |
|---|---|
| Fixed stock, full support, local pair | §1 excludes hidden keys and forces a common response. A keyed read would evade this step. |
| Paths, lag and clock | §§1–2 set arrival times and simultaneous operands. No later input choice is supplied. |
| Local cube on five symbols | Bijectivity propagates records. Involution exchanges sums. The second difference, five-cycle and reflection use specific arithmetic. |
| Actual update of H | §7 separates the required physical return from a free assignment, even without a decoder at H. |

The two-slice rule recovers the past globally by subtraction. The proof needs no global recurrence, general reversibility or microscopic linearity. These consequences are conditional on one classical model. The source and renewal of the stock, downstream action and a general measurement principle remain open. A positive input law suffices here. No quantum law follows.
