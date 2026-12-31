# Proofs: independence at two moments, and no local energy with real values

Accountable Issue: #1068. The statements are in `papers/SM.md`, §4.1.2 and §4.2. A state is a pair of slices $(p,y)=(x_{t-1},x_t)$ on $\mathbb Z^d$, $(Sx)(n)=\sum_i(x(n+e_i)+x(n-e_i))$. The selected rule is $F(p,y)=(y,Sy-p)$ over $\mathbb Z/q$. The rounded rule is $F(p,y)=(y,\lfloor(\widehat Sy+1)/3\rfloor-p)$ over $\mathbb Z/q$, where $\widehat S$ adds the representatives $0,\dots,q-1$ as whole numbers. The papers' normalized wave rule has the factor $1/d$ and acts on real numbers. It is a different rule, and neither theorem is about it.

## 1. Independence at two moments (selected rule)

**Fronts.** *Let $d\ge2$, let $v_{t+1}=Sv_t-v_{t-1}$ with finite supports and values in an abelian group, and let $P_t=(v_{t-1},v_t)$. If along two axes $P_0$ covers at most $W$ sites and $P_T$ at most $W'$ sites, and $2T>W+W'$, then $v=0$.*

Let $v\ne0$, and let $f$ be one of $\pm x_1,\pm x_2$, the two axes. $M_f(t)$ is the maximum of $f$ on the support of $P_t$. Call $f$ *forward* at $t$ if $v_t$ attains it, otherwise *backward*.

1. *Forward persists, and $M_f$ grows by one at every later tick.* A site $y$ with $f(y)\ge M_f(t)+1$ has $v_{t-1}(y)=0$. Of its neighbours only the one with the smaller value of $f$ can lie in the support of $v_t$. So $v_{t+1}(y)$ equals $v_t$ at that neighbour. By symmetry of the rule in time, backward persists into the past, and $M_f$ grows by one at every earlier tick.
2. *At a change* from backward at $a-1$ to forward at $a$, $M_f(a)\le M_f(a-1)$: at $a-1$ the newer slice lies strictly behind the front, so $v_a$ does not get beyond it. Also $M_f(a)\ge M_f(a-1)-1$, since $v_{a-2}=Sv_{a-1}-v_a$ lies within one step of $P_a$.
3. *The middle.* If $x_i$ and $-x_i$ are both backward at $t\ge0$, then $P_0$ has extent at least $2t$ along axis $i$, so $2t\le W-1$. If both are forward at $t\le T$, then $2(T-t)\le W'-1$. Put $t_0=\lceil W/2\rceil$. From $2T>W+W'$ follows $t_0\le T$ and $2(T-t_0)\ge W'$. So at $t_0$ exactly one of $\pm x_1$ is forward, say $f$, and exactly one of $\pm x_2$, say $g$.
4. Let $a\ge0$ be the first tick at which $f$ and $g$ are both forward, and $b\le T$ the last tick at which $-f$ and $-g$ are both backward. Then $a\le t_0\le b$.
5. *Speed.* A step to a neighbour changes $f+g$ by at most 1, so $f+g\le M_f(a)+M_g(a)+(b-a)$ on $P_b$. Some point of $v_b$ has $f=M_f(a)+(b-a)$. There $g\le M_g(a)$, and $-g\le M_{-g}(b)-1$, because $-g$ is backward at $b$. So $M_g(a)+M_{-g}(b)\ge1$. In the same way $M_f(a)+M_{-f}(b)\ge1$.
6. *Start.* The extent of a pair along an axis is the difference of its largest and smallest coordinate there. If $a=0$, the extent of $P_0$ along axis 1 is $M_f(0)+M_{-f}(b)+b\ge b+1$. If $a>0$, one of $f,g$, say $f$, is backward at $a-1$. Then $M_f(0)=M_f(a-1)+a-1\ge M_f(a)+a-1$, and the extent of $P_0$ is at least $a+b$. So $a+b\le W-1$ in all cases.
7. *End.* If $b=T$, the extent of $P_T$ along axis 1 is at least $T-a+1$. If $b<T$, one of $-f,-g$, say $-f$, is forward at $b+1$. Then $M_{-f}(T)=M_{-f}(b+1)+T-b-1\ge M_{-f}(b)+T-b-2$, and the extent is at least $(T-a)+(T-b)-1$. So $(T-a)+(T-b)\le W'$ in all cases. The sum $2T\le W+W'-1$ is a contradiction. $\square$

