# Coverage of the joint archive and actuator test

**Goal link · #914, row 20.** Can one setting of the initial constants retain the first label at the archive through tick 7 and deliver the second label to the actuator at 7? This argument establishes the domain and tests that suffice for that finite question. It gives no verdict on the existence of a common setting.

The [apparatus](../archive-second-write-914/SCOPE.md) has the following reciprocal unit edges, with repeated names identifying one site.

~~~text
S — h1 — h2 — H — R — F
S — f1 — f2 — F
F — d1 — d2 — d3 — d4 — d5 — Y
~~~

Write $a_i=i_0$, $b_i=i_{-1}$ for the two starting slices, with the subscript on a whole site name denoting the tick. The synchronous updates satisfy

$$
 i_{t+1}+i_{t-1}=g\left(\sum_{j\sim i}j_t\right),\qquad g(t)=t^3\quad\text{in }\mathbb F_5 .
$$

The cube is multiplicative, odd and self-inverse, since $t^4=1$ off zero and $g(0)=0$. Hence one may interchange the two sides' sums by applying $g$. All arguments include zero.

The independent uniform labels $x=a_S$ and $y=b_Y$ range over all 25 ordered pairs for each fixed calibration. A decoder uses just $(i_t,i_{t-1})$ at its cut. The same pair must always give the same target across those attempts. P requires $x$ at both H and F at 3 and prior ignorance through 2. H adds an archive read of $x$ at every cut from 4 through 7. U adds to P a read of $y$ at F at 7 and prior ignorance through 6. J requires H and U together. Each ignorance test uses the entire earlier sequence of both sites' pairs starting at 0. For a fixed calibration and fixed other label, this sequence must be identical across the target label.

## 1. Which slots matter

Give colour zero to $S,h2,f2,R,d1,d3,d5$ and one to $h1,f1,H,F,d2,d4,Y$. For an output at $i,t+1$ the colour plus time modulo two is the same for every neighbour at $t$ and for the lag at $i,t-1$. Thus the two sectors evolve separately. Both labels belong to sector zero, including the **lag** at Y. Its other twelve positions, in physical order, are

$$
 (b_{h1},a_{h2},b_H,a_R,b_F,a_{f2},b_{f1},a_{d1},b_{d2},a_{d3},b_{d4},a_{d5}).
$$

The opposite fourteen positions may be fixed arbitrarily. Even if independent stock is left free, each view has opposite-slot support independent of the whole relevant sector. In particular the same nonempty opposite support accompanies every relevant-slot possibility. Any relevant value shared between two targets produces a shared pair. Five targets therefore require five disjoint nonempty subsets of five values, each a singleton. Conversely a permutation of the target in that slot suffices. The pooling over the other label is essential. At both recipients the relevant slot is current on odd ticks and lag on even ticks. The opposite sector contributes an independent process to the full joint prefix even when there are correlations across times within that process. It can be set to zero throughout by zero initial data.

A current can first affect a site no earlier than the distance to it. A starting lag appears first at its own site at tick 1 by subtraction, adding one tick to the distance bound. These statements follow inductively from the two kinds of operands above. From S to H and F the first distances are 3, each along a unique shortest path. From the Y lag the first possible times at F and H are 7 and 9. Neither local slot nor their joint histories can leak the target before the corresponding first times. Along a unique first path the other operands are still independent of the incoming label, so the first influence propagates by bijections for fixed surroundings.

A successful decoder with independent free stock stays valid on restricting to any fixed stock in its support. The distance bounds preserve ignorance after that restriction, even pointwise with all other data fixed. Thus fully fixed preparations suffice for existence. Failure with one free nuisance would concern a common decoder over its entire range. It would give no general prediction that replacing one calibrated constant by another, with a decoder of its own, spoils the service.

## 2. Recovering both initial slices

Represent the twelve coordinates by the nine

$$
 (p,q,u,v,w,z,C,d,D)=(a_{h2},a_{f2},b_{h1},b_{f1},H_1,F_1,R_2,(d1)_2,(d2)_3)
$$

