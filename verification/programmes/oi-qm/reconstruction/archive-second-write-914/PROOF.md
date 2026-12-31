# A retention witness and a reduction of joint service

F1-A · Analytical reduction for the [fixed graph](SCOPE.md). Read [the exact release test](RELEASE.md) and [the two feedback identities](FEEDBACK.md) first. We establish H and give an equivalence for J with a smaller problem. Its solvability is a separate question.

## 1. Separate the last delay from the two arms

Use the following nine constants, with $C$ denoting the relay at tick 2.

$$
 p=a_{h2},\quad q=a_{f2},\quad u=b_{h1},\quad v=b_{f1},\quad
 w=H_1,\quad z=F_1,\quad C=R_2,\quad d=(d1)_2,\quad D=(d2)_3 .
$$

Here $p,q$ denote initial coordinates, unlike the tick-one variables in FEEDBACK. Use $r,s$ for those tick-one values. For each $x$, the update through the two arms is

$$
\begin{aligned}
 r&=g(x+p)-u,&s&=g(x+q)-v,\\
 V&=S_2=g(r+s)-x,&P_2&=g(r+w)-p,&Q_2&=g(s+z)-q,\\
 h&=g(P_2+C)-w,&f&=g(Q_2+C+d)-z,\\
 \alpha&=g(V+P_2)-r,&\beta&=g(V+Q_2)-s,\\
 L&=g(\alpha+h)-P_2,&M&=g(\beta+f)-Q_2,\\
 T&=g(h+f)-C,&Z&=g(\alpha+\beta)-V,\\
 j&=g(L+T)-h,&\gamma&=g(Z+L)-\alpha,&\delta&=g(Z+M)-\beta .
\end{aligned}
$$

$P_2,Q_2$ are the second arm sites at tick 2. The pairs $(h,f)$, $(\alpha,\beta)$ are the recipients and first arm sites at 3. $L,M,T,Z$ are the second arm sites, relay and source at 4. At 5, $j=H_5$ and $\gamma,\delta$ are the first arm sites. None of these expressions uses $D$.

Put $\epsilon=M+T-d$. Inverting the tick-three and tick-five updates where needed gives

$$
\begin{aligned}
 \epsilon&=g(\beta+f)+g(h+f)-g(f+z),\\
 B&=g(\epsilon+g(f+D))-f,\\
 A&=g(\delta+B)+g(j+B)-M-T,\\
 H_7&=g\big(g(\gamma+j)+g(j+B)-g(h+j)\big)-j .
\end{aligned}
$$

In particular $B=D$ exactly when $\epsilon=0$. The last line includes the response of both neighbours of the archive. It follows by adding their tick-six updates and using $L+T=g(h+j)$.

These nine constants can indeed be specified at preparation. Given the first four, pick $a_R=g(w+z)-C$. Then $b_H,b_F$ set $w,z$ by subtraction for any choice of $a_{d1}$. Choose $a_{d3},a_{d5}$ freely. Set $b_{d2}$ to obtain the desired $d$ through $(d2)_1$. With these fixed, $b_{d4}$ sets $D$ bijectively through $(d4)_1,(d3)_2$. This is a reparametrization of calibrated starts. No later site is controlled. The remaining dependence of the actuator code on the delay is harmless for a fixed calibration, since $\eta$ is always a permutation of $y$.

## 2. Retention is feasible

Choose

$$
 (p,q,u,v,w,z,C,d,D)=(1,0,-1,0,1,0,2,2,0).
$$

For example the original twelve symbols in the order

$$
 (b_{h1},a_{h2},b_H,a_R,b_F,a_{f2},b_{f1},a_{d1},b_{d2},a_{d3},b_{d4},a_{d5})
$$

are $(-1,1,-1,-1,-1,0,0,0,2,0,-2,0)$. Indeed $(d2)_1=3$, $(d4)_1=2$, $(d3)_2=0$, yielding $d=2$ and $D=0$.

**Construction.** Align $F_1=b_{f1}$ so the archive at 7 inherits $B$ by FEEDBACK. This also gives $Q_2=x$ and $\beta=r$. Arrange $D=0$ and opposite first inscriptions $h=-f$. Then $T=-C$ and $e=x+C$ in this calibration. They cancel the lag in $M=g(r+f)-x$, leaving $B=r$. This explains why a permutation can return at 7. The intermediate archive cut is a separate constraint.

**Polynomial certificate.** Write $t=g(x-1)$ and $r=g(x+1)+1$. Use $x=(r-1)^3-1$ and reduce powers by $r^5=r$ throughout. This is an identity of functions including zero. From §1,

$$
\begin{aligned}
 s&=g(x)=2+r+3r^2+3r^3,\\
 f&=t=3+4r+3r^2+2r^3,\\
 h&=g(g(r+1)+1)-1=-t.
\end{aligned}
$$

For the tick-five check let $Y'=V+P_2=g(r+s)+r^2+2$. Then