**From fronts to independence.** For a run $x$ and a solution $v$ the number $\langle v_t,x_{t+1}\rangle-\langle v_{t+1},x_t\rangle$ does not depend on $t$, because $S$ is symmetric. The contents of $B$ at tick $0$ and of $B'$ at tick $T$ are a homomorphic image of finitely many independent uniform values. If the homomorphism is onto, the joint content is uniform, and the two contents are independent. If it is not, a nontrivial character of the joint content is constant on all runs. Its coefficients on $B'$ are the pair $P_T$ of a solution $v$, and by the constancy above those on $B$ are, up to sign and order, its pair $P_0$. So $v\ne0$ is supported in $B$ and in $B'$, which the front statement excludes. $\square$

**The bound is attained for cubes.** Let $v_0=0$ and $v_1=\delta_0$, so $v_{-1}=-\delta_0$. For $t\ne0$ the support of $v_t$ lies in the cube of half-width $|t|-1$. So the pair at $t=-R$ lies in the cube of half-width $R$, the pair at $t=S+1$ in the cube of half-width $S$, and they are $R+S+1$ ticks apart. This gives a nontrivial character of the joint content that is constant on all runs. Each content alone is uniform, so the two are dependent. `bound.py` confirms for $q=2$, $d=2$ and $R,S\le3$, over all displacements, that the last dependence is at $T=R+S+1$.

**Present values.** *For $d\ge1$ and $T\ge1$ the values of $x_0$ on any finite set and of $x_T$ on any finite set are independent.* Now the solution has $v_0=0$ and $v_T=0$. If $v\ne0$, then $v_1=-v_{-1}\ne0$, so $x_1$ is forward at tick 1, and $v_T\ne0$ for all $T\ge1$, a contradiction. $\square$

## 2. No local energy: the selected rule

Let $h_n$ be functions of the two slices on $n+R$, with $R$ finite, and $\Delta E(c,c')=\sum_n(h_n(c')-h_n(c))$ for states that differ at finitely many sites. A pair $\chi=(u,v)$ of finitely supported functions gives the character $\chi(c)=\exp(2\pi i(\langle u,p\rangle+\langle v,y\rangle)/q)$. Let $\hat E(\chi)=\sum_n\hat h_n(\chi)$ for $\chi\ne0$, a finite sum. For every finite change $g$,
$$\Delta E(c,c+g)=\sum_{\chi\ne0}\hat E(\chi)(\chi(g)-1)\chi(c).$$
The rule is a homomorphism, so $\chi\circ F=F^*\chi$ with $F^*(u,v)=(-v,u+Sv)$. Conservation and the independence of characters give $\hat E(\chi)=\hat E(F^*\chi)$. If $\hat E(\chi)\ne0$, all members of the orbit of $\chi$ lie in translates of one box. This contradicts the front statement, since $v$ runs through a solution of the rule. So $\hat E=0$. $\square$

## 3. No local energy: the rounded rule

Write a state as $(p,y)$: $p$ is the earlier slice, $y$ the present one. Put $G(s)=\lfloor(s+1)/3\rfloor\bmod q$, for whole numbers $s$. Then $F(p,y)=(y,\,G(\widehat Sy)-p)$. We take $q\ge5$ and $\Delta E(Fc,Fc')=\Delta E(c,c')$. The remarks at the end treat $\Delta E(Fc,Fc')=\kappa\,\Delta E(c,c')$ with a number $\kappa\ne0$. We use only one property of $G$ in steps 1 to 3:

**(H)** *On any $q$ consecutive whole numbers, the differences of values of $G$ generate $\mathbb Z/q$.* This holds since four consecutive numbers contain a step by 1.