and the three $a_{d1},a_{d3},a_{d5}$, abbreviated $a_1,a_3,a_5$. In tail subscripts alone let $b_2=b_{d2}, b_4=b_{d4}$. Starting with the physical coordinates, the recurrence gives

$$
\begin{aligned}
 w&=g(p+a_R)-b_H, & z&=g(q+a_R+a_1)-b_F,\\
 I&=(d2)_1=g(a_1+a_3)-b_2, & K&=(d4)_1=g(a_3+a_5)-b_4,\\
 C&=g(w+z)-a_R, & d&=g(z+I)-a_1,\\
 N&=(d3)_2=g(I+K)-a_3, & D&=g(d+N)-I .
\end{aligned}
$$

In particular there is no label dependence. In the other direction fix arbitrary values of the nine and the three. Copy $p,q,u,v$ into their physical positions and solve in order

$$
\begin{aligned}
 a_R&=g(w+z)-C,\\
 b_H&=g(p+a_R)-w,\qquad b_F=g(q+a_R+a_1)-z,\\
 I&=g(d+a_1)-z,\qquad b_2=g(a_1+a_3)-I,\\
 N&=g(D+I)-d,\qquad K=g(N+a_3)-I,\\
 b_4&=g(a_3+a_5)-K .
\end{aligned}
$$

For this lift the first two lines recover $w,z$ on updating and hence recover $C$. The tail gives back $I,K$ by subtraction, then $d,N,D$ by $g^2=\mathrm{id}$ applied to $d+a_1,N+a_3,D+I$, respectively. Conversely for an arbitrary physical start the extracted $C$ first restores $a_R$, whence $w,z$ restore the two lags. The extracted $d$ restores $I$ and its lag. The extracted $D$ then restores $N$, hence $K$ and its lag. All other entries were copied. This proves both compositions, including uniqueness for fixed $a_1,a_3,a_5$.

Thus every nine-tuple has exactly $5^3=125$ distinct lifts in the twelve positions. The canonical choice is $a_1=a_3=a_5=0$. Opposite-sector assignments would contribute a separate factor of $5^{14}$ to counts of fully specified stock.

## 3. All views on every lift

The tail beyond $D$ still has a role. In particular $Y_1=g(a_5)-y$. Put

$$
 E=(d5)_2=g(K+Y_1)-a_5,\quad G=(d4)_3=g(N+E)-K,\quad
 \eta=(d3)_4=g(D+G)-N .
$$

This is a permutation of $y$ independent of $x$ for **each** lift. Earlier tail values may differ between lifts. In particular an assumption that all histories are identical would be unwarranted.

Here are the entire arm dependencies, with $r,s$ the first sites at 1, $P_2,Q_2$ the second sites at 2, $\alpha,\beta$ and $\gamma,\delta$ the first sites at 3 and 5, and $L,M$ the second sites at 4, in archive and actuator order. Write $V=S_2$, $Z=S_4$, $T=R_4$. Updating from the preceding slices gives

$$
\begin{aligned}
 r&=g(x+p)-u, & s&=g(x+q)-v,\\
 V&=g(r+s)-x, & P_2&=g(r+w)-p,\quad Q_2=g(s+z)-q,\\
 h&=H_3=g(P_2+C)-w, & f&=F_3=g(Q_2+C+d)-z,\\
 \alpha&=g(V+P_2)-r, &\beta&=g(V+Q_2)-s,\\
 L&=g(\alpha+h)-P_2, & M&=g(\beta+f)-Q_2,\\
 T&=g(h+f)-C, & Z&=g(\alpha+\beta)-V,\\
 j&=H_5=g(L+T)-h, &\gamma&=g(Z+L)-\alpha,\quad \delta=g(Z+M)-\beta .
\end{aligned}
$$

The only additional tail operand entering a reader at 5 is $e=(d1)_4=g(f+D)-d$. The maps $h,f$ and hence also $e$ are permutations of $x$. With $B=F_5$ the remaining updates into the readers use

