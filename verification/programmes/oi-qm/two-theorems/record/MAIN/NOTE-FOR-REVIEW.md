---
title: "Reciprocal interactions: a ceiling for Bell correlations and a classification of contact rules"
subtitle: "Technical note, draft of 30 December 2026. Prepared with AI participants; not reviewed by a human specialist"
---

**Abstract.** A controlled-NOT gate copies one two-valued question from a first system to a second and, at the same time, a complementary question from the second to the first. We study what this reciprocity alone implies for abstract probabilistic systems. *Theorem A:* if such an interaction exists, two alike independent bipartite states obey $(e_{00}+e_{01})^2+(e_{10}-e_{11})^2\le4$, hence $S\le2\sqrt2$, without assuming quantum states, local tomography or a joint measurement on two copies. The inequality is known; what we add is that the interaction supplies the joint measurement. *Theorem B:* if, in addition, separate questions fix the state of several systems, each system has three two-valued questions, and an exchange of the first two is available, then every linear reciprocal interaction between alike systems follows one of exactly two rules: that of definite classical bits or that of Pauli operators. No continuity and no finite list of interactions is assumed. The two theorems are independent of each other. Neither derives quantum mechanics.

## 1. Introduction

**The question.** In quantum mechanics the interaction that copies $X$ from system 1 to system 2 also copies $P$ from system 2 to system 1 ("phase kickback"). For definite classical bits the same is true of the pair (value, conjugate shift). We ask how much of the quantum limits already follows if reciprocity is taken as a premise about interactions and nothing else quantum is assumed.

**What is not claimed.** We don't derive quantum mechanics. Theorem A gives a ceiling. It says neither that values above 2 occur nor that $2\sqrt2$ is reached. Theorem B leaves the classical rule standing. The extra condition G(r) of section 4.5 that removes it comes close to demanding "not classical". Reciprocity itself is a premise.

## 2. Notation

**System.** A *system* has questions with answers $\pm1$. We use $X$, $P$ and, in Theorem B only, a third question $Y$. For a state, $\langle Q\rangle$ is the average answer to $Q$. For questions on different systems, $\langle Q_1R_2\rangle$ is the average of the product of the answers.

**Interaction.** The *contact* $C_{12}$ with control 1 and target 2 is written in the picture "question after the contact = question before it". A row $Q\mapsto R$ means: for every state, asking $Q$ after the contact has the same average as asking $R$ before it.

$$\text{copy:}\quad X_1\mapsto X_1,\quad X_2\mapsto X_1X_2,\quad X_1X_2\mapsto X_2 \tag{C}$$
$$\text{reciprocity:}\quad P_2\mapsto P_2,\quad P_1\mapsto P_1P_2,\quad P_1P_2\mapsto P_1 \tag{R}$$

**Turn.** The *turn* $T$ of one system exchanges $X$ and $P$. If there is a question $Y$, it goes to $\epsilon Y$ with $\epsilon=\pm1$ left open.

**Correlations.** For a bipartite state let $e_{st}$ be the average of the product of the first side's answer to question $s$ ($0=X$, $1=P$) and the second side's answer to its question $t\in\{0,1\}$. Then $S=e_{00}+e_{01}+e_{10}-e_{11}$. Without influence at a distance $|S|\le2$; in quantum mechanics $|S|\le2\sqrt2$; the algebraic maximum is 4.

## 3. Theorem A: a ceiling for two alike links

### 3.1 Setting and premises

Alice holds the cells $A_1,A_2$, Bob the distant cells $B_1,B_2$. Alice's cells can be asked $X$ or $P$, Bob's cells $b_0$ or $b_1$ (any two yes-no questions). All answers are $\pm1$. $A_i$ and $B_i$ form **link** $i$. For $s,t\in\{0,1\}$ let $e_{st}$ be the average of (answer of $A_1$ to question $s$)·(answer of $B_1$ to $b_t$), where $s=0$ means $X$ and $s=1$ means $P$; $e'_{st}$ is the same for link 2. Put
$$u=e_{00}+e_{01},\qquad v=e_{10}-e_{11},\qquad S=u+v,$$
and likewise $u',v',S'$.

