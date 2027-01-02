# Theorem B: the reciprocal contact rules under local tomography

This section is independent of Theorem A.

## B.1 Setting and premises

A *cell* can be asked one of three yes-no questions $X,P,Y$, answers $\pm1$. For $n$ cells a *product question* is a word $R=R_1\cdots R_n$ with $R_i\in\{I,X,P,Y\}$; $I$ means that cell $i$ isn't asked. We write $P_1X_2$ for the word with $P$ on cell 1, $X$ on cell 2 and $I$ elsewhere.

- **B1 (local tomography, linearity).** A state of $n$ cells is given completely by its *table* $s(R)$, the averages of the products of the answers to all $4^n$ product questions; $s(I\cdots I)=1$. Every act changes tables linearly.
- **B2 (no negative chance).** Separate cells can be asked together. For every admissible table and all $R_i\in\{X,P,Y\}$, $a_i=\pm1$, the chance of the answers $a_1,\dots,a_n$ is
$$2^{-n}\sum_{S\subseteq\{1,\dots,n\}}\Big(\prod_{i\in S}a_i\Big)\,s(R_S)\ \ge 0,\tag{1}$$
where $R_S$ keeps the letters in $S$ and has $I$ elsewhere.
- **B3 (admissible tables).** For each $Q\in\{X,P,Y\}$ and each sign there is a cell for which $Q$ has that answer with certainty and the other two averages are 0. Any number of cells, each prepared in one of these six ways or in any other admissible way, can be prepared independently (tables multiply). Acts lead from admissible to admissible tables, for any finite sequence. Cells may be ignored.
- **B4 (contact, alike cells).** For any ordered pair $(i,j)$ of cells there is a contact $C_{ij}$. It is given by one real $16\times16$ matrix $M$, the same for all pairs, however the two cells are linked to others: on the letters of $i,j$ it acts by $M$, on all other letters as the identity. We write $R\mapsto\sum_{R'}M(R,R')R'$: the average of $R$ *after* the contact is this combination of averages *before*.
- **B5 (copy).** $X_1\mapsto X_1,\quad X_2\mapsto X_1X_2,\quad X_1X_2\mapsto X_2.$
- **B6 (reciprocity).** $P_2\mapsto P_2,\quad P_1\mapsto P_1P_2,\quad P_1P_2\mapsto P_1.$
- **B7 (turn).** Every cell has an act $T$: $X\mapsto P,\ P\mapsto X,\ Y\mapsto\epsilon Y$ with $\epsilon\in\{1,-1\}$ not prescribed.

Nothing is assumed about the nine other rows of $M$. In particular we do not assume that a question goes to a question, that contacts are reversible, that there are finitely many acts, or that acts form continuous families.

**Theorem B.** Under B1-B7 the contact and the turn are one of these two, and both satisfy B1-B7:
$$Y_1\leftrightarrow Y_1P_2,\quad Y_2\leftrightarrow X_1Y_2,\quad Y_1X_2\leftrightarrow P_1Y_2,\quad X_1P_2\mapsto X_1P_2,\quad P_1X_2\leftrightarrow\epsilon\,Y_1Y_2,\tag{2}$$
with $\epsilon=+1$ (*ordinary rule*, the turn keeps $Y$) or $\epsilon=-1$ (*quantum rule*, the turn reverses $Y$).

## B.2 Both rules satisfy the premises

*Ordinary.* Give each cell two definite digits $x,p\in\{1,-1\}$ and let $X=x$, $P=p$, $Y=xp$. The contact is the permutation $(x_1,p_1;x_2,p_2)\mapsto(x_1,p_1p_2;x_1x_2,p_2)$, the turn exchanges $x$ and $p$. Then $Y_1\mapsto x_1p_1p_2=Y_1P_2$, $Y_2\mapsto X_1Y_2$, $Y_1X_2\mapsto p_1p_2x_2=P_1Y_2$, $P_1X_2\mapsto x_1x_2p_1p_2=Y_1Y_2$, which is (2) with $\epsilon=1$. The six states of B3 are even mixtures of two digit pairs. All chances, for any $n$, are chances of digits. The functions $1,x,p,xp$ and their products are a basis of all functions of the digits, so the tables fix the state.