**Mixed differences.** Each value $p_n$ or $y_n$ is a *variable*. Two variables *interact* if for some state and some changes $\alpha,\beta$ of them the mixed difference $\Delta E$(both) $-\Delta E(\alpha)-\Delta E(\beta)$ is not zero. It is additive if a change is split into steps. The interaction of two variables can depend on a third variable only if the third interacts with both. Interacting variables lie in a common window. Let

- $D$ = the set of vectors $n-k\neq0$ for which $y_n,y_k$ interact;
- $Q$ = the set of $n-m$ for which $p_n,y_m$ interact, together with the set of $n-m$ for which $y_n,p_m$ interact.

Both sets are finite, with $D=-D$ and $Q=-Q$. A change of $p_n$ alone becomes, after one tick, a change of the new $y_n$ alone. So $D$ is also the set for pairs $p_n,p_k$. If $E$ is conserved, so is $E\circ\Theta$ with $\Theta(p,y)=(y,p)$, because $\Theta F\Theta=F^{-1}$. It has the same $D$ and $Q$.

Let $\ell$ be a linear function on $\mathbb Z^d$ that is injective on the finitely many vectors that occur, with a largest value 1 among unit vectors, attained at one unit vector $e$ only. Such $\ell$ exist, since a generic choice of the remaining values will do.

**Step 1.** *If $D\ne\emptyset$, then $\max_Q\ell\ge\max_D\ell+1$.*

Let $\delta=n-k$ maximise $\ell$ on $D$. Suppose $\delta+e\notin Q$. In a state $(p',y')=F(p,y)$, let the mixed difference of $y'_n$ and $y'_k$ be non-zero for some changes. It doesn't depend on $p'_{k-e}$, since $y'_n$ and $p'_{k-e}$ don't interact. Now $p'_{k-e}=y_{k-e}$ is one of the summands of $(\widehat Sy)_k$. As it runs through $0,\dots,q-1$, (H) shows that the changes of $y'_k$ it causes generate $\mathbb Z/q$. The starting value of $y'_k$ is free, because $p_k$ is. The values $y'_j$ at the other neighbours $j$ of $k-e$ change too, but they do not interact with $y'_n$, as shown below, so they do not influence this mixed difference. The cell $n$ isn't a neighbour of $k-e$, since $\ell(\delta)>0$. So $y'_n$ isn't altered by $y_{k-e}$. Hence for some change of $y_{k-e}$, together with some change of $p_n$, the resulting pair ($y'_n$, $y'_k$) has a non-zero mixed difference. Before the tick, the mixed difference of $p_n$ and $y_{k-e}$ is zero, as $n-(k-e)=\delta+e\notin Q$. After the tick, the change of $p_n$ is a change of $y'_n$. The change of $y_{k-e}$ is a change of $p'_{k-e}$ and of $y'_j$ for neighbours $j$ of $k-e$. The pair $(y'_n,p'_{k-e})$ gives zero. For $j=k-e+f$ with $f\ne e$, $\ell(n-j)=\ell(\delta)+1-\ell(f)>\ell(\delta)$, so $(y'_n,y'_j)$ gives zero. Only $j=k$ remains, and it isn't zero. This contradicts conservation. $\square$

**Step 2.** *$Q\subset\{0,\pm e_1,\dots,\pm e_d\}$.*

Suppose not. Then some $x\in Q$ and $i\neq j$ have $|x_i|+|x_j|\ge2$. After a symmetry of the net, $\lambda=x_1+x_2$ has a maximum $L\ge2$ on $Q$. Choose $\ell$ with $\ell(e_1)=1$, $\ell(e_2)=1-\varepsilon$ and $\ell(e_i)>0$ much smaller than $\varepsilon$ for $i\ge3$. Take $\varepsilon$ so small that all comparisons below hold in the finite range that occurs, and all these values generic, so that $\ell$ is injective there. Let $\Delta$ maximise $\ell$ on $Q$. Then $\lambda(\Delta)=L$. By step 1, $\ell\le\ell(\Delta)-1$ on $D$. Replacing $E$ by $E\circ\Theta$ if needed, some $p_n,y_m$ with $n-m=\Delta$ interact. Write $A(c)[p_n:\cdot\,;\,y_m:\cdot]$ for their mixed difference in the state $c$.