$$
\begin{aligned}
 B&=g(M+T+e)-f,\\
 (h2)_6&=g(\gamma+j)-L,\qquad (f2)_6=g(\delta+B)-M,\\
 R_6&=g(j+B)-T,\qquad A=(f2)_6+R_6,\\
 (d2)_5&=g(e+\eta)-D,\qquad (d1)_6=g(B+(d2)_5)-e,\\
 H_7&=g((h2)_6+R_6)-j,\\
 F_7&=g\big(A-e+g(B-D+g(e+\eta))\big)-B .
\end{aligned}
$$

These exhaust the incident edges and the subtracted lags at each required odd cut. The relevant entries of the H and F pairs, by tick, are

| Tick | Slot | H | F |
|---|---|---|---|
| 0 | lag | $b_H$ | $b_F$ |
| 1, 2 | current, then lag | $w$ | $z$ |
| 3, 4 | current, then lag | $h$ | $f$ |
| 5, 6 | current, then lag | $j$ | $B$ |
| 7 | current | $H_7$ | $F_7$ |

The first two rows give the full relevant prefix for $x$. The first four do so for $y$. Every entry in the former is constant and every entry in the latter is fixed given $x$. The other slots obey §1. In particular the lag at 6 can still be exact when the next archive current fails. No other tail path enters the required views. All relevant read values except $F_7$ are fixed by the nine and $x$. Between lifts with tail permutations $\eta_1,\eta_2$, pairing $y$ with $\eta_2^{-1}(\eta_1(y))$ equates the last actuator currents for **all** $x$ at once. This preserves the decoder test in both directions. The prefixes stay ignorant even if their constant entries change. This proves invariance of P, H, U and J and justifies using the full range of $\eta$ as second-label coordinates for the decision.

## 4. The exception and the two ports

Apply the [release argument](../archive-second-write-914/RELEASE.md) directly to the preceding views. Let $T_b$ add $b$, and write $\mathcal Q_b=gT_bg$, composing from right to left. Use $e$ as the first input, $t=\eta$ as the second, and put $b=B-D$. As a function of $t$ the output $F_7+D$ is

$$
 W_e=T_{-b}\mathcal Q_{A-e}T_b\,gT_e .
$$

All these maps are permutations. By §1 exact release requires them to coincide. Suppose they all equal $W$. Fix any $t$ and choose the unique $a$ such that $W(t)=g(t+a)$. At $e=a$ the conjugate of $\mathcal Q_{A-e}$ then fixes a point. Only a zero translation can do this under conjugation, forcing $A=a$ there and $W=gT_a$ everywhere. Cancelling $gT_e$ gives $T_{-b}\mathcal Q_{A-e}T_b=\mathcal Q_{a-e}$.

When $e\ne a$, both $\mathcal Q$ factors generate the order-five group of conjugated translations. A nonzero translation cannot normalize this group. Indeed its action by conjugation would have order dividing both five and four, the orders of the translation and of the automorphism group of a cyclic group of order five. Hence the action would be trivial. A permutation commuting with a nonzero translation is itself a translation, as its image at zero fixes the entire cycle. All $\mathcal Q$ would then be translations and $g$ would normalize translations. This makes $g(t+1)-g(t)$ constant, impossible since $g$ fixes 0 and 1 and interchanges 2 and 3. Thus $b=0$ and $A=a$ at every $e\ne a$. Conversely $A=a$ throughout and $B=D$ away from $e=a$ give $W_e=gT_a$ even at $e=a$ where $\mathcal Q_0$ is the identity. This proves the release criterion.

Write a star for the unique input $x_*$ with $e=a$ and call the four other inputs regular. Set

$$
 \epsilon=M+T-d=g(\beta+f)+g(h+f)-g(f+z).
$$

The second expression uses $Q_2+C+d=g(f+z)$. Since $B=g(\epsilon+g(f+D))-f$, the support of $\epsilon$ is exactly where $B\ne D$. Under U this support is contained in $\{x_*\}$. Also $A+M+T=g(\delta+B)+g(j+B)$. On regular inputs the left side equals $a+d=g(f_*+D)$, and at the star it equals $e+M+T=g(f_*+B)$. Thus the physical return must obey