*Quantum.* Cells are qubits, $X,P,Y$ are the Pauli matrices $\sigma_z,\sigma_x,\sigma_y$. The contact is the controlled-NOT gate with control 1, the turn is the Hadamard gate. Conjugation gives $\sigma_z\otimes1\mapsto\sigma_z\otimes1$, $1\otimes\sigma_z\mapsto\sigma_z\otimes\sigma_z$, $\sigma_x\otimes1\mapsto\sigma_x\otimes\sigma_x$, $1\otimes\sigma_x\mapsto1\otimes\sigma_x$. The rest follows by multiplication, for example $P_1X_2\mapsto(\sigma_x\sigma_z)\otimes(\sigma_x\sigma_z)=(-i\sigma_y)\otimes(-i\sigma_y)=-Y_1Y_2$. The Hadamard gate reverses $\sigma_y$. Chances are never negative for any $n$, and products of Pauli matrices span all observables. $\square$

## B.3 Proof of uniqueness

**Conventions.** $(Q_a,Q'_b)$ is the independent pair of cells in which $Q$ on cell 1 is surely $a$ and $Q'$ on cell 2 surely $b$. Its only entries different from 0 are $1$, $a$ at $Q_1$, $b$ at $Q'_2$ and $ab$ at $Q_1Q'_2$. We use:

(D) *If two separate questions have certain answers, their product is the product of the answers; and if $A$ is certain with value $a$, then $s(AB)=a\,s(B)$.* This is (1): with $s(A)=a$ the two chances for "$A=-a$, $B=\pm1$" add up to 0, so both vanish.

(M) *Mixtures, sorting, limits.* The inequalities (1) are linear in the table. So they also hold for averages of admissible tables, for products of such averages, and for limits. They hold as well (up to a positive factor) for a cell sorted by the answers of other cells: ask those cells, too. Two independent copies of a sorted group give the product of two sorted tables.

Write $h$ for the new average of $P_1X_2$ and $f$ for the new average of $X_1P_2$, as linear functions of the old table $s$. New $P_1$ is $s(P_1P_2)$, new $X_2$ is $s(X_1X_2)$, so (1) for "$P_1$ and $X_2$ after the contact" is
$$1+\sigma\,s(X_1X_2)+\tau\,s(P_1P_2)+\sigma\tau\,h(s)\ge0\qquad(\sigma,\tau=\pm1).\tag{3}$$

**Parts of $h$ and $f$.** On $(X_a,X_b)$, (3) with $\sigma=-ab$ reads $-\tau ab\,h\ge0$ for both $\tau$, so $h=0$ there for all $a,b$; likewise on $(P_a,P_b)$. Hence $h$ has no part in $1,X_1,X_2,X_1X_2,P_1,P_2,P_1P_2$. By (D), $f=a\,s(P_2)$ if $X_1$ is surely $a$, and $f=b\,s(X_1)$ if $P_2$ is surely $b$. So $f=0$ on $(X_a,X_b)$ and $(P_a,P_b)$, $f=ab$ on $(X_a,P_b)$, and
$$h=A\,P_1X_2+B\,X_1P_2+(\text{parts with a }Y),\qquad f=X_1P_2+F\,P_1X_2+(\text{parts with a }Y).\tag{4}$$

**Step 1 (a contradiction used twice).** *It is impossible that (i) $h$ has no parts with a $Y$; it is also impossible that (ii) an act $E:(x,p,y)\mapsto(x,p,0)$ on one cell is admissible, as a limit of acts.* Let $w$ be the table after $C_{12}$ on $(P_a,X_b)$. By B5, B6 and (4)
$$w(X_1X_2)=b,\quad w(P_1P_2)=a,\quad w(P_1X_2)=A\,ab,\quad w(X_1P_2)=F\,ab,$$
and $X_1,X_2,P_1,P_2$ are 0. In case (ii) apply $E$ to both cells; these entries stay and all entries with a $Y$ become 0. In both cases the $Y$ parts of $h$ contribute nothing on $w$, nor after turns.

1. $X_1X_2$ and $P_1P_2$ are certain, so after another contact $X_2$ and $P_1$ are certain and $h(w)=ab$ by (D): $\;BF+A^2=1$.
2. Turn both cells, make the contact, turn both again. This act does $X_1\mapsto X_1X_2$, $P_2\mapsto P_1P_2$, $X_1P_2\mapsto A\,X_1P_2+B\,P_1X_2+\cdots$. On $w$ it makes $X_1$ and $P_2$ certain with values $b,a$, so $\;AF+AB=1$.
3. Turn only cell 1 of $w$. The entries of $X_1X_2,P_1P_2,P_1X_2,X_1P_2$ become $A\,ab,\ F\,ab,\ b,\ a$. Now (3) gives $1+\sigma A\,ab+\tau F\,ab+\sigma\tau(Ab+Ba)\ge0$ for all signs. With $a=b$ and with $a=-b$ this yields $|A+B|$ and $|A-B|\le1-|A|-|F|$, that is
$$2|A|+|B|+|F|\le1 .$$

So $|A|\le\frac12$ and $|B+F|\le1$, hence $A(B+F)\le\frac12$, against 2. $\square$

**Step 2 (no tilt).** *No admissible cell has a certain $X$, average $p=0$ and $y\ne0$; the same with $X$ and $P$ exchanged. This holds also for cells sorted by answers of other cells.* Suppose $v=(a,0,u)$, $u\neq0$, occurs. Put $v$ on side 1 and $(X_{b})$ on side 2. Then $s(X_1X_2)=ab$ is certain and $s(P_1P_2)=0$, so $h=0$ as above: $h(Y_1)u+h(Y_1X_2)ub=0$ for $b=\pm1$, where $h(R)$ is the part of $h$ in $R$. So both parts vanish. With the sides exchanged, $h(Y_2)=h(X_1Y_2)=0$. With two independent copies of $v$, $h(Y_1Y_2)u^2=0$. The turned cell $(0,a,\epsilon u)$ beside $(P_b)$, on both sides, gives $h(Y_1P_2)=h(P_1Y_2)=0$. So $h$ has no parts with a $Y$, against Step 1(i). (If a cell with certain $P$ is given, turn it first.) $\square$

**Step 3 ($Y$ can't be erased).** Let cell 2 have $P_2$ surely $b$, and ignore it after the contact. Cell 1 then changes by $x\mapsto x$, $p\mapsto bp$, $y\mapsto\alpha+\beta x+\gamma p+g_by$. On $(X_a,P_b)$ the new cell 1 has $X_1$ certain and $p=s(P_1P_2)=0$; on $(P_a,P_b)$ it has $P_1$ certain and $x=0$. By Step 2 $y=0$ in both cases, so $\alpha=\beta=\gamma=0$:
$$L_b:\ (x,p,y)\mapsto(x,\,bp,\,g_by).\tag{5}$$
By linearity (B4) this holds for cell 1 linked to anything, and it can be repeated with fresh partners. On $(Y_a,P_b)$ we get $|g_b|\le1$. If $|g_b|<1$, then $L_b^{2k}\to E$ for $k\to\infty$, against Step 1(ii). **So $g_b=\pm1$.** In the same way a cell 2 beside a certain $X_1=a$ changes by $(x,p,y)\mapsto(ax,p,g'_ay)$ with $g'_a=\pm1$.

**Step 4 (flips are acts, and they reverse $Y$).** $L_+L_-$ is $(x,p,y)\mapsto(x,-p,g_+g_-y)$. *Claim: $g_+=-g_-$.* Suppose $g_+=g_-=g$. New $Y_1$ is then $ga$ on $(Y_a,P_b)$, so it has part $g$ in $Y_1$ and none in $1$. On $(Y_a,X_b)$ new $Y_1$ is $ga+cb+c'ab$, at most 1 in size for all signs; so $c=c'=0$ and $Y_1$ is surely $ga$. Also $X_1X_2$ is surely $b$, and $X_1,X_2$ have average 0. Sort by the answer $\eta$ to $X_2$: cell 1 then is $(b\eta,q,ga)$ with some $q$. The average of this cell and of the same cell after $L_+L_-$ is $(b\eta,0,ga)$, a tilt. By (M) this contradicts Step 2. $\square$

So with $e=g_+$ the act $L_+L_-$ is the flip $\Phi:(x,p,y)\mapsto(x,-p,-y)$, and $T\Phi T$ is $(x,p,y)\mapsto(-x,p,-y)$. From $g_b=eb$ and (D): on $(Y_a,P_b)$ new $Y_1$ is $e\,ab$ and new $Y_1P_2$ is $e\,a$. The same argument for cell 2 (with the start $(P_a,Y_b)$) gives a sign $e'$: on $(X_a,Y_b)$ new $Y_2$ is $e'ab$, new $X_1Y_2$ is $e'b$.

**Step 5 (averaging over flips).** Let $\pi$ be the exchange of questions
$$X_2\leftrightarrow X_1X_2,\ P_1\leftrightarrow P_1P_2,\ Y_1\leftrightarrow Y_1P_2,\ Y_2\leftrightarrow X_1Y_2,\ Y_1X_2\leftrightarrow P_1Y_2,\ P_1X_2\leftrightarrow Y_1Y_2;\quad 1,X_1,P_2,X_1P_2\text{ fixed.}$$
The four flips of a cell (none, $\Phi$, $T\Phi T$, both) multiply $1,X,P,Y$ by four different sign patterns. The 16 flips $g$ of two cells therefore multiply the 16 questions $R$ by signs $\chi_g(R)$, with different patterns for different questions, so $\sum_g\chi_g(R)\chi_g(R')=16\,\delta_{RR'}$. Each $\chi_g$ is multiplicative if one computes with letters as $XP=Y$, and $\pi$ respects this product: it is fixed by $X_1\mapsto X_1$, $X_2\mapsto X_1X_2$, $P_1\mapsto P_1P_2$, $P_2\mapsto P_2$. So for each $g$ there is a flip $g'$ with $\chi_{g'}(R)=\chi_g(\pi(R))$. Put
$$\bar C=\tfrac1{16}\sum_g g'\,C\,g ,\qquad \bar C(R,R')=C(R,R')\,\tfrac1{16}\sum_g\chi_g(\pi(R))\chi_g(R')=C(R,R')\,\delta_{R',\pi(R)} .\tag{6}$$
$\bar C$ is an average of allowed words; by (M) words containing it have no negative chances, and it still satisfies B5, B6. Its entries are $m(R)=C(R,\pi(R))$. By B5, B6 and Steps 1, 4: $m=1$ at $1,X_1,X_2,X_1X_2,P_1,P_2,P_1P_2,X_1P_2$; $m(Y_1)=m(Y_1P_2)=e$; $m(Y_2)=m(X_1Y_2)=e'$. For the last four apply $\bar C$ twice. On $(P_a,X_b)$, $P_1$ and $X_2$ return to the certain values $a,b$, so $P_1X_2$ returns to $ab$: $m(P_1X_2)\,m(Y_1Y_2)=1$. On $(Y_a,X_b)$, $Y_1$ returns to $e^2a=a$ and $X_2$ to $b$: $m(Y_1X_2)\,m(P_1Y_2)=1$. All $|m|\le1$ (they are averages up to sign), so $m(P_1X_2)=m(Y_1Y_2)=:u$ and $m(Y_1X_2)=m(P_1Y_2)=:v$ are signs. Hence $\bar C^2=1$.

**Step 6 (nothing else is left).** Let $K=\bar C\,C$. Its diagonal is $m(R)\,m(\pi(R))=1$, so $K=1+N$ with zero diagonal in $N$. By the orthogonality of the $\chi_g$, $\frac1{16}\sum_g gKg=1$; without $g=1$ the average of the other 15 terms is $1-\frac1{15}N$. Both $K$ and this average are averages of allowed words, and so are their powers. Such matrices are uniformly bounded, because the 36 tables $(Q_a,Q'_b)$ span all of $\mathbb R^{16}$ and all averages lie in $[-1,1]$. So each eigenvalue $\lambda=\alpha+i\beta$ of $N$ satisfies
$$|1+\lambda|\le1\ \Rightarrow\ 2\alpha\le-|\lambda|^2,\qquad |1-\tfrac{\lambda}{15}|\le1\ \Rightarrow\ 2\alpha\ge\tfrac1{15}|\lambda|^2 .$$
Hence $\lambda=0$ and $N$ is nilpotent. If $N\neq0$, the powers $(1+N)^n$ grow without bound. So $N=0$, $\bar CC=1$, and $C=\bar C$ since $\bar C^2=1$. **Every question goes to one question up to sign**, with four open signs $e,e',u,v$, and the contact is its own reverse. $\square$

**Step 7 (the signs).** Four short sequences decide. In each, two questions become certain, so by (D) their product is fixed. All starts have answer $+1$; acts are written in order of time, $T_1$ turns cell 1.

| Start | Acts | Certain afterwards | Product | Conclusion |
|---|---|---|---|---|
| $Y_1,Y_2$ | $C_{12},T_1,C_{12}$ | $X_2=u,\ Y_1=\epsilon$ | $Y_1X_2=e'v$ | $u=\epsilon e'v$ |
| $P_1,Y_2$ | $C_{12},T_1,C_{21}$ | $Y_2=ee',\ Y_1=\epsilon e'v$ | $Y_1Y_2=u$ | $u=\epsilon ev$ |
| $P_1,X_2,X_3$ | $C_{12},C_{13},C_{23}$ | $P_1P_2=1,\ X_3=1$ | $P_1P_2X_3=v$ | $v=1$ |
| $P_1,X_2,P_3$ | $C_{12},C_{13},C_{12}$ | $X_2=1,\ P_1=1$ | $P_1X_2=e$ | $e=1$ |

So $e=e'=v=1$, $u=\epsilon$, which is (2). As an example, the first line: after $C_{12}$ the entries different from 0 are $1$, $Y_1P_2=e$, $X_1Y_2=e'$, $P_1X_2=u$; after $T_1$: $Y_1P_2=\epsilon e$, $P_1Y_2=e'$, $X_1X_2=u$; after $C_{12}$: $Y_1=\epsilon e^2=\epsilon$, $Y_1X_2=ve'$, $X_2=u$. If a relation fails, a chance is negative: $-\frac12$ in the first two lines (two cells), $-\frac14$ ($=-2/8$) in the last two (three cells). $\blacksquare$

## B.4 Where the premises are used

| Premise | Used in | Without it |
|---|---|---|
| B1 local tomography | (4): $h$ is a combination of 16 old entries | other rules exist, (a), (b) |
| B4 alike cells, both sides | Step 2, Step 7 line 2 | other rules exist, (d) |
| B4 bystanders | Steps 3, 4 (fresh partners, sorting), 7 | not known |
| B6 reciprocity | (3) and Step 1 | continuous families, (c) |
| three cells | Step 7, last two lines | eight rules for two alike cells, (e) |
| B7 exact turn | Steps 1, 2 | unknown for turns that mix $X$ and $P$ in another way |
| B3 state with certain $Y$ | Steps 3-7 | expected: the same rules up to rescaling $Y$; not proved here |

(a) *Three free digits.* Each cell has independent digits $x,p,y$; the contact does $x_2\mapsto x_1x_2$, $p_1\mapsto p_1p_2$ and leaves $y_1,y_2$; the turn exchanges $x,p$ and does $y\mapsto\epsilon y$. All premises hold except B1: new $P_1X_2$ is $x_1p_1x_2p_2$, and this average isn't fixed by the table.

(b) *Quantum $X,P$ and a free digit $Y$.* A qubit with $X,P$ as in B.2, and one further ordinary digit asked by $Y$, which contacts leave alone. Again only B1 fails: new $P_1X_2$ is $-\sigma_y\otimes\sigma_y$, which isn't one of the questions.

(c) *Phases.* Follow the controlled-NOT gate by $\exp i(\theta_1\sigma_z\otimes1+\theta_2\,1\otimes\sigma_z+\theta_3\,\sigma_z\otimes\sigma_z)$. For all angles B1-B5 and B7 hold, with qubits. B6 fails in general, for example $P_2\mapsto\cos2\theta_2\,P_2\pm\sin2\theta_2\,X_1Y_2$ for $\theta_3=0$. So copying alone doesn't lead to a finite list.

(d) *Unlike cells.* Two sorts of qubits, $Y$ renamed $-Y$ in the second sort. Contacts between the sorts have $v=-1$ and $u=+1$ with $\epsilon=-1$, within a sort the quantum rule holds. This is quantum mechanics with other names, in any number of cells, but B4 fails. If only *one ordered pair* of cells ever meets, there are rules that don't even take a question to a question. One, with $\epsilon=1$, besides B5, B6 and $X_1P_2\mapsto X_1P_2$, $Y_2\mapsto-X_1Y_2$, $X_1Y_2\mapsto-Y_2$, is
$$\begin{aligned}
2Y_1&\mapsto P_1X_2+P_1Y_2-Y_1-Y_1P_2, & 2P_1X_2&\mapsto Y_1-Y_1X_2-Y_1P_2-Y_1Y_2,\\
2Y_1P_2&\mapsto-P_1X_2-P_1Y_2-Y_1-Y_1P_2, & 2P_1Y_2&\mapsto Y_1+Y_1X_2-Y_1P_2+Y_1Y_2,\\
2Y_1X_2&\mapsto-P_1X_2+P_1Y_2+Y_1X_2-Y_1Y_2, & 2Y_1Y_2&\mapsto-P_1X_2+P_1Y_2-Y_1X_2+Y_1Y_2 .
\end{aligned}$$
From the 36 definite pairs it reaches 122 tables in all, none with a negative chance (complete enumeration in exact arithmetic).

(e) *Two alike cells only.* Lines 1 and 2 of Step 7 leave $e=e'$ and $u=\epsilon ev$, that is four rules for each $\epsilon$. All eight pass every sequence on two cells (complete enumeration: 60 tables for each).

## B.5 What removes the ordinary rule

**Condition G(r).** There is a cell with averages $x=p=r$, $y=0$, and any number of independent copies of it.

**Proposition.** *Under the ordinary rule G(r) is impossible for every $r>\frac12$. Under the quantum rule it is possible exactly for $r\le1/\sqrt2$.*

*Proof.* Ordinary rule: take three copies and the acts $C_{12},C_{23},T_1,C_{12},T_1,C_{13}$. In terms of the questions before,
$$X_2=Y_1Y_2,\quad X_3=Y_2Y_3,\quad X_1=X_1P_2P_3,\quad P_1=P_1P_2P_3,\quad Y_1=Y_1,$$
and products are formed with $XP=Y$ and no signs. $Y_1Y_2$, $Y_2Y_3$, $Y_1Y_3$ have average 0, so the answers $X_2=X_3=1$ have chance $\frac14$. Given them, new $X_1$ has the average $\langle X_1P_2P_3\rangle+\langle P_1X_2P_3\rangle+\langle X_1X_2X_3\rangle+\langle P_1P_2X_3\rangle=4r^3$, new $P_1$ likewise $4r^3$, and new $Y_1$ has 0. So three copies of strength $r$ give, with chance $\frac14$, one of strength $r'=4r^3$, that is $2r'=(2r)^3$. After $k$ rounds with $3^k$ copies $2r_k=(2r)^{3^k}$. If $2r>1$, some $r_k$ exceeds 1, and the chance of all the answers together with $X=-1$ is negative.

Quantum rule: for $r\le1/\sqrt2$ the cell is a qubit state. For the converse take two copies and one contact; the chance of $X_2=P_1=-1$ is $\frac14(1-x^2-p^2-y^2)=\frac14(1-2r^2)$ by (3) and (2). $\square$

**Does G(r) already say "not ordinary"? Yes, in substance.** Definite digits with $Y=XP$ obey $x+p\le1+y$ for every mixture, since $(1-x)(1-p)\ge0$. So a cell with $r>\frac12$, $y=0$ is by definition not a mixture of definite digits, and $\frac12$ is the exact border. For this rule the single cell isn't asked for $X$, $P$ and $Y$ together, so the contradiction appears only with several copies; our argument needs more of them as $r$ nears $\frac12$. G(r) is thus an experimental statement that selects the quantum rule from the two. It is not an explanation of the sign $\epsilon=-1$.

## B.6 Scope, and what is checked by machine

- Theorem B fixes the *contact and the turn*, not the full set of states. It doesn't yield quantum mechanics: other acts, state spaces of single cells and questions between $X$ and $P$ aren't treated.
- Strong inputs are B1 (four numbers per cell, sixteen for two, as for qubits), the three alike questions, and B5 with B6, which prescribe seven of sixteen rows. The pattern $\pi$ and the tie between the turn's sign and the contact's sign come out.

| Statement | Status |
|---|---|
| The three relations of Step 1 contradict each other | Lean, `Classify.step1` |
| Steps 5, 6: from flips as acts, $g_b,g'_a=\pm1$, positivity on two cells and *reversible* acts to "one question to one question, four signs" | Lean, `Classify.classify` (other argument than Step 6: reversibility is assumed there) |
| The ordinary rule meets the premises of `classify` | Lean, `Classify.ordinary` in `Control.lean` |
| Step 7: of 32 sign choices exactly the two of (2) pass explicit tests on three cells | Lean, `Three.two_laws`, `Three.survivors` |
| Derivation of the relations of Step 1; Steps 2, 3, 4; Step 6 without reversibility; from two-cell matrix to three cells; B.2; B.5 | paper |
| The counterexamples (d, one ordered pair) and (e) | complete enumeration by program |