*Transport.* Put $a=n+e_1$, $k=m+e_1$, so $a-k=\Delta$. In a state $c=(p,y)$ change $y_a:u\to u'$ and $y_m:v\to v'$. As $\ell(a-m)=\ell(\Delta)+1$, these don't interact, so the mixed difference is zero, also after the tick. After the tick, the first change alters $p'_a$ and the $y'_{a-f}$, the second alters $p'_m$ and the $y'_{m+g}$, with unit vectors $f,g$. No cell $a-f$ equals a cell $m+g$, since $\lambda(a-m)=L+1\ge3$ and $\lambda(f+g)\le2$. Compare values of $\ell$:

- $(p'_a,p'_m)$: vector $\Delta+e_1\notin D$, no interaction.
- $(p'_a,y'_{m+g})$: vector $\Delta+e_1-g$, in $Q$ only if $g=e_1$. This is the pair $(p'_a,y'_k)$.
- $(y'_{a-f},p'_m)$: only $f=e_1$, the pair $(y'_n,p'_m)$.
- $(y'_{a-f},y'_{m+g})$: vector $\Delta+e_1-f-g$, in $D$ only if $f=g=e_1$. This is the pair $(y'_n,y'_k)$.

Let $\eta$ be the value of $y'_n$ and $w\to w'$ the change of $y'_k$ when $y_m$ goes from $v$ to $v'$. Let $s=(\widehat Sy)_n-y_a$. Change $p'_a$ first, with $y'_n=\eta$ fixed, and then $y'_n$, with $p'_a=u'$ fixed. The second part comes from the last two pairs. It is exactly the image under $F$ of a change of $p_n$ and the change of $y_m$, in the state with $y_a=u'$. Since $E$ is conserved and $A(c)$ doesn't depend on $y_a$,
$$A(Fc)\,[p'_a:u\to u';\ y'_k:w\to w']\;=\;A(c)\,[p_n:G(s+u)-\eta\to G(s+u')-\eta\,;\ y_m:v\to v'] .\tag{T}$$
The left side doesn't depend on $p'_m$.

*The second forward neighbour.* Let $r=e_2-e_1$. Let $J\ge1$ be the largest number such that, for some $n$ and some state, $A[p_n;y_{n-\Delta}]$ depends on $p_{n+Jr}$. If there is none, let $J=0$. Put $z=a+(J+1)r$. Change $y_z$ from $o$ to $o'$. Change $p_{z-e_1}$ and $p_{z-e_2}$ at the same time so that $y'_{z-e_1}$ and $y'_{z-e_2}$ stay fixed. Note that $z-e_1=n+(J+1)r$ and $z-e_2=n+Jr$.

The left side of (T) stays the same:

- It doesn't depend on $p'_z$, by the choice of $J$.
- Any other altered value is $y'_i$ with $i=z+f$, $f\ne-e_1,-e_2$. Then $\ell(i-k)=\ell(\Delta)-(J+1)\varepsilon+\ell(f)>\ell(\Delta)-1$, so $y'_i$ and $y'_k$ don't interact.
- The values $w,w'$ don't change: $\lambda(z-k)=L\ge2$, so $z$ isn't a neighbour of $k$. Nor is $p_k$ altered, since $\lambda(z-e_i-k)=L-1\ge1$ for $i=1,2$.

On the right side, $y_z$ doesn't matter, because $\ell(z-m)>\ell(\Delta)-1$. The value $p_{z-e_1}=p_{n+(J+1)r}$ doesn't matter, by the choice of $J$. Only $p_{z-e_2}=p_{n+Jr}$ remains.

*Case $J\ge1$.* The cell $z$ isn't a neighbour of $n$, since $z-n=-Je_1+(J+1)e_2$. So $s$ and $\eta$ don't change. The cell $a$ isn't a neighbour of $z-e_2$, so $u$ and $u'$ don't matter for the change of $p_{n+Jr}$, which is $G(s'+o')-G(s'+o)$ with $s'$ fixed. By (H) such changes generate all changes of $p_{n+Jr}$. By (H) again, with $u,u'$ and $\eta$ free, the right side covers steps that generate all changes of $p_n$. So $A$ doesn't depend on $p_{n+Jr}$. This contradicts the choice of $J$.