$$
 g(\delta+B)+g(j+B)=g(f_*+B)
$$

on all five inputs.

The [feedback identities](../archive-second-write-914/FEEDBACK.md) follow by interchanging operand sums using $g^2=\mathrm{id}$. Equality in any entry propagates both ways along its chain.

$$
\begin{aligned}
 H_7=B &\ \Longleftrightarrow\ (h2)_6=T
 \ \Longleftrightarrow\ \gamma=h
 \ \Longleftrightarrow\ Z=P_2\\
 &\ \Longleftrightarrow\ \beta=r
 \ \Longleftrightarrow\ Q_2=x
 \ \Longleftrightarrow\ z=v,\\
 \delta=f &\ \Longleftrightarrow\ Z=Q_2
 \ \Longleftrightarrow\ \alpha=s
 \ \Longleftrightarrow\ P_2=x
 \ \Longleftrightarrow\ w=u .
\end{aligned}
$$

For example $B+j=g(T+R_6)$ and $T+L=g(h+j)$ give the first two steps. Next compare $\gamma+\alpha=g(Z+L)$ with $h+\alpha=g(P_2+L)$, then use $Z+V=g(\alpha+\beta)$ and $P_2+V=g(\alpha+r)$. The last two comparisons use $\beta+s=g(V+Q_2)$, $r+s=g(V+x)$ and $s+v=g(x+q)$. The second row follows by the corresponding exchanges of arm variables, starting with $\delta+\beta=g(Z+M)$ and $f+\beta=g(Q_2+M)$.

Under J both $H_7$ and $j$ must permute $x$. If $z=v$, then $H_7=B$ has at most two values under U. Hence $z\ne v$, so $H_7$ differs from $B$ everywhere and can take $D$ only at the star. It must do so, with $B_*\ne D$. If $w=u$, then $\delta=f$, so the star return gives $j_*=-B_*\ne-D$. At regular inputs $j=-D$ would force $f=f_*$, also impossible. This would omit $-D$ from $j$. Thus both port inequalities and a **single nonzero** $\epsilon$ are necessary for J. They cannot filter the separate service counts. In particular intersecting U first with this single exception and then with the archive reads at 4, 5, 6 and 7 must yield exactly J.

## 5. Normalization preserves pooled decoding

Use the [change of variables](../archive-second-write-914/PROOF.md) only for possible J solutions. First send $x$ to $x+q$ and the nine coordinates to

$$
 (p-q,0,u+z,v-z,w+z,0,C-q,d,D-z).
$$

Substitution in §3 gives the following increments before scaling.

| Increment | Entries |
|---|---|
| $-z$ | $r,h,\beta,\gamma,B,H_7$ |
| $z$ | $s,f,\alpha,\delta,j$ |
| $-q$ | $V,L,M$ |
| $q$ | $P_2,Q_2,T,Z$ |
| $0$ | $\epsilon,A,e$ |

For example $h+f$, $\beta+f$, $f+D$, $B-D$, $\gamma+j$ and $j+B$ are unchanged. With equal tail coordinates $\eta$, the last current $F_7$ gains $z$ because only its outer subtraction changes. Now let $k=v-z\ne0$ in the original coordinates. Multiply even-time entries by $k$ and odd-time entries by $k^{-1}$. Since $g(k)=k^{-1}$, the update commutes with this alternating scale, including the lag subtraction. The combined map gives