$$
\begin{aligned}
 Y'&=4r+r^3+3r^4,\\
 \alpha+h&=(Y')^3-r-t=2+2r+r^3-r^4,\\
 L+T&=(\alpha+h)^3-g(r+1)-1=1+r+2r^2+r^3,\\
 j&=(L+T)^3+t=4+3r^3 .
\end{aligned}
$$

All equalities follow by cubing and reducing. In the third line $P_2=g(r+1)-1$ and $T=-2$. Thus the archive currents at the three odd cuts are $-t$, $4+3r^3$ and $r$. Each is a permutation of $x$. The intervening lags supply the two other views. This proves H for the full joint support. It fails U because $B=r$ cannot equal $D$ on four distinct signals. Together with RELEASE this supplies two separate witnesses. Neither decides whether a third calibration could serve both.

## 3. Two identifiable inputs restrict the preparation

By FEEDBACK, J requires $w\ne u$, $z\ne v$ and $\epsilon$ nonzero at **exactly one** signal $x_*$. Also

$$
 \beta=z\iff V=q\iff r=v .
$$

Indeed $Q_2+q=g(s+z)$ and $x+q=g(s+v)$. Both $r$ and $h$ run bijectively with $x$. At the signal with $\beta=z$, the expression for $\epsilon$ reduces to $g(h+f)$, and at the signal with $h=z$ it reduces to $g(\beta+f)$.

If the two signals differ, at least one must have $\epsilon=0$. Consequently $f=-h$ at the first or $f=-\beta$ at the second. Neither signal's location involves $d$. Since $f=g(Q_2+C+d)-z$, each alternative fixes a **single** value of $d$, respectively

$$
 g(z-h)-Q_2-C \quad\hbox{or}\quad g(z-\beta)-Q_2-C
$$

evaluated at its own signal. If the signals coincide, $h=z$ at $r=v$ instead fixes

$$
 C=p+g(w+z)-g(v+w).
$$

In the original coordinates this last equality is $b_H=v$. It applies to the coincidence alternative only.

There is a further local restriction. At any input with $\epsilon=0$ put $t=f+z$, $a=h-z$, $b=\beta-z$. If $a,b$ are both nonzero then either

- $b=a$ and $t=a$, or
- $b=-a$ and $t\notin\{a,-a\}$.

Indeed $g(t+a)+g(t+b)=g(t)$. For $t=0$ use oddness and injectivity. Otherwise neither summand can vanish, as that would force the other offset to be zero. On nonzero arguments the cube is the reciprocal. Clearing denominators gives $t^2=ab$. The nonzero squares in this field are $1,-1$, so $b/a=\pm1$. When $b=a$ the root $t=-a$ is excluded. This argument also shows why discarding the inputs where one offset vanishes would give an unsound exclusion.

## 4. The last delay is forced by the earlier arm records

Assume $j$ is a permutation and $\epsilon$ is supported at just $x_*$. Put $f_*=f(x_*)$. Consider the four correspondences
$j(x)\mapsto\delta(x)$ for $x\ne x_*$. If a joint solution exists they extend to one permutation of the field, namely

$$
 \pi_D(v')=g\big(g(f_*+D)-g(v'+D)\big)-D .
$$

This follows from the final equation of FEEDBACK on the four inputs where $B=D$. The map is an involution, being the conjugate of the reflection $t\mapsto g(f_*+D)-t$ by $v'\mapsto g(v'+D)$. Its sole fixed point $r_0$ satisfies

$$
 g(r_0+D)=g(f_*+D)/2,\qquad r_0=2 f_*+D
$$

because $g(1/2)=2$. Thus if the four images repeat there is no solution. Otherwise complete them by sending the missing argument to the missing value. This is the unique permutation extending them. It must be an involution with just one fixed point. That point determines

$$
 \boxed{D=r_0-2 f_*}.
$$

The completed value at $j(x_*)$ is used only to infer $D$. It need not equal the physical $\delta(x_*)$. The involution test alone does not imply the reflection formula.

**Exact remaining test.** After the preceding necessary tests, use only that forced $D$, form $B,H_7$ from §1 and require $H_7$ to be a permutation. Require

$$
 g(\delta+B)+g(j+B)=g(f_*+B)
$$

at every input, including the exceptional one with its actual $B$. These tests suffice. Away from $x_*$, $M+T=d$ and $A=g(f_*+D)-d$. At $x_*$, $M+T=d+\epsilon$ with $\epsilon=g(f_*+B)-g(f_*+D)$, giving exactly the same $A$. This constant equals $e(x_*)$, so RELEASE gives U. Together the two archive permutations and the first arrivals give J. This proves both directions without assuming an actuator blank or supplying a later control.

## 5. Residual freedom

Two changes of variables and a scaling put a possible joint preparation into a smaller form. The changes are algebraic equivalences of the service tests. They do not charge fewer physical stock positions.

First replace the input $x$ by $x+q$ and the nine constants in §1 by

$$
 (p-q,0,u+z,v-z,w+z,0,C-q,d,D-z).
$$

Substitution in the arm equations gives the following shifts.

| Quantities | Added amount |
|---|---|
| $r,h,\beta,\gamma,B,H_7$ | $-z$ |
| $s,f,\alpha,\delta,j$ | $z$ |
| $V,L,M$ | $-q$ |
| $P_2,Q_2,T,Z$ | $q$ |
| $\epsilon,A,e$ | $0$ |

In particular the physical return equation in §4 is invariant and the required permutations stay permutations. The precise code for $y$ can change. It remains a permutation whenever the release test holds. Next, multiplying the even-cut variables by the nonzero factor $v-z$ from the original constants and the odd-cut variables by its inverse respects every update by multiplicativity of $g$. It makes the transformed $v$ equal to one. Necessity of $v\ne z$ in FEEDBACK makes this normalization legitimate for J.

Thus it suffices for J to consider $q=z=0$, $v=1$ and $w\ne u$. The upstream variables are $p,u,w,C,d$. In the coincidence alternative of §3, $C$ is fixed by the other variables. Otherwise $d$ must satisfy one of the two displayed formulas. In either alternative there are at most **four free field parameters**, followed by the forced delay test of §4. Every accepted tuple would lift to a preparation by §1. No calibration sweep is used here.

The reduction leaves a precise gap. It does not determine whether any upstream choices meet all the identities and both archive permutation tests. For H alone the formulas in §1 still apply but there is no right to impose the exceptional response, the delay formula, or the port inequalities.
