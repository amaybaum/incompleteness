# Two constraints imposed by the reciprocal arms

F1-A · This argument retains all initial constants allowed by the [scope](SCOPE.md). It uses the [release criterion](RELEASE.md) for U. In particular, it does not take the sufficient condition in the design review as necessary.

## 1. Propagating an equality backwards

Put $p=(h1)_1$, $q=(f1)_1$, $h=H_3$, $f=F_3$, $j=H_5$ and $B=F_5$. All are functions of the initial state. Write $D=(d2)_3$ as before. For any involutive drive the following equivalence holds pointwise.

$$
\begin{aligned}
 H_7=B
 &\iff (h2)_6=R_4\\
 &\iff (h1)_5=h\\
 &\iff S_4=(h2)_2\\
 &\iff (f1)_3=p\\
 &\iff (f2)_2=x\\
 &\iff F_1=b_{f1}.
\end{aligned}
$$

For the first step compare $H_7+j=g((h2)_6+R_6)$ with $B+j=g(R_4+R_6)$. Either equality determines the other by injectivity. In the next step compare $(h2)_6+(h2)_4=g((h1)_5+j)$ with $R_4+(h2)_4=g(h+j)$, the latter obtained by **inverting** the update at $H_5$. Use $g^{-1}=g$ at each such turn. The next common operands are $(h2)_4$, $(h1)_3$, and $S_2$. In the last step use $(f2)_2=g(q+F_1)-a_{f2}$ and $q=g(x+a_{f2})-b_{f1}$. Thus equality does not require a linear drive or time-reversal of the whole installation. It follows from symmetric ports, the lag subtraction and the local involution.

The same argument on the shorter path from the other arm gives

$$
 (f1)_5=f
 \iff S_4=(f2)_2
 \iff (h1)_3=q
 \iff (h2)_2=x
 \iff H_1=b_{h1}.
$$

The relevant initial lags here are those **next to the source**. Neither equality of the initial constants depends on $x$ or $y$. Consequently each of these two equalities holds on every start of a full calibration or on none.

## 2. What a common calibration would require

Suppose U holds. Its exact criterion gives $A=(f2)_6+R_6=k$ constant. There is a unique $x_*$ with $e(x_*)=k$, and $B=D$ away from $x_*$. Here $e=(d1)_4$ is a permutation of $x$. A joint calibration would also require $H_7$ and $j$ each to be permutations of $x$.

**The exceptional value is compulsory.** If $F_1=b_{f1}$ then $H_7=B$ takes at most two values. Otherwise $H_7\ne B$ on every start. In this second case if $B$ always equals $D$, then $H_7$ never takes $D$. Neither situation gives a permutation. Hence J forces all three conditions

$$
 F_1\ne b_{f1},\qquad B(x_*)\ne D,\qquad H_7(x_*)=D .
$$

In particular every realization of the everywhere-blank version of R8 fails H, even with unconstrained tuning of the other constants. This is a limitation of that route.

**The other arm must also be misaligned.** Put $\delta=(f1)_5$, $d=(d1)_2$, $f_*=f(x_*)$, $M=(f2)_4$ and $T=R_4$. The native relations are

$$
\begin{aligned}
 e+d&=g(f+D),\\
 M+T+e&=g(B+f),\\
 k+M+T&=g(\delta+B)+g(j+B).
\end{aligned}
$$

The middle line uses involution. Away from $x_*$, $M+T=d$, so $k+M+T=g(f_*+D)$. At $x_*$, $e=k$ and the middle line gives $k+M+T=g(f_*+B)$. Both cases give one constraint on the actual return.

$$
 g(\delta+B)+g(j+B)=g(f_*+B).
$$

If $H_1=b_{h1}$ then $\delta=f$. At the exceptional label $g(j+B)=0$, so $j=-B(x_*)\ne-D$. Elsewhere $B=D$ and $j=-D$ would force $f=f_*$, impossible because $f$ is injective. Thus $j$ would omit $-D$. This contradicts its required permutation. Consequently J requires $H_1\ne b_{h1}$ as well.

These necessary conditions involve the installed feedback. An unconstrained memory with the same number of slots need not obey them. A failure to produce the exceptional response, without proof that it is impossible, does not exclude a joint calibration. No attribution to a freely varied archive bit or independent later choice follows.