$$
 (p',q',u',v',w',z',C',d',D')
 =\left(k(p-q),0,\frac{u+z}{k},1,\frac{w+z}{k},0,k(C-q),kd,\frac{D-z}{k}\right).
$$

For any choice of lifts with tail maps $\eta,\eta'$ the input correspondence is

$$
 x'=k(x+q),\qquad y'=(\eta')^{-1}(k\eta(y)).
$$

These are separate permutations of the labels. In particular matching the tail does not use $x$. The transformed currents $h',f',j',B',H'_7,F'_7$ are respectively

$$
 \frac{h-z}{k},\quad\frac{f+z}{k},\quad\frac{j+z}{k},\quad
 \frac{B-z}{k},\quad\frac{H_7-z}{k},\quad\frac{F_7+z}{k}.
$$

The same relabelings apply to their lag reads. They are bijections fixed at a cut, so collisions and exactness transfer both ways. The full earlier prefixes still obey §3, including any changed initial constants. There is no input-dependent choice of decoder or restriction of support.

For a normalized representative choose $q,z$ arbitrarily and $k$ nonzero. The inverse assigns

$$
 p=q+p'/k,\quad u=ku'-z,\quad v=z+k,\quad w=kw'-z,\quad
 C=q+C'/k,\quad d=d'/k,\quad D=z+kD'.
$$

Substitution cancels the two shifts and the scale in either order of composition. The recovered tuple reveals $q,z,k=v-z$ and uniquely normalizes back to the representative. Consequently each normalized J solution has $5\cdot5\cdot4=100$ distinct effective tuples and different representatives have disjoint sets. This factor addresses only the normalized comparison for J. The 125 physical lifts per effective tuple in §2 are independent of it.

## 6. Recovering the first archive code and the delay

Work henceforth in $q=z=0,\ v=1$ for reconstruction, as in the [permutation reduction](../archive-second-write-914/RESULT.md). Put $\ell=C+d$. Given $p,u,\ell$, the upstream data are

$$
 s=g(x)-1,\quad r=g(x+p)-u,\quad f=\mathcal Q_{\ell}(s),\quad
 \beta=g\big(g(r+s)-x+g(s)\big)-s.
$$

Each $r$ occurs once. Solving $\epsilon=0$ gives the unique value

$$
 \widehat h(r)=g\big(g(f)-g(\beta+f)\big)-f.
$$

For J the physical map differs from it at exactly one argument by §4. The physical map on $r$ is $T_{-w}\mathcal Q_{C-p}T_w$, by $h=g(g(r+w)+C-p)-w$. It is even, either the identity or a five-cycle. Its sign concerns this map, independently of the permutation $x\mapsto r$.

Changing one entry of a permutation to a different value duplicates exactly one image, with multiplicity two, and omits one. With that pattern the only possible repairs put the missing image at one of the two duplicated positions. The resulting permutations differ by one transposition of outputs, so exactly one is even. The changed argument identifies $x_*$ through $r$. This includes the case where a repair fixes its changed argument. Any other multiplicities exclude J for the triple. No offset of $h,\beta$ or $f$ has been divided out.

One more necessary relation will be useful in every branch. Since $j$ must be a permutation, the four regular pairs $j(x)\mapsto\delta(x)$ give four distinct arguments. By the return equation with $B=D$ they must agree with

$$
 \pi_D(t)=g\big(g(f_*+D)-g(t+D)\big)-D.
$$

Conjugating by $t\mapsto g(t+D)$ gives the reflection $t\mapsto g(f_*+D)-t$. Thus $\pi_D$ is an involution with exactly one fixed point $r_0$. It satisfies $g(r_0+D)=g(f_*+D)/2$, giving $r_0=2 f_*+D$ since $g(1/2)=2$. Repeated regular images rule out J. Otherwise the unique completion sends the missing argument to the missing image and must be that reflection in the original coordinates. Its fixed point forces $D=r_0-2 f_*$. The fixed point can be the missing argument itself. The completed value at $j_*$ serves only to identify the permutation. There is no requirement that it equal the physical $\delta_*$. The entire reflection formula on the regular inputs still needs checking.

## 7. Three exhaustive reconstruction branches

**Nonidentity repair.** Cover all $5^3$ triples $(p,u,\ell)$. For a nonidentity even repair require a five-cycle. Realization requires a $w$ such that $g(h+w)-g(r+w)$ is constant over all five entries. Its common value is $C-p$ and must be nonzero. Conversely this equality recovers the entire repaired map by applying $g$. Two different $w$ would conjugate one nontrivial $\mathcal Q$ to another by a nonzero translation, impossible by §4. Thus there is at most one realization. This fixes $C$ and $d=\ell-C$, and §3 gives $j,\delta$ without $D$. Require the permutation of $j$ and infer $D$ by the regular correspondences of §6. Cycle type alone is insufficient.

**Identity repair.** Here $C=p$, $h=r$ and $d=\ell-p$. The identity $g(\alpha+r)=V+P_2$ gives $L=V$, hence $\gamma=\beta$ by $Z+V=g(\alpha+\beta)$. Also

$$
 g(j+r)=g(r+s)-g(r+u)+g(r+f)
$$

since $g(r+u)=x+p$. Thus $j$ is independent of $w$. Let $m=j_*-f_*$ and $\lambda=g(f_*+D)$. From §3 one obtains

$$
 g(H_7+j)=g(\gamma+j)+g(j+B)-g(h+j).
$$

At the star substitute $H_7=D$, $D=g(\lambda)-f_*$ and $B_*=g(\lambda+\epsilon_*)-f_*$. This gives

$$
 \mathcal Q_m(\lambda)-\mathcal Q_m(\lambda+\epsilon_*)=g(\beta_*+j_*)-g(h_*+j_*).
$$

The two identity cases use different third coordinates.

1. **$m\ne0$.** Cover all $5^3$ triples $(p,u,\ell)$ independently, requiring the identity repair and this nonzero difference. Reducing powers using $t^5=t$ gives $\mathcal Q_m(t)=t+3mt^2+3m^2t^3+m^3$. The difference equation is quadratic in $\lambda$ with leading coefficient $-9m^2\epsilon_*\ne0$. Keep every distinct field root, including zero if present and the single value for a double root. Each gives one $D=g(\lambda)-f_*$. A rootless equation excludes the triple.
2. **$m=0$.** Cover all $5^3$ triples $(p,u,D)$. For a solution $j_*=f_*$ implies $V_*=p$ by $L=V$ and $T=g(h+f)-p$. Hence $g(r_*+s_*)=x_*+p=g(r_*+u)$ and $s_*=u$, specifying exactly one prospective input. The difference equation becomes $-\epsilon_*=g(\beta_*+f_*)-g(h_*+f_*)$, so §4 gives $2g(\beta_*+f_*)=g(f_*)$. Since $g(1/2)=2$, this yields $\beta_*=f_*$ even if $f_*=0$. Thus $\ell=g(\beta_*)-g(u)$. Reconstruct the repair afresh at this $\ell$, requiring identity, the same star, $C=p$ and $m=0$. The difference equation here cannot determine $D$.

For either identity case the physical star return forces $w$. Evaluate these equations in order with every entry taken at the star.

$$
\begin{aligned}
 \delta&=g\big(g(f+B)-g(j+B)\big)-B,\\
 \alpha&=g\big(g(\delta+\beta)+g(\beta+s)-g(\beta+f)\big)-\beta,\\
 w&=g\big(g(\alpha+r)-V+p\big)-r .
\end{aligned}
$$

The second follows from $g(\delta+\beta)=Z+M$, $Z+V=g(\alpha+\beta)$ and $V+Q_2=g(\beta+s)$. The third follows from $V+P_2=g(\alpha+r)$. All are invertible by involution, with no nonzero-input hypothesis. They use the actual $B_*$.

**Both directions.** A normalized J solution necessarily enters one of these branches and all its forced entries are recovered. Its branch, triple and, where applicable, root are determined by the solution, so distinct valid paths cannot give duplicate solutions. The 125 visits in each branch count parameter triples. They count neither effective tuples nor lifts.

Conversely a candidate is tested by recomputing the full §3 equations. Check both inequalities, realization of the repaired map, the actual singleton support, both archive permutations, the regular reflection and the physical return including $\delta_*$ and $H_7(x_*)=D$. For these returns,

$$
 A=g(f_*+B)-d-\epsilon=g(f_*+D)-d=e(x_*)
$$

on the regular inputs by $B=D,\epsilon=0$, and at the star by $\epsilon_*=g(f_*+B_*)-g(f_*+D)$. This is the full release condition of §4. Together with the prefixes and lag reads it suffices for J. The literal full-pair tests over all 25 inputs remain a direct check of that conclusion. Neither a completed return nor a restriction to nonzero local offsets is needed to decide a physical read.

## 8. Control predictions

**Release witness.** Zero relevant stock gives zero effective constants. Put $t=g(x)$. The arm equations give $r=s=t$, $V=2x$, $P_2=Q_2=x$, $h=f=\alpha=\beta=t$, $L=M=2x$, $T=3x$, $Z=x$ and $e=x$. Thus $j=-t$, $B=0$, $\gamma=\delta=t$. At tick 6 the second arm sites carry $-2x,-x$ and the relay carries $x$, giving $H_7=0$ and $A=0$. The tail has $\eta=-g(y)$, so $F_7=g(\eta)=-y$. This gives U, with no exception in $B$. The archive still reads $-t$ in the lag at 6, then fails at 7 because all five first labels give the same pair for fixed opposite stock.

**Retention witness.** The physical tuple $(-1,1,-1,-1,-1,0,0,0,2,0,-2,0)$ gives $I=3,K=2,N=0$ and effective tuple $(1,0,-1,0,1,0,2,2,0)$. Again $\eta=-g(y)$ since $E=g(2-y)$ and $G=-y$. Put $r=g(x+1)+1$, $t=g(x-1)$. Here $Q_2=x$, $\beta=r$ and $f=t$. For the archive a polynomial check uses $x=g(r-1)-1$ and $r^5=r$. Substituting gives

$$
\begin{aligned}
 t&=3+4r+3r^2+2r^3,\qquad h=g(g(r+1)+1)-1=-t,\\
 V+P_2&=g(r+s)+r^2+2=4r+r^3+3r^4,\\
 \alpha+h&=g(V+P_2)-r-t=2+2r+r^3-r^4,\\
 L+T&=g(\alpha+h)-g(r+1)-1=1+r+2r^2+r^3,\\
 j&=g(L+T)+t=4+3r^3 .
\end{aligned}
$$

Also $T=-2$, $e=x+2$ and $M=g(r+f)-x$. Hence $B=r$ and $H_7=B$ by $z=v$. All three archive codes are permutations. Their intervening lag reads are exact. U fails because $B$ has five distinct values, violating §4.

For an explicit collision, substitution at $x=-1$ gives $(e,B,j,\delta,M,T)=(1,1,2,-1,3,3)$, so $A=1$ and $F_7=g(1-g(y))$. At $x=0$ the corresponding entries are $(2,2,3,1,1,3)$, so $A=3$ and $F_7=g(1+g(2+g(2-g(y))))-2$. The second expression gives $-1$ at $y=0$. Solving the first for the same value gives $y=3$. Thus $(-1,3)$ and $(0,0)$ share the actuator pair $(-1,0)$ with zero opposite stock. Any fixed opposite stock still gives the same lag on both attempts.

**Readout controls.** The synthetic actuator pair $(x+y,0)$ is invertible in $y$ given $x$, yet $(0,1)$ and $(1,0)$ as inputs give the same pair with different second labels. A prefix with a coordinate leaking the target at fixed other label fails the joint ignorance test even if the eventual read is exact. An archive pair with fixed current and a permutation of $x$ in its lag passes at 4 or 6. These are checks of the readout alone.

**Comparison controls.** For the nine digits in §2 order the index is the base-five integer with $p$ most significant and $D$ least significant. Repeated Euclidean division by five recovers uniquely the digits from $D$ to $p$, retaining leading zeros. The all-zero tuple has index 0 and the all-four tuple has index $5^9-1=1{,}953{,}124$. Thus a full consecutive sweep with 25 distinct pairs per index covers $1{,}953{,}125$ effective preparations and $48{,}828{,}125$ trajectories. Bit $i\bmod 8$ of byte $\lfloor i/8\rfloor$ represents index $i$, starting with the low bit. The last index uses bit 4 of byte 244140, leaving the three higher bits zero. Exact equality of these 244141-byte vectors detects equality of the sets in both directions. Two empty sets agree. Replacing one member by a different absent member keeps the size but changes two bits and must be detected. The corresponding normalized sets must agree as well, with the multiplicities of §5 checked before deduplication.