- **A1 (tables).** For every choice of one question per cell there is one joint table of non-negative chances for all answers. If runs are sorted by the answers of some cells, each sort of run is again a state of the other cells.
- **A2 (alike).** $e_{st}=e'_{st}$ for all $s,t$.
- **A3 (independent links).** For every choice of questions the joint table is the product of the tables of link 1 and link 2.
- **A4 (reciprocal contact).** Alice can perform an act $C$ on $A_1,A_2$ such that, for *every* state of this pair,
$$\langle X_2\rangle_{\rm after}=\langle X_1X_2\rangle_{\rm before},\qquad \langle P_1\rangle_{\rm after}=\langle P_1P_2\rangle_{\rm before}.$$
- **A5 (separate sides).** $C$ is one and the same act whatever Bob asks and finds. The joint table of Alice's and Bob's answers doesn't depend on whether Bob asks before or after Alice's contact and questions.
- **A6 (no signal).** Alice's own table after $C$ doesn't depend on Bob's choice of questions.

*Not assumed:* a third question, a rule for $P_1X_2$ under $C$, local tomography, that $C$ is reversible or linear on some vector space, anything about Hilbert space. The two rows of A4 are half of the reciprocal contact used in Theorem B; the other rows aren't needed.

### 3.2 Two lemmas

**Lemma 1 (linked cells).** Let $\beta=\pm1$ be any function of Bob's answers. Then
$$\langle X_2\,\beta\rangle_{\rm after}=\langle X_1X_2\,\beta\rangle_{\rm before},\qquad \langle P_1\,\beta\rangle_{\rm after}=\langle P_1P_2\,\beta\rangle_{\rm before}.$$

*Proof.* By A5 we may let Bob ask first. Sort the runs by $\beta$. A sort with chance $w_\beta>0$ is a state of Alice's pair (A1), and $C$ acts on it as on any other state (A5). So A4 gives $\langle X_2\rangle_{\beta,\rm after}=\langle X_1X_2\rangle_{\beta,\rm before}$. Multiply by $\beta w_\beta$ and add over $\beta$. The second row is the same. $\square$

*Where this can fail.* It isn't enough that A4 holds for the average over all runs. Example: let an act give each of Alice's cells a new answer, drawn separately and without regard to Bob, with averages $\langle X_1\rangle$, $\langle X_1X_2\rangle$, $\langle P_1P_2\rangle$, $\langle P_2\rangle$ for $X_1,X_2,P_1,P_2$. Both rows hold for the pair taken by itself, there is no signal and no negative chance, but every link is cut. Such an act treats a mixture of runs differently from its parts: applied to each sort of run it would keep the products with $\beta$. A5 together with the second half of A1 excludes it. These two premises therefore carry weight; they say how a contact acts on *parts of larger systems*.

**Lemma 2 (joint agreement).** Let Bob ask $b_t$ on $B_1$ and $b_{t'}$ on $B_2$ and let $\beta$ be the product of his answers. After $C$ Alice asks $X$ on $A_2$ (answer $a$) and $P$ on $A_1$ (answer $b$). Then $a,b,\beta$ have a joint table with non-negative chances, the table of $(a,b)$ doesn't depend on $t,t'$, and
$$\langle a\beta\rangle=e_{0t}\,e'_{0t'},\qquad \langle b\beta\rangle=e_{1t}\,e'_{1t'}.$$