*Case $J=0$.* Now $z=n+e_2$ is a neighbour of $n$, and $z-e_2=n$. So $s=\bar s+o$, where $o$ is the value of $y_z$, and $p_n$ is readjusted to keep $\eta$. Let $K(x)=A(c)[p_n:0\to x;\,y_m:v\to v']$. This function stays the same while $o$ varies. Put $\varphi(j)=K\big(G(\bar s+j)-\eta\big)$ for $0\le j\le2q-2$. The left side of (T) doesn't depend on $o$. So $\varphi(o+u')-\varphi(o+u)$ doesn't depend on $o\in\{0,\dots,q-1\}$, for all $u,u'\in\{0,\dots,q-1\}$. Taking $u'=u+1$ shows that all steps of $\varphi$ are equal, so $\varphi(j)=\varphi(0)+j\mu$. But $\varphi$ has at most $q$ different values at $2q-1>q$ places. So $\mu=0$, and the left side of (T) is zero for all $u,u'$. The state $Fc$ is arbitrary, since $F$ is a bijection. With $v,v'$ free, (H) shows that the changes $w\to w'$ generate all changes of $y'_k$. So $A=0$ in every state, a contradiction. $\square$

**Step 3.** *$D=\emptyset$, and $E$ consists of terms of one cell and of terms $W_{nm}(p_n,y_m)$ with $m=n$ or $m$ a neighbour of $n$.*

By step 2, $\max_Q\ell\le1$ for every $\ell$ as above. If $D\neq\emptyset$, then $\max_D\ell>0$, because $D=-D$. This contradicts step 1. So two values of $p$ never interact, nor two values of $y$. Among three variables, two belong to the same slice, so there are no interactions of three. Normalise all terms to be zero if an argument is zero:
$$\Delta E(0,c)=\sum_n\big[U_n(p_n)+V_n(y_n)\big]+\sum_{n,m}W_{nm}(p_n,y_m).$$

**Step 4.** *All terms vanish.* Fix a cell $m$ and change $p_m$ from 0 to $p$. Here let $N$ be the set of neighbours of $m$, $s=\sum_{n\in N}y_n$ and $g=G(s)$. Conservation says, for all $p$ and $y$,
$$V_m(g-p)-V_m(g)+\sum_{n\in N\cup\{m\}}\!\!\big[W_{nm}(y_n,g-p)-W_{nm}(y_n,g)\big]=U_m(p)+\sum_{n\in N\cup\{m\}}\!\!W_{mn}(p,y_n).\tag{C}$$

*A tool.* Let $K:\mathbb Z/q\to\mathbb C$ with $K(0)=0$. Suppose that for each $p$, $K(G(s)-p)-K(G(s))$ is the same for all $s$ in some $q$ consecutive whole numbers. **Then $K=0$.** Indeed, with $\gamma=G(s')-G(s)$, the difference $K(x+\gamma)-K(x)$ doesn't depend on $x$. The $\gamma$ with this property form a subgroup, which is everything by (H). So $K$ is a homomorphism from a finite group to $\mathbb C$, hence zero.

1. *$W_{mm}=0$.* Only two terms of (C) contain $y_m$. Comparing $y_m$ with $0$ gives $W_{mm}(y_m,g-p)-W_{mm}(y_m,g)=W_{mm}(p,y_m)$. The right side doesn't depend on $s$. Use the tool for $K=W_{mm}(y_m,\cdot)$.
2. *Neighbour terms are additive.* Let $a\ne b$ be neighbours of $m$, and $z,z'\geq0$ with $z+z'\le q-1$. Compare (C) for $(y_a,y_b)=(z+z',0)$ and for $(z,z')$. The sum $s$ is the same. The other $2d-2\ge2$ neighbours let $s$ run through at least $q$ consecutive numbers. The right sides differ by a quantity that doesn't depend on $s$. The tool, for $K=W_{am}(z+z',\cdot)-W_{am}(z,\cdot)-W_{bm}(z',\cdot)$, gives $W_{am}(z+z',\cdot)=W_{am}(z,\cdot)+W_{bm}(z',\cdot)$. With $z=0$, $W_{am}=W_{bm}$. So $W_{nm}(z,v)=z\,\alpha_m(v)$ for all $n\in N$, with $z$ read as a whole number $0,\dots,q-1$.
3. *They are bilinear.* Now (C) reads
$$V_m(g-p)-V_m(g)+s\,\big[\alpha_m(g-p)-\alpha_m(g)\big]=U_m(p)+p\sum_{n\in N}\alpha_n(y_n).$$
For $p=1$, everything except the last sum depends on $s$ only. So $\sum_{n\in N}\alpha_n(y_n)$ depends on $s$ only. As in 2, $\alpha_n(y)=\beta'_m\,y$ for all $n\in N$, with one number $\beta'_m$. The same argument at another cell gives $\alpha_m(y)=\beta_m\,y$. Here $y$ is again read as a whole number $0,\dots,q-1$.
4. *The slopes vanish.* Take $p=1$ and two sums $s\ne s'$ with the same $g$. Subtracting the two equations gives $\beta_m\,\big(\overline{g-1}-\overline g\big)=\beta'_m$, where the bar means the representative in $0,\dots,q-1$. For $s=0,1$ we have $g=0$, so $(q-1)\beta_m=\beta'_m$. For $s=2,3$ we have $g=1$, so $-\beta_m=\beta'_m$. Hence $q\beta_m=0$ and $\beta_m=\beta'_m=0$. So all $W_{nm}=0$.
5. *The rest.* Now $V_m(g-p)-V_m(g)=U_m(p)$. The tool gives $V_m=0$, and then $U_m=0$.

Two states $c,c'$ that differ in finitely many cells can both be set to 0 far from the change without altering $\Delta E(c,c')$. So $\Delta E=0$ for all such pairs. $\square$

*Remarks.* The Lean theorem covers $q\ge5$, and nothing is claimed for $q\le4$. For $\kappa\neq1$ the same proof works: $\kappa$ multiplies one side of (T) and of (C), $E\circ\Theta$ has the factor $\kappa^{-1}$, and item 4 again gives $q\beta_m=0$.

## 4. The torus

If the coordinates of two sites of $R$ along axis $i$ differ by at most $w_i-1$ and every side satisfies $L_i\ge2w_i+3$, a conserved sum is constant. Whether $E$ is conserved under a change at one site depends only on contents within $w_i+1$ sites of it. These form a box of at most $2w_i+3$ sites along each axis, which fits on the torus without overlap. So the same densities, repeated periodically on $\mathbb Z^d$, are conserved there, and sections 2 and 3 apply. $\square$

## 5. What is formal and what is not

| Statement | Lean | Paper only |
|---|---|---|
| Fronts, any abelian group, $2T>W+W'$ | `fronts` in `BasicRuleFronts` | |
| Independence of two regions | `independence`, `independence_any_start`, `cubes_independent` in `LocalIndependence` | |
| Mean of a product is the product of the means | `LocalIndependence.mean_of_product` | Sum over displacements at fixed wave number |
| Present values | `LocalIndependence.present_values_independent` | |
| The law of independent uniform values is invariant | `LocalIndependence.even_count_invariant` | |
| Failure at $T=R+S+1$ | | Section 1, and `bound.py` for small cases |
| Selected rule has no local energy, $\mathbb Z^d$ and torus | `RoundedMod.basic_rule_no_conserved_quantity`, `torus_basic_rule` | |
| Rounded rule, $q\ge5$ | `RoundedMod.rounded_rule_no_local_energy`; torus and complex values: `any_window_no_conserved_quantity`, `torus_any_window` | |
| $d=1$ is different | `RoundedMod.one_dimension_gliders`, on a ring | |

The Lean proof for the rounded rule uses the idea of step 2 in section 3 but orders the argument differently. Sections 2 to 4 are independent paper proofs of statements that Lean also checks.