*Proof.* The two questions sit on two different cells, so A1 gives the joint table; A6 gives the second claim. By Lemma 1, $\langle a\beta\rangle$ is the average of $(X_1\,b_t^{(1)})(X_2\,b_{t'}^{(2)})$ before the contact, which is $e_{0t}e'_{0t'}$ by A3. The same with $P$. $\square$

Before the contact, "do the two $X$ agree?" and "do the two $P$ agree?" need two different questions on each cell. The contact moves the two agreements to two different cells. This is its only use.

### 3.3 The bound

**Theorem A.** Under A1–A6,
$$(e_{00}+e_{01})^2+(e_{10}-e_{11})^2\le4,\qquad\text{hence } S\le2\sqrt2 .$$

*Proof.* Write $m_\pm$ for the average of $|a\pm b|$. By Lemma 2 these numbers are the same for all of Bob's choices. Since $a,b=\pm1$, always $|a+b|+|a-b|=2$, so $m_++m_-=2$. As $\beta=\pm1$, $\langle(a+b)\beta\rangle\le m_+$ and $\langle(a-b)\beta\rangle\le m_-$. Use the first for Bob's choices $(t,t')=(0,0)$ and $(1,1)$, the second for $(0,1)$, with A2:
$$e_{00}^2+e_{10}^2\le m_+,\qquad e_{01}^2+e_{11}^2\le m_+,\qquad e_{00}e_{01}-e_{10}e_{11}\le m_- .$$
Half the sum of the first two plus the third is $\tfrac12(u^2+v^2)\le m_++m_-=2$. Finally $(u+v)^2\le2(u^2+v^2)\le8$. $\square$

The minus sign may stand at any of the four places, and $S$ may be replaced by $|S|$: rename answers or questions of Bob; for a minus sign in the row $s=0$ use $-\beta$ in the third inequality.

**Corollary 1 (two different links).** Assume A1, A3–A6, and that Alice has a turn, an act on $A_2$ that exchanges $X$ and $P$ for every state and fulfils A5. Then $|S\,S'|\le8$. *So of any number of pairwise independent links at most one exceeds $2\sqrt2$.*

*Proof.* Use $m_+$ for $(0,0)$ and $(1,1)$, $m_-$ for $(0,1)$ and $(1,0)$, and average within each pair:
$$\tfrac12\big[(e_{00}+e_{01})(e'_{00}+e'_{01})+(e_{10}-e_{11})(e'_{10}-e'_{11})\big]\le m_++m_-=2,\quad\text{i.e. } uu'+vv'\le4 .$$
Now let Alice turn $A_2$ first and let Bob reverse his answer to $b_1$ on $B_2$. Link 2 then has the averages $(e'_{10},-e'_{11};\,e'_{00},-e'_{01})$, so $u'$ and $v'$ have changed places, and $uv'+vu'\le4$. Adding, $(u+v)(u'+v')\le8$. Renaming Bob's answers in one link covers negative $S$. $\square$

Without the turn only $uu'+vv'\le4$ follows. This alone doesn't give 8: $(u,v)=(2,1)$ and $(u',v')=(1,2)$ fulfil it with $SS'=9$.

**Corollary 2 (one link and one note).** Let Alice hold, instead of $A_2$, a cell $N$ that is independent of the link, with $\langle X_N\rangle=r$, $\langle P_N\rangle=q$ and $r+q>0$. Assume A1, A4–A6 and the turn. Then $S\le 4/(r+q)$; in particular $S\le2/r$ for $q=r$.

*Proof.* Contact with $A_1$ in place of the first cell and $N$ in place of the second gives $\langle a\beta\rangle=r\,e_{0t}$, $\langle b\beta\rangle=q\,e_{1t}$, where $\beta$ is Bob's answer to $b_t$. Use $m_+$ for $t=0$ and $m_-$ for $t=1$: $r\,u+q\,v\le2$. With $N$ turned first: $q\,u+r\,v\le2$. Add. $\square$

A cell with both $X$ and $P$ known ($r=q=1$) therefore excludes $S>2$. The strongest quantum note has $r=q=1/\sqrt2$, and Corollary 2 then gives $2\sqrt2$ again.

**Machine check.** The file `Mutual.lean` proves, from joint tables with a fixed table of $(a,b)$: Theorem A (`two_links`, `tsirelson`), the first half of Corollary 1 (`two_unlike`: $uu'+vv'\le4$), Corollary 2 before adding the turned note (`link_note`: $ru+qv\le2$) and for $r=q$ (`link_note_r`), and the product rule for independent pairs (`independent`). On paper only: Lemma 1, the passage from the contact to the tables, and the two steps with a turn.

### 3.4 Ceiling, attainment, and exceeding 2

1. **Ceiling.** Theorem A says $S\le2\sqrt2$. It says no more.
2. **Exceeding 2** isn't implied. Give each cell two ordinary digits $x,p=\pm1$, let $C$ be $x_2\to x_1x_2$, $p_1\to p_1p_2$ and let a link be any shared randomness. All premises hold and $S\le2$.
3. **Attainment** isn't implied either. Quantum mechanics fulfils the premises with $X=\sigma_z$, $P=\sigma_x$ and the controlled-not as $C$. For a maximally entangled pair, with Bob's questions halfway between $X$ and $P$, $e=(1,1,1,-1)/\sqrt2$. Then $u=v=\sqrt2$ and all inequalities of the proof are equalities.

The theorem bounds only $S$ with $X$ and $P$ on Alice's side; for other pairs of questions a contact with the same two rows is needed for them.

### 3.5 What happens without each premise

| Dropped | Example | $S$ |
|---|---|---|
| A4 reciprocity | (a) the coin contact | 4 in both links |
| A2 alike | (b) one strong link beside a quantum one | 4 and 2 |
| A3 independence | (c) mixture of two worlds of type (b) | 3 in both |
| A6 no signal | (d) Bob's choice sets Alice's digit | 4 in both |
| A1 non-negative chances | (e) two strong links under the quantum rule | 4 in both |
| A5 separate sides | the act that cuts links (after Lemma 1), with fair coins for all averages that are 0 | 4 in both |

**(a) Coin contact.** A state of $n$ cells is any family of non-negative tables, one for each choice of a question per cell, whose marginals don't depend on questions asked elsewhere. Define $C_{ij}$ by the new tables: if $X$ is asked on both $i$ and $j$, take the old table for $X_i,X_j$ and replace $x_j$ by $x_ix_j$. If $X$ is asked on just one of them, take the marginal of that table and add a fair coin for the other cell. If $X$ is asked on neither, both show fair coins. All other cells keep their joint table with the cells concerned. The result is again such a family, so there is no negative chance and no signal, for any number of cells and contacts. The copy rows $X_1\mapsto X_1$, $X_2\mapsto X_1X_2$, $X_1X_2\mapsto X_2$ hold jointly with all other cells; $P_1\mapsto P_1P_2$ fails. Start with any number of independent links with $e=(1,1,1,-1)$: all premises except the second row of A4 hold, and $S=4$. (*Reversibility.* $C$ forgets, but Theorem A doesn't ask for more. If a reversible contact is wanted, let the state be the initial family together with the list of acts done so far, where an act immediately followed by itself, up to acts on other cells, is deleted from the list; the tables are those obtained by applying the list. Acts on separate cells commute, so this is well defined, and every act undoes itself.)

**(b) One strong link.** Use the quantum rule for contact and turn, the start averages $(x,p,y)=(1,1,0)$ for *one* cell and $(1,0,0)$ for all others. No quantum state has $(1,1,0)$. Still no chance is ever negative: under contacts and turns, a table entry for $X,P,Y$ on all cells is, up to a non-negative factor, the value of the start on a product of a state of the special cell and the rest; there the special cell meets only the even state or a state with one definite $\pm X,\pm P,\pm Y$ (the acts carry stabilizer states to stabilizer states), with values $1$ or $(1\pm s)/2$, $s\in\{0,1\}$. The acts $C_{12},T_1,C_{12}$ on the special cell and a blank one give a link with averages $XX=XP=PP=1$, $PX=-1$, so $S=4$ with $b_0=P$, $b_1=X$. Beside it place a link with $XX=PP=1$, which has $S'=2$. A1 and A3–A6 hold, and $SS'=8$: Corollary 1 is sharp.

**(c) Common chance.** Take (b) in half of all runs and (b) with the links exchanged in the other half. Both links have $e=(\tfrac12,1,1,-\tfrac12)$, so A2 holds and $S=3$. Every other premise holds in each half and hence in the mixture. Only A3 fails.

**(d) Signal.** Ordinary digits as in 3.4, but Bob's choice $b_t$ sets Alice's cell to $x=1$, $p=(-1)^t$, and he always finds $+1$. Then $e=(1,1,1,-1)$. A1–A4 hold for every choice of Bob; Alice's $P$ shows his choice. (A5 holds here only if Bob chooses first.)

**(e) Negative chances.** Two strong links as in (b). After $C$, for $(a,b,\beta)$ and Bob's choice $(0,0)$: $\langle a\beta\rangle=\langle b\beta\rangle=1$ and $\langle ab\rangle=0$. The chance of $a=b=-\beta=1$ is $(1-1-1)/8=-1/8$.

*Not known:* how far A3 can be weakened with the bound kept.

### 3.6 What the premise costs, and what is known

**The cost.** A4 is a strong premise. It says that the two agreements can be learned together. In quantum mechanics this is the fact that $\sigma_z\otimes\sigma_z$ and $\sigma_x\otimes\sigma_x$ commute although $\sigma_z,\sigma_x$ don't. It isn't special to quantum mechanics: two ordinary digits per cell have it. On $x$ the contact is then the usual controlled-not, on $p$ the controlled-not with the roles exchanged. But whoever assumes A4 for cells that are parts of links has assumed the step that makes the bound possible. The theorem doesn't explain why nature should have such contacts.

## 4. Theorem B: two contact rules under local tomography

This section is independent of Theorem A.

### 4.1 Setting and premises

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

### 4.2 Both rules satisfy the premises

*Ordinary.* Give each cell two definite digits $x,p\in\{1,-1\}$ and let $X=x$, $P=p$, $Y=xp$. The contact is the permutation $(x_1,p_1;x_2,p_2)\mapsto(x_1,p_1p_2;x_1x_2,p_2)$, the turn exchanges $x$ and $p$. Then $Y_1\mapsto x_1p_1p_2=Y_1P_2$, $Y_2\mapsto X_1Y_2$, $Y_1X_2\mapsto p_1p_2x_2=P_1Y_2$, $P_1X_2\mapsto x_1x_2p_1p_2=Y_1Y_2$, which is (2) with $\epsilon=1$. The six states of B3 are even mixtures of two digit pairs. All chances, for any $n$, are chances of digits. The functions $1,x,p,xp$ and their products are a basis of all functions of the digits, so the tables fix the state.

*Quantum.* Cells are qubits, $X,P,Y$ are the Pauli matrices $\sigma_z,\sigma_x,\sigma_y$. The contact is the controlled-NOT gate with control 1, the turn is the Hadamard gate. Conjugation gives $\sigma_z\otimes1\mapsto\sigma_z\otimes1$, $1\otimes\sigma_z\mapsto\sigma_z\otimes\sigma_z$, $\sigma_x\otimes1\mapsto\sigma_x\otimes\sigma_x$, $1\otimes\sigma_x\mapsto1\otimes\sigma_x$. The rest follows by multiplication, for example $P_1X_2\mapsto(\sigma_x\sigma_z)\otimes(\sigma_x\sigma_z)=(-i\sigma_y)\otimes(-i\sigma_y)=-Y_1Y_2$. The Hadamard gate reverses $\sigma_y$. Chances are never negative for any $n$, and products of Pauli matrices span all observables. $\square$

### 4.3 Proof of uniqueness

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

### 4.4 Where the premises are used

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

(b) *Quantum $X,P$ and a free digit $Y$.* A qubit with $X,P$ as in 4.2, and one further ordinary digit asked by $Y$, which contacts leave alone. Again only B1 fails: new $P_1X_2$ is $-\sigma_y\otimes\sigma_y$, which isn't one of the questions.

(c) *Phases.* Follow the controlled-NOT gate by $\exp i(\theta_1\sigma_z\otimes1+\theta_2\,1\otimes\sigma_z+\theta_3\,\sigma_z\otimes\sigma_z)$. For all angles B1-B5 and B7 hold, with qubits. B6 fails in general, for example $P_2\mapsto\cos2\theta_2\,P_2\pm\sin2\theta_2\,X_1Y_2$ for $\theta_3=0$. So copying alone doesn't lead to a finite list.

(d) *Unlike cells.* Two sorts of qubits, $Y$ renamed $-Y$ in the second sort. Contacts between the sorts have $v=-1$ and $u=+1$ with $\epsilon=-1$, within a sort the quantum rule holds. This is quantum mechanics with other names, in any number of cells, but B4 fails. If only *one ordered pair* of cells ever meets, there are rules that don't even take a question to a question. One, with $\epsilon=1$, besides B5, B6 and $X_1P_2\mapsto X_1P_2$, $Y_2\mapsto-X_1Y_2$, $X_1Y_2\mapsto-Y_2$, is
$$\begin{aligned}
2Y_1&\mapsto P_1X_2+P_1Y_2-Y_1-Y_1P_2, & 2P_1X_2&\mapsto Y_1-Y_1X_2-Y_1P_2-Y_1Y_2,\\
2Y_1P_2&\mapsto-P_1X_2-P_1Y_2-Y_1-Y_1P_2, & 2P_1Y_2&\mapsto Y_1+Y_1X_2-Y_1P_2+Y_1Y_2,\\
2Y_1X_2&\mapsto-P_1X_2+P_1Y_2+Y_1X_2-Y_1Y_2, & 2Y_1Y_2&\mapsto-P_1X_2+P_1Y_2-Y_1X_2+Y_1Y_2 .
\end{aligned}$$
From the 36 definite pairs it reaches 122 tables in all, none with a negative chance (complete enumeration in exact arithmetic).

(e) *Two alike cells only.* Lines 1 and 2 of Step 7 leave $e=e'$ and $u=\epsilon ev$, that is four rules for each $\epsilon$. All eight pass every sequence on two cells (complete enumeration: 60 tables for each).

### 4.5 What removes the ordinary rule

**Condition G(r).** There is a cell with averages $x=p=r$, $y=0$, and any number of independent copies of it.

**Proposition.** *Under the ordinary rule G(r) is impossible for every $r>\frac12$. Under the quantum rule it is possible exactly for $r\le1/\sqrt2$.*

*Proof.* Ordinary rule: take three copies and the acts $C_{12},C_{23},T_1,C_{12},T_1,C_{13}$. In terms of the questions before,
$$X_2=Y_1Y_2,\quad X_3=Y_2Y_3,\quad X_1=X_1P_2P_3,\quad P_1=P_1P_2P_3,\quad Y_1=Y_1,$$
and products are formed with $XP=Y$ and no signs. $Y_1Y_2$, $Y_2Y_3$, $Y_1Y_3$ have average 0, so the answers $X_2=X_3=1$ have chance $\frac14$. Given them, new $X_1$ has the average $\langle X_1P_2P_3\rangle+\langle P_1X_2P_3\rangle+\langle X_1X_2X_3\rangle+\langle P_1P_2X_3\rangle=4r^3$, new $P_1$ likewise $4r^3$, and new $Y_1$ has 0. So three copies of strength $r$ give, with chance $\frac14$, one of strength $r'=4r^3$, that is $2r'=(2r)^3$. After $k$ rounds with $3^k$ copies $2r_k=(2r)^{3^k}$. If $2r>1$, some $r_k$ exceeds 1, and the chance of all the answers together with $X=-1$ is negative.

Quantum rule: for $r\le1/\sqrt2$ the cell is a qubit state. For the converse take two copies and one contact; the chance of $X_2=P_1=-1$ is $\frac14(1-x^2-p^2-y^2)=\frac14(1-2r^2)$ by (3) and (2). $\square$

**Does G(r) already say "not ordinary"? Yes, in substance.** Definite digits with $Y=XP$ obey $x+p\le1+y$ for every mixture, since $(1-x)(1-p)\ge0$. So a cell with $r>\frac12$, $y=0$ is by definition not a mixture of definite digits, and $\frac12$ is the exact border. For this rule the single cell isn't asked for $X$, $P$ and $Y$ together, so the contradiction appears only with several copies; our argument needs more of them as $r$ nears $\frac12$. G(r) is thus an experimental statement that selects the quantum rule from the two. It is not an explanation of the sign $\epsilon=-1$.

### 4.6 Scope, and what is checked by machine

- Theorem B fixes the *contact and the turn*, not the full set of states. It doesn't yield quantum mechanics: other acts, state spaces of single cells and questions between $X$ and $P$ aren't treated.
- Strong inputs are B1 (four numbers per cell, sixteen for two, as for qubits), the three alike questions, and B5 with B6, which prescribe seven of sixteen rows. The pattern $\pi$ and the tie between the turn's sign and the contact's sign come out.

| Statement | Status |
|---|---|
| The three relations of Step 1 contradict each other | Lean, `Classify.step1` |
| Steps 5, 6: from flips as acts, $g_b,g'_a=\pm1$, positivity on two cells and *reversible* acts to "one question to one question, four signs" | Lean, `Classify.classify` (other argument than Step 6: reversibility is assumed there) |
| The ordinary rule meets the premises of `classify` | Lean, `Classify.ordinary` in `Control.lean` |
| Step 7: of 32 sign choices exactly the two of (2) pass explicit tests on three cells | Lean, `Three.two_laws`, `Three.survivors` |
| Derivation of the relations of Step 1; Steps 2, 3, 4; Step 6 without reversibility; from two-cell matrix to three cells; 4.2; 4.5 | paper |
| The counterexamples (d, one ordered pair) and (e) | complete enumeration by program |

## 5. Relation to known results

**Theorem A.**

- *The inequality is known.* $(e_{00}+e_{01})^2+(e_{10}-e_{11})^2\le4$ is, up to naming, Uffink's quadratic inequality [1]. It is known to follow from information causality [2, 3].
- *The core of the argument is known.* Cabello [4] takes two independent, alike experiments, assumes that the products $A_0A_0'$ and $A_1A_1'$ of the answers of two copies have a joint probability distribution, and gets the bound $2\sqrt2$ from sums over exclusive events. His joint distribution is an assumption (his step III). For two different graphs a related argument with two copies is due to Yan [5].
- *Joint measurements on two boxes* were used before by Skrzypczyk, Brunner and Popescu [6]. Their "coupler" is postulated; the quantum bound appears as the border above which two boxes can swap non-locality.
- *What we add.* The joint distribution isn't assumed for the pair of products. It follows from two rows of an interaction, applied to systems that are already linked with distant ones (Lemma 1). The proof uses averages only. The bound on one side only, $|SS'|\le8$, and the bound with a single note are by-products. We found none of this in the papers we read. We regard Theorem A as a *new derivation of a known bound from a premise about interactions*, not as a new bound.

**Theorem B.**

- *Coecke, Edwards and Spekkens* [7] come closest. In categories with three alike, mutually unbiased two-valued observables on a system with six states, the correlations of three-party states "can take only two forms", belonging to the two groups with four elements; simple quantum mechanics and Spekkens' toy theory are the examples. Theorem B has the same pair of survivors. The premises differ: they assume copying structures for every observable, a composition with adjoints, and that every state is one of six. We assume positivity for product questions, local tomography and one linear interaction with seven prescribed rows, and we classify the interaction. We haven't found a proof of either theorem from the other.
- *The sign* that separates the two rules is known: for a maximally correlated pair the number of anti-correlations in $X,P,Y$ is odd for qubits and even for Spekkens' toy theory [8]. Höhn [9] meets the same alternative between products of correlation questions in his reconstruction from rules about information.
- *Continuous interactions.* De la Torre, Masanes, Short and Müller [10] get quantum theory from local tomography, ball-shaped systems that are locally like qubits, and one continuous reversible interaction. They remark that their method "does not easily generalise to … discrete transformations". Krumm and Müller [11] and Masanes, Müller, Augusiak and Pérez-García [12] also assume connected groups of transformations. Theorem B assumes no continuity, but it assumes reciprocity and doesn't yield the state space.
- *Two solutions with opposite sign* also occur in Dakić and Brukner [13]: quantum theory and its mirror image, which fails for three systems. That is another pair than ours: our second rule is the classical one.
- *Discrete interactions* are part of a listed open problem [16]: which locally tomographic theories have reversible interactions? It names two discrete examples, classical bits and stabilizer states, both with the controlled-NOT gate. These are our two survivors. The problem is wider than Theorem B: it doesn't prescribe rows of the interaction. For box-like systems with the largest composite state spaces only trivial reversible interactions exist [14, 15].

**How far we read.** Full texts: [4, 6, 7, 10, 16]. In part: [2, 8, 9, 11–15]. [1, 3, 5] are known to us from abstracts or from other papers that quote them. The search was made by AI participants within one hour. It can't show that the results are new.

## 6. What remains open

1. **Why reciprocity?** A one-way interaction is reversible as well. Without a physical reason for (R), Theorem A trades one premise for another.
2. **Why local tomography?** Theorem B fails without it, with explicit competitors.
3. **Which survivor?** Condition G(r) selects the quantum rule, but it is close to saying "not classical".
4. **Robustness.** Both theorems assume exact rows. We have no version for interactions that satisfy them approximately.
5. **More than two answers.** Only two-valued questions are treated.

## References


[1] J. Uffink, *Quadratic Bell inequalities as tests for multipartite entanglement*, [quant-ph/0201070](https://arxiv.org/abs/quant-ph/0201070).

[2] M. Pawłowski et al., *Information causality as a physical principle*, Nature 461, 1101 (2009), [0905.2292](https://arxiv.org/abs/0905.2292).

[3] P. Jain et al., *Information causality as a tool for bounding the set of quantum correlations*, [2308.02478](https://arxiv.org/abs/2308.02478).

[4] A. Cabello, *Exclusivity principle and the quantum bound of the Bell inequality*, [1406.5656](https://arxiv.org/abs/1406.5656).

[5] B. Yan, *Quantum correlations are tightly bound by the exclusivity principle*, [1303.4357](https://arxiv.org/abs/1303.4357).

[6] P. Skrzypczyk, N. Brunner, S. Popescu, *Emergence of quantum correlations from nonlocality swapping*, Phys. Rev. Lett. 102, 110402 (2009), [0811.2937](https://arxiv.org/abs/0811.2937).

[7] B. Coecke, B. Edwards, R. W. Spekkens, *Phase groups and the origin of non-locality for qubits*, [1003.5005](https://arxiv.org/abs/1003.5005).

[8] R. W. Spekkens, *In defense of the epistemic view of quantum states: a toy theory*, [quant-ph/0401052](https://arxiv.org/abs/quant-ph/0401052).

[9] P. A. Höhn, *Toolbox for reconstructing quantum theory from rules on information acquisition*, [1412.8323](https://arxiv.org/abs/1412.8323).

[10] G. de la Torre, Ll. Masanes, A. J. Short, M. P. Müller, *Deriving quantum theory from its local structure and reversibility*, [1110.5482](https://arxiv.org/abs/1110.5482).

[11] M. Krumm, M. P. Müller, *Quantum computation is the unique reversible circuit model for which bits are balls*, [1804.05736](https://arxiv.org/abs/1804.05736).

[12] Ll. Masanes, M. P. Müller, D. Pérez-García, R. Augusiak, *Entanglement and the three-dimensionality of the Bloch ball*, [1111.4060](https://arxiv.org/abs/1111.4060).

[13] B. Dakić, Č. Brukner, *Quantum theory and beyond: is entanglement special?*, [0911.0695](https://arxiv.org/abs/0911.0695).

[14] D. Gross, M. Müller, R. Colbeck, O. Dahlsten, *All reversible dynamics in maximally nonlocal theories are trivial*, [0910.1840](https://arxiv.org/abs/0910.1840).

[15] S. W. Al-Safi, J. Richens, *Reversibility and the structure of the local state space*, [1508.03491](https://arxiv.org/abs/1508.03491).

[16] *Reversible dynamics on composite systems*, Open quantum problems, problem 42, [oqp.iqoqi.oeaw.ac.at](https://oqp.iqoqi.oeaw.ac.at/reversible-dynamics-on-composite-systems).
