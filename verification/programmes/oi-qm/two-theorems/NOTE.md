---
title: "Reciprocal interactions of two-valued systems"
subtitle: "A classification, and a remark on the ceiling for Bell correlations. Technical note, draft of 30 December 2026. Prepared with AI participants; not reviewed by a human specialist"
---

**Abstract.** A controlled-NOT gate copies one two-valued question from a first system to a second and, at the same time, a complementary question from the second to the first. We study what such rows of an interaction imply for abstract probabilistic systems. The two results don't depend on each other.

*Theorem A (ceiling).* If one side can learn for two systems whether their $X$ agree and whether their $P$ agree, and nothing signals, then two alike, independent links obey $(e_{00}+e_{01})^2+(e_{10}-e_{11})^2\le4$, hence $S\le2\sqrt2$. This is Cabello's argument with two copies in a shorter form, without his exclusivity principle. The inequality is Uffink's. An interaction with two suitable rows supplies the joint question; reciprocity as such isn't needed. We add a premise weaker than independence and a version with errors.

*Theorem B (classification).* Assume that separate questions fix the state of several systems, that each system has three alike two-valued questions with states in which one of them is certain and the other two are even, that any number of independent systems is available, and that one linear map describes the interaction of any two alike systems whatever else they are linked with. If four of its sixteen rows are those of reciprocal copying, the map is one of exactly two: that of definite bits or that of Pauli operators. It isn't assumed that the interaction can be undone, that a question goes to a question, that any other act exists, or that acts form a finite list or a continuous family. The statement is verified in Lean in both directions. We found no equivalent theorem in the literature.

Neither theorem derives quantum mechanics.

## 1. Introduction

**The question.** In quantum mechanics the interaction that copies $X$ from system 1 to system 2 also copies $P$ from system 2 to system 1 ("phase kickback"). Definite bits do the same if each carries two digits. How much of the quantum limits already follows from rows of this kind, if nothing else quantum is assumed?

**What is not claimed.** Theorem A gives a ceiling. It says neither that values above 2 occur nor that $2\sqrt2$ is reached. Its argument is known; we include it because it shows what rows of an interaction contribute. Theorem B leaves the classical rule standing. The extra condition G(r) of section 4.5 that removes it comes close to demanding "not classical". The frame of Theorem B already resembles bits and qubits; what is classified is one interaction inside this frame.

## 2. Notation

**System.** A *system* or *cell* has questions with answers $\pm1$. We use $X$, $P$ and, in Theorem B only, a third question $Y$. For a state, $\langle Q\rangle$ is the average answer to $Q$. For questions on different systems, $\langle Q_1R_2\rangle$ is the average of the product of the answers.

**Interaction.** The *contact* $C_{12}$ with control 1 and target 2 is written in the picture "question after the contact = question before it". A row $Q\mapsto R$ means: for every state, asking $Q$ after the contact has the same average as asking $R$ before it.

$$\text{copy:}\quad X_1\mapsto X_1,\quad X_2\mapsto X_1X_2;\qquad \text{reciprocity:}\quad P_2\mapsto P_2,\quad P_1\mapsto P_1P_2 .$$

**Correlations.** For a bipartite state let $e_{st}$ be the average of the product of the first side's answer to question $s$ ($0=X$, $1=P$) and the second side's answer to its question $t\in\{0,1\}$. Then $S=e_{00}+e_{01}+e_{10}-e_{11}$. Without influence at a distance $|S|\le2$; in quantum mechanics $|S|\le2\sqrt2$; the algebraic maximum is 4.

## 3. Theorem A: joint agreement bounds the correlations of two alike links

### 3.1 Setting and premises

Alice holds the cells $A_1,A_2$, Bob the distant cells $B_1,B_2$. Alice's questions are $X$ and $P$, Bob's are $b_0,b_1$ (any two yes-no questions). All answers are $\pm1$. $A_i$ and $B_i$ form **link** $i$. For $s,t\in\{0,1\}$ let $e_{st}$ be the average of (answer of $A_1$ to question $s$)·(answer of $B_1$ to $b_t$), where $s=0$ means $X$ and $s=1$ means $P$; $e'_{st}$ is the same for link 2. Put
$$u=e_{00}+e_{01},\qquad v=e_{10}-e_{11},\qquad S=u+v .$$

In every run Bob first asks $b_t$ on $B_1$ and $b_{t'}$ on $B_2$; $\beta$ is the product of his answers. Then Alice acts.

- **A1 (tables).** For every choice of one question per cell there is one joint table of non-negative chances for all answers. If runs are sorted by the answers of some cells, each sort is again a state of the other cells.
- **A2 (alike links with a common cause).** There is a hidden variable $\lambda$, independent of all choices of questions, such that for each $\lambda$ the two links are independent and have the same averages $e^\lambda_{st}$. So $e_{st}=e'_{st}=\mathbb E\,e^\lambda_{st}$. Fully independent alike links are the case of one $\lambda$.
- **J (joint agreement).** Alice has one procedure that gives two answers $a,b=\pm1$ with a joint table of chances. In *every* state of her pair
$$\langle a\rangle=\langle X_1X_2\rangle,\qquad\langle b\rangle=\langle P_1P_2\rangle .$$
 It is the same procedure whatever Bob asked and found, and it acts on each sort of runs as on any other state.
- **A3 (no signal).** The table of $(a,b)$ doesn't depend on Bob's questions.

*Not assumed:* a third question, local tomography, reversibility, Hilbert space. **J is the premise that does the work.** It says that the agreement of the two $X$ and the agreement of the two $P$ can be learned together, although $X$ and $P$ of one cell needn't be. This is typical of quantum mechanics ($\sigma_z\otimes\sigma_z$ and $\sigma_x\otimes\sigma_x$ commute), but cells with two ordinary digits have it as well.

"Every state" includes every state that Bob's answers can leave behind. So the averages of $a$ and $b$ respect such mixtures: a form of linearity is contained in J.

### 3.2 A contact supplies J

**Proposition 1.** Suppose Alice can perform an act $C$ on her pair such that for every state
$$\langle X_2\rangle_{\rm after}=\langle X_1X_2\rangle_{\rm before},\qquad\langle P_1\rangle_{\rm after}=\langle P_1P_2\rangle_{\rm before},\tag{C}$$
and that $C$ acts on each sort of runs as on any other state. Then J holds.

*Proof.* After $C$, ask $X$ on $A_2$ (answer $a$) and $P$ on $A_1$ (answer $b$). These are two questions to two different cells, so A1 gives their joint table. The averages are (C). $\square$

Before the contact the two agreements need two different questions on each cell; the contact moves them to different cells. A *reciprocal* contact has the first row because it copies $X$ from cell 1 to cell 2, and the second because it copies $P$ from cell 2 to cell 1.

**Proposition 2 (converse).** Suppose J holds and Alice can prepare cells with definite $X=\pm1$ and cells with definite $P=\pm1$. Then an act with the two rows (C) exists.

*Proof.* Run the procedure of J. Then replace $A_2$ by a cell with $X=a$ and $A_1$ by a cell with $P=b$. Afterwards $\langle X_2\rangle=\langle a\rangle$ and $\langle P_1\rangle=\langle b\rangle$. The act treats sorts of runs as the procedure does. $\square$

So, given such cells, the two rows (C) say no more than J. They don't express reciprocity or reversibility: the act of Proposition 2 measures and prepares, keeps neither $X_1$ nor $P_2$, and can't in general be undone. A reciprocal contact is one physical way to obtain J, not the only one.

### 3.3 Linked cells

**Lemma 1.** Assume A1, A2, J. For Bob's choice $(t,t')$ the answers $a,b,\beta$ have a joint table, and
$$\langle a\beta\rangle=\mathbb E\,e^\lambda_{0t}e^\lambda_{0t'},\qquad\langle b\beta\rangle=\mathbb E\,e^\lambda_{1t}e^\lambda_{1t'} .$$

*Proof.* Sort the runs by $\beta$; let $w_\beta$ be the chance of a sort. Each sort is a state of Alice's pair (A1), so J gives a table of $(a,b)$ and $\langle a\rangle_\beta=\langle X_1X_2\rangle_\beta$. Multiplying by $w_\beta$ gives the joint table. Multiplying by $\beta w_\beta$ and adding gives $\langle a\beta\rangle=\langle X_1X_2\beta\rangle$. This is the average of (answer of $A_1$ · answer of $B_1$)·(answer of $A_2$ · answer of $B_2$), which A2 evaluates. The same with $P$. $\square$

**Why "each sort" is needed.** Let a procedure draw $a$ and $b$ separately, without regard to Bob, with the averages $\langle X_1X_2\rangle$ and $\langle P_1P_2\rangle$ taken over *all* runs. The two equations of J hold for the pair by itself, no chance is negative and there is no signal. But $\langle a\beta\rangle=\langle a\rangle\langle\beta\rangle$: the links are cut. Two links with $S=4$ would be allowed.

### 3.4 The bound

**Theorem A.** Under A1, A2, A3 and J,
$$(e_{00}+e_{01})^2+(e_{10}-e_{11})^2\le4,\qquad\text{hence }|S|\le2\sqrt2 .$$

*Proof.* Let $m_\pm$ be the average of $|a\pm b|$. By A3 these numbers don't depend on Bob's choice. As $a,b=\pm1$, always $|a+b|+|a-b|=2$, so $m_++m_-=2$. For every choice $\langle(a+b)\beta\rangle\le m_+$ and $\langle(a-b)\beta\rangle\le m_-$. Use the first for $(t,t')=(0,0)$ and $(1,1)$, the second for $(0,1)$. With $u_\lambda=e^\lambda_{00}+e^\lambda_{01}$ and $v_\lambda=e^\lambda_{10}-e^\lambda_{11}$, half the sum of the first two plus the third is
$$\tfrac12\,\mathbb E\,(u_\lambda^2+v_\lambda^2)\le m_++m_-=2 .$$
Since $u=\mathbb E\,u_\lambda$ and $v=\mathbb E\,v_\lambda$, the mean of squares is at least the square of the mean, so $u^2+v^2\le4$. Finally $(u+v)^2\le2(u^2+v^2)\le8$. $\square$

Renaming Bob's questions and answers, and using $-\beta$ in the third inequality, puts the minus sign of $S$ at any of the four places.

**Remark (general dependence).** Let $Q=X$ for $s=0$ and $Q=P$ for $s=1$, and let $D_s(t,t')$ be the average of the product $Q_1\,b_t\,Q_2\,b_{t'}$ of all four answers, minus $e_{st}e'_{st'}$. For links with equal averages and any dependence, the same proof with all four choices of Bob gives
$$u^2+v^2\le4-\Delta,\qquad\Delta=\sum_{t,t'}\big[D_0(t,t')+(-1)^{t+t'}D_1(t,t')\big].$$
Only $\Delta\ge0$ is needed for the bound. Example (c) below has $\Delta=-\tfrac12$ and meets this inequality with equality. We suspect, but haven't proved, that links from an unlimited exchangeable family always admit a common cause as in A2 (de Finetti's theorem for non-signalling tables).

**Corollary 0 (errors).** If the two equations of J hold only up to $\delta$ in every state, then $|S|\le\sqrt{8+16\delta}$. *Proof.* Each average in Lemma 1 shifts by at most $\delta$, each of the three inequalities by at most $2\delta$, their combination by $4\delta$. So $u^2+v^2\le4+8\delta$. $\square$

**Corollary 1 (two different links).** Let the links be independent but not alike. Assume A1, A3, J, and that Alice also has a crossed procedure J$'$, with the same properties and with $\langle a\rangle=\langle X_1P_2\rangle$, $\langle b\rangle=\langle P_1X_2\rangle$. Then $|S\,S'|\le8$. *So of any number of pairwise independent links at most one exceeds $2\sqrt2$.*

J$'$ follows from J if Alice can first turn $A_2$, by an act that exchanges $X_2$ and $P_2$ also jointly with all other cells ($A_1$ included), on each sort of runs.

*Proof.* Use $m_+$ for $(0,0)$ and $(1,1)$, $m_-$ for $(0,1)$ and $(1,0)$, and add: $uu'+vv'\le2(m_++m_-)=4$. For J$'$, with its own $m'_\pm$, use $\langle(a+b)\beta\rangle$ for $(0,0)$, $-\langle(a+b)\beta\rangle$ for $(1,1)$, $-\langle(a-b)\beta\rangle$ for $(0,1)$ and $\langle(a-b)\beta\rangle$ for $(1,0)$. The sum is $uv'+vu'\le4$. Adding, $(u+v)(u'+v')\le8$. Renaming Bob's answers in one link gives the other sign. $\square$

**Corollary 2 (one link and one note).** Let $A_2$ be replaced by a cell independent of the link, with $\langle X\rangle=r$, $\langle P\rangle=q$, $r+q>0$. With A1, A3, J, J$'$: $S\le4/(r+q)$. For $q=r$ this is $S\le2/r$, and J alone suffices.

*Proof.* Now $\beta$ is Bob's one answer to $b_t$. J gives $\langle a\beta\rangle=r\,e_{0t}$, $\langle b\beta\rangle=q\,e_{1t}$. With $m_+$ for $t=0$ and $m_-$ for $t=1$: $ru+qv\le2$. J$'$ gives $qu+rv\le2$. Add. $\square$

### 3.5 Ceiling, attainment, exceeding 2

1. Theorem A is a **ceiling** and nothing more, and only for $S$ formed with $X$ and $P$ on Alice's side.
2. **Exceeding 2** isn't implied. Give each cell two digits $x,p=\pm1$ and let $C$ be $x_2\to x_1x_2$, $p_1\to p_1p_2$. With shared randomness as links all premises hold and $|S|\le2$.
3. **Attainment** isn't implied. Quantum mechanics attains it: $X=\sigma_z$, $P=\sigma_x$, $C$ the controlled-not, a maximally entangled pair, Bob's questions halfway between $X$ and $\pm P$. Then $e=(1,1,1,-1)/\sqrt2$.

### 3.6 What happens without each premise

**(a) Without J: $S=4$ in any number of links.** A state is any family of non-negative tables, one for each choice of a question per cell, whose marginals don't depend on questions asked elsewhere. Independent links with $e=(1,1,1,-1)$ and fair single answers are such a state. By the theorem no procedure that keeps A1 and A3 fulfils J here. There is even a contact with the first row of (C): where $X$ is asked on both cells, $x_2$ becomes $x_1x_2$; where another question is asked on one of them, that cell shows a fair coin, and all other cells keep the marginal they have *after* this replacement. The second row of (C) fails.

**(b) Without alikeness: $S=4$ beside $S'=2$.** Use the controlled-not and the exchange of $\sigma_z$ and $\sigma_x$ as acts, but start *one* cell with the averages $(1,1,0)$ of $(\sigma_z,\sigma_x,\sigma_y)$, which no quantum state has, and all others with $(1,0,0)$. No chance for the questions $X,P,Y$ is ever negative. For these acts carry stabilizer states to stabilizer states; undoing them, every chance is a non-negative multiple of the value of the start on a product in which the special cell meets the even state or a state with one definite $\pm X,\pm P,\pm Y$. Those values are $1$, or $\tfrac12(1\pm1)$, or $\tfrac12$. The acts $C_{12},T_1,C_{12}$ on the special cell and another one give $\langle XX\rangle=\langle XP\rangle=\langle PP\rangle=1$, $\langle PX\rangle=-1$, so $S=4$ with $b_0=P$, $b_1=X$. Beside it stands a link with $\langle XX\rangle=\langle PP\rangle=1$, for which $S'=2$. All premises of Corollary 1 hold and $SS'=8$: that bound is sharp.

**(c) Without a common cause of the required kind: $S=3$ in both links.** Take (b) in half of all runs and (b) with the links exchanged in the other half. Then $e=e'=(\tfrac12,1,1,-\tfrac12)$. Within each half the links are independent but not alike.

**(d) Without A3: $S=4$ in both links.** Take digits and $C$ as in 3.5. In each link Bob always finds a fair coin $c$, and his question $b_t$ sets Alice's digits to $x=c$, $p=(-1)^tc$. Then $e=(1,1,1,-1)$. Neither $X$ nor $P$ of a single cell shows his question. But after one contact $ab=(-1)^{t+t'}$: the contact makes a hidden signal visible.

**(e) Without non-negative chances: $S=4$ in both links.** Take two strong links as in (b). For Bob's choice $(0,0)$: $\langle a\beta\rangle=\langle b\beta\rangle=1$, $\langle ab\rangle=0$, so $a=b=-\beta=1$ has the chance $(1-1-1)/8$.

### 3.7 Relation to earlier work

**Cabello [4]** takes two independent alike experiments, assumes that Alice's two products have a joint distribution (his step III) and obtains $2\sqrt2$ from the exclusivity principle. **Theorem A is a reformulation of this argument.** In our letters, for Bob's choice $(0,1)$, consider the three events $\{a=1,\beta=1\}$, $\{b=1,\beta=-1\}$, $\{a=-1,b=-1\}$. No two of them can occur together, and they belong to one joint table. So their chances add up to at most 1, without an exclusivity principle. Written out, this is
$$\langle a\beta\rangle-\langle b\beta\rangle+\langle ab\rangle\le1,$$
which is exactly our $\langle(a-b)\beta\rangle\le m_-$, because $|a-b|=1-ab$. With $b\to-b$ it is the inequality for $m_+$. Adding the four choices of Bob, the terms $\langle ab\rangle$ cancel by A3. For links with $e=(1,1,1,-1)\,S/4$ and $w=2+S/2$ (the sum of the four winning chances) the result is $w^2+(4-w)^2+4\le16$, which is $S^2\le8$. What replaces the exclusivity principle is: one joint table per choice of Bob, and no signals.

**Uffink [1]** has the quadratic inequality, proved for quantum states. Information causality also gives the bound $2\sqrt2$ [2]. **Banik et al. [17]** have $S\le2/\lambda$ if blurred versions of Alice's two questions, with sharpness $\lambda$, can be asked together. Corollary 2 for $q=r$ is this result, with contact and note as the source of the joint question.

**What we add** is small: a proof from averages with a premise on one side only; a common cause in place of independence; the version with errors; $|SS'|\le8$; and the remark that a reciprocal contact supplies J. We haven't found the last point in the papers we read, which doesn't prove that it is new.

### 3.8 Machine check

- **`Contact.lean`** starts from the two rows (C), stated for all states of the pair, and from tables for questions to different cells. `Contact.joint` constructs the joint table of $a,b,\beta$ (Proposition 1 with Lemma 1). `Contact.ceiling` is Theorem A for independent alike links. `Contact.quiet_of_mixtures` derives A3 from the absence of signals in one link, if putting side by side, contact and tables respect mixtures. `Contact.shared_ok` shows that the premises can be met; `Contact.reached` gives a small model that meets them with $S=2\sqrt2$, so they can't give a smaller bound; `Contact.strong_signals` is example (d).
- **`Mutual.lean`** starts from joint tables: Theorem A (`two_links`, `tsirelson`), $uu'+vv'\le4$ (`two_unlike`), $ru+qv\le2$ (`link_note`), and $S\le2/r$ (`link_note_r`).
- **On paper only:** Proposition 2; the common cause, the remark with $\Delta$, Corollary 0; J$'$ and so $|SS'|\le8$ and $S\le4/(r+q)$; the examples except (d); the comparison in 3.7. That Bob's answers leave Alice's pair in states on which the contact acts as usual is built into the definitions in Lean; it is a physical premise.

## 4. Theorem B: two contact rules under local tomography

This section is independent of Theorem A.

### 4.1 Setting and premises

A *cell* can be asked one of three yes-no questions $X,P,Y$, answers $\pm1$. For $n$ cells a *product question* is a word $R=R_1\cdots R_n$ with $R_i\in\{I,X,P,Y\}$; $I$ means that cell $i$ isn't asked. We write $P_1X_2$ for the word with $P$ on cell 1, $X$ on cell 2 and $I$ elsewhere.

- **B1 (local tomography, linearity).** A state of $n$ cells is given completely by its *table* $s(R)$, the averages of the products of the answers to all $4^n$ product questions; $s(I\cdots I)=1$. Every act changes tables linearly.
- **B2 (no negative chance).** Separate cells can be asked together. For every admissible table and all $R_i\in\{X,P,Y\}$, $a_i=\pm1$, the chance of the answers $a_1,\dots,a_n$ is
$$2^{-n}\sum_{S\subseteq\{1,\dots,n\}}\Big(\prod_{i\in S}a_i\Big)\,s(R_S)\ \ge 0,\tag{1}$$
where $R_S$ keeps the letters in $S$ and has $I$ elsewhere.
- **B3 (admissible tables).** For each $Q\in\{X,P,Y\}$ and each sign there is a cell for which $Q$ has that answer with certainty and the other two averages are 0. Cells prepared in these or other admissible ways can be prepared independently, in any number (tables multiply). Acts lead from admissible to admissible tables, for any finite sequence. Cells may be ignored.
- **B4 (contact, alike cells).** For any ordered pair $(i,j)$ of cells there is a contact $C_{ij}$. It is given by one real $16\times16$ matrix $M$, the same for all pairs, however the two cells are linked to others: on the letters of $i,j$ it acts by $M$, on all other letters as the identity. We write $R\mapsto\sum_{R'}M(R,R')R'$: the average of $R$ *after* the contact is this combination of averages *before*.
- **B5 (copy).** $X_1\mapsto X_1,\quad X_2\mapsto X_1X_2.$
- **B6 (reciprocity).** $P_2\mapsto P_2,\quad P_1\mapsto P_1P_2.$

Nothing is assumed about the other rows of $M$: apart from $1\mapsto1$, four of the sixteen are given and eleven are open. We do not assume that a question goes to a question, that a contact can be undone, that there are finitely many acts, or that acts form continuous families. No other act is assumed, in particular none that exchanges $X$ and $P$.

**Theorem B.** Under B1-B6 the contact is one of two, $u=1$ or $u=-1$:
$$Y_1\leftrightarrow Y_1P_2,\quad Y_2\leftrightarrow X_1Y_2,\quad Y_1X_2\leftrightarrow P_1Y_2,\quad X_1P_2\mapsto X_1P_2,\quad P_1X_2\leftrightarrow u\,Y_1Y_2,\tag{2}$$
together with $X_1X_2\mapsto X_2$ and $P_1P_2\mapsto P_1$. Both contacts satisfy B1-B6, and each is its own reverse. We call $u=1$ the *ordinary rule* and $u=-1$ the *quantum rule*.

**Corollary (turn).** If the cells also have an act $T$: $X\mapsto P$, $P\mapsto X$, $Y\mapsto\eta Y$ with a real number $\eta$, then $\eta=u$: the turn keeps $Y$ under the ordinary rule and reverses it under the quantum rule. Both rules allow such a turn.

**What is put in.** Much of the frame of a bit or a qubit is assumed: four numbers for a cell and sixteen for a pair (B1), three questions on an equal footing with states in which one answer is certain and the other two averages are exactly 0 (B3), unlimited independent copies (B3), and one matrix that ignores all links (B4). Within this frame the contact is one of two. The frame itself is not explained. What comes out is the product structure "$XP$ acts like $Y$", that every question goes to one question, that the contact can be undone, and that the turn's sign is tied to the contact's sign.

### 4.2 Both rules satisfy the premises

*Ordinary.* Give each cell two definite digits $x,p\in\{1,-1\}$ and let $X=x$, $P=p$, $Y=xp$. The contact is the permutation $(x_1,p_1;x_2,p_2)\mapsto(x_1,p_1p_2;x_1x_2,p_2)$, the turn exchanges $x$ and $p$. Then for example $Y_1\mapsto x_1p_1p_2=Y_1P_2$ and $P_1X_2\mapsto p_1p_2x_1x_2=Y_1Y_2$; this is (2) with $u=1$, and the turn keeps $Y$. The six states of B3 are even mixtures of two digit pairs. All chances, for any $n$, are chances of digits. The functions $1,x,p,xp$ and their products are a basis of all functions of the digits, so the tables fix the state.

*Quantum.* Cells are qubits, $X,P,Y$ are the Pauli matrices $\sigma_z,\sigma_x,\sigma_y$. The contact is the controlled-NOT gate with control 1, the turn is the Hadamard gate. Conjugation gives the rows of B5 and B6, and the rest follows by multiplication, for example $P_1X_2\mapsto(\sigma_x\sigma_z)\otimes(\sigma_x\sigma_z)=(-i\sigma_y)\otimes(-i\sigma_y)=-Y_1Y_2$. This is (2) with $u=-1$, and the Hadamard gate reverses $\sigma_y$. Chances are never negative for any $n$, and products of Pauli matrices span all observables. $\square$

### 4.3 Proof of uniqueness

**Conventions.** $(Q_a,Q'_b)$ is the independent pair of cells in which $Q$ on cell 1 is surely $a$ and $Q'$ on cell 2 surely $b$. Its only entries different from 0 are $1$, $a$ at $Q_1$, $b$ at $Q'_2$ and $ab$ at $Q_1Q'_2$. We use:

**(D)** *If two separate questions have certain answers, their product is the product of the answers; and if $A$ is certain with value $a$, then $s(AB)=a\,s(B)$.* This is (1): with $s(A)=a$ the two chances for "$A=-a$, $B=\pm1$" add up to 0, so both vanish.

**(M)** *Mixtures.* The inequalities (1) are linear in the table. So they also hold for averages of admissible tables, and all averages lie in $[-1,1]$.

**Lemma 0 (two further rows, in part).** *On all tables $(P_a,X_b)$, $(Y_a,X_b)$ and those with $X_1$ certain, $X_1X_2\mapsto X_2$. On all tables $(P_a,X_b)$, $(P_a,Y_b)$ and those with $P_2$ certain, $P_1P_2\mapsto P_1$.* Let $X_1$ be surely $a$. Then new $X_1$ is surely $a$, and by (D) new $X_1X_2$ is $a$ times new $X_2$, that is $a\,s(X_1X_2)=s(X_2)$. So new $X_1X_2=s(X_2)+W(s)$, where $W$ vanishes on all pairs $(X_a,\cdot)$ and thus contains only words with $P$ or $Y$ on cell 1. On $(P_a,X_b)$ we have $W=ca+c'ab$, and $|b+ca+c'ab|\le1$ for all signs. For $b=1$ this gives $c+c'=0$, for $b=-1$ it gives $c-c'=0$. So $W=0$ there, and in the same way on $(Y_a,X_b)$. The second claim is the mirror image. $\square$

Write $h(s)$ for the new average of $P_1X_2$ and $h(R)$ for the part of $h$ in the word $R$. New $P_1$ is $s(P_1P_2)$, new $X_2$ is $s(X_1X_2)$, so (1) for "$P_1$ and $X_2$ after the contact" is
$$1+\sigma\,s(X_1X_2)+\tau\,s(P_1P_2)+\sigma\tau\,h(s)\ge0\qquad(\sigma,\tau=\pm1).\tag{3}$$

**Acts on one cell.** Let cell 1 meet a fresh cell 2 on which $P$ is surely $b$, and ignore cell 2 afterwards. By B5, B6 and (D) cell 1 changes by an act $L_b$. In the same way a cell changes by an act $R_a$ if it is on side 2 and meets a fresh cell on which $X$ is surely $a$:
$$L_b:\ x\mapsto x,\ p\mapsto bp,\ y\mapsto\,?\ ;\qquad R_a:\ x\mapsto ax,\ p\mapsto p,\ y\mapsto\,?\tag{4}$$
Here "?" is some combination of $1,x,p,y$. By B4 these acts apply to a cell however it is linked, and since all cells are alike, every cell can undergo all of them. Put $F_0=1$, $F_1=L_+L_-$, $F_2=R_+R_-$, $F_3=F_1F_2$. Then $F_i$ does $x\mapsto x_ix$, $p\mapsto p_ip$, where $(x_i,p_i)$ runs through $(1,1),(1,-1),(-1,1),(-1,-1)$.

**Step 1 (sixteen sequences).** Let $w$ be the table after the contact on $(P_1,X_1)$, the start with both answers $+1$. By Lemma 0 $w(X_1X_2)=w(P_1P_2)=1$. Apply $F_i$ to cell 1 and $F_j$ to cell 2 and call the table $w_{ij}$. In it $X_1X_2$ is surely $x_ix_j$ and $P_1P_2$ is surely $p_ip_j$. After one more contact $X_2$ and $P_1$ are certain, so by (D)
$$h(w_{ij})=c_ic_j\quad\text{with}\quad c_i=x_ip_i,\qquad\text{hence}\qquad\sum_{i,j}c_ic_j\,h(w_{ij})=16.\tag{5}$$
Now look at one word $R_1R_2$. If $R_1$ is $I$, $X$ or $P$, then $w_{ij}(R_1R_2)$ depends on $i$ only through the factor $1$, $x_i$ or $p_i$, and $\sum_ic_i=\sum_ic_ix_i=\sum_ic_ip_i=0$. The same holds for $R_2$ and $j$. So in the sum (5) only the word $Y_1Y_2$ survives:
$$\sum_{i,j}\,h(Y_1Y_2)\;c_ic_j\,w_{ij}(Y_1Y_2)=16 .$$
$h(Y_1Y_2)$ is the average of $ab\,h(s)$ over the four starts $s=(Y_a,Y_b)$, so it is at most 1 in size, like $w_{ij}(Y_1Y_2)$. So each of the 16 terms is 1. **With $u:=h(Y_1Y_2)$ we get $u=\pm1$ and $w_{ij}(Y_1Y_2)=u\,c_ic_j$.** $\square$

**Step 2 (no tilt).** *If acts (4) turn a cell of B3 into one with $X$ surely $a$, $p=0$ and $y=t$, then $t=0$; the same with $X$ and $P$ exchanged.* Let $v=(a,0,t)$ be this cell and $v'=(a,0,0)$ the cell of B3. On each of the four independent pairs $v\otimes v$, $v\otimes v'$, $v'\otimes v$, $v'\otimes v'$ we have $s(X_1X_2)=1$ and $s(P_1P_2)=0$. So (3) with $\sigma=-1$ reads $-\tau h\ge0$ for both $\tau$, and $h=0$. As $h$ is linear, it also vanishes on $(v-v')\otimes(v-v')$. The only entry of this is $t^2$ at $Y_1Y_2$. So $ut^2=0$ and $t=0$. For a certain $P$, (3) with $\tau=-1$ does the same. $\square$

**Step 3 (flips are acts, and they reverse $Y$).** Let $L_b$ do $y\mapsto\alpha+\beta x+\gamma p+g_by$. It turns the cells of B3 with $X$ surely $a$ into $(a,0,\alpha+\beta a)$ and those with $P$ surely $a$ into $(0,ba,\alpha+\gamma a)$. By Step 2 $\alpha=\beta=\gamma=0$, so $L_b$ is $(x,p,y)\mapsto(x,bp,g_by)$. A cell with certain $Y$ shows $|g_b|\le1$. Now $F_1=L_+L_-$ multiplies $Y$ by $g_+g_-$, and Step 1 with $i=1$, $j=0$ gives $g_+g_-\,u=c_1c_0\,u=-u$. **So $g_+g_-=-1$, both are signs, and $g_b=eb$ with a sign $e$.** In the same way $R_a$ is $(x,p,y)\mapsto(ax,p,e'ay)$ with a sign $e'$. So the *flips*
$$F_1:(x,p,y)\mapsto(x,-p,-y),\qquad F_2:(x,p,y)\mapsto(-x,p,-y)$$
are acts. For the contact this means: on $(Y_a,P_b)$ new $Y_1$ is $e\,ab$, and by (D) new $Y_1P_2$ is $e\,a$; on $(X_a,Y_b)$ new $Y_2$ is $e'ab$ and new $X_1Y_2$ is $e'b$. By (D), too, new $X_1P_2$ is $ab$ on $(X_a,P_b)$. $\square$

**Step 4 (averaging over flips).** Let $\pi$ be the exchange of questions
$$X_2\leftrightarrow X_1X_2,\ P_1\leftrightarrow P_1P_2,\ Y_1\leftrightarrow Y_1P_2,\ Y_2\leftrightarrow X_1Y_2,\ Y_1X_2\leftrightarrow P_1Y_2,\ P_1X_2\leftrightarrow Y_1Y_2;\quad 1,X_1,P_2,X_1P_2\text{ fixed.}$$
The four flips $F_0,\dots,F_3$ of a cell multiply $1,X,P,Y$ by four different sign patterns. The 16 flips $g$ of two cells therefore multiply the 16 questions $R$ by signs $\chi_g(R)$, with different patterns for different questions, so $\sum_g\chi_g(R)\chi_g(R')=16\,\delta_{RR'}$. Each $\chi_g$ is multiplicative if one computes with letters as $XP=Y$, and $\pi$ respects this product: it is fixed by $X_1\mapsto X_1$, $X_2\mapsto X_1X_2$, $P_1\mapsto P_1P_2$, $P_2\mapsto P_2$. So for each $g$ there is a flip $g'$ with $\chi_{g'}(R)=\chi_g(\pi(R))$. Put
$$\bar C=\tfrac1{16}\sum_g g'\,C\,g ,\qquad \bar C(R,R')=C(R,R')\,\tfrac1{16}\sum_g\chi_g(\pi(R))\chi_g(R')=C(R,R')\,\delta_{R',\pi(R)} .\tag{6}$$
$\bar C$ is an average of allowed words; by (M) words containing it have no negative chances, and it still satisfies B5, B6. Its entries are $m(R)=C(R,\pi(R))$. By B5, B6, Lemma 0 ($W$ has no part in $X_2$) and Step 3: $m=1$ at $1,X_1,X_2,X_1X_2,P_1,P_2,P_1P_2,X_1P_2$; $m(Y_1)=m(Y_1P_2)=e$; $m(Y_2)=m(X_1Y_2)=e'$. For the last four apply $\bar C$ twice. On $(P_a,X_b)$, $P_1$ and $X_2$ return to the certain values $a,b$, so $P_1X_2$ returns to $ab$: $m(P_1X_2)\,m(Y_1Y_2)=1$. On $(Y_a,X_b)$, $Y_1$ returns to $e^2a=a$ and $X_2$ to $b$: $m(Y_1X_2)\,m(P_1Y_2)=1$. All $|m|\le1$ (they are averages up to sign), so $m(P_1X_2)=m(Y_1Y_2)=u$ and $m(Y_1X_2)=m(P_1Y_2)=:v$ are signs. Hence $\bar C^2=1$.

**Step 5 (nothing else is left).** Let $K=\bar C\,C$. Its diagonal is $m(R)\,m(\pi(R))=1$, so $K=1+N$ with zero diagonal in $N$. By the orthogonality of the $\chi_g$, $\frac1{16}\sum_g gKg=1$; without $g=1$ the average of the other 15 terms is $1-\frac1{15}N$. Both $K$ and this average are averages of allowed words, and so are their powers. Such matrices are uniformly bounded, because the 36 tables $(Q_a,Q'_b)$ span all of $\mathbb R^{16}$ and all averages lie in $[-1,1]$. So each eigenvalue $\lambda=\alpha+i\beta$ of $N$ satisfies
$$|1+\lambda|\le1\ \Rightarrow\ 2\alpha\le-|\lambda|^2,\qquad |1-\tfrac{\lambda}{15}|\le1\ \Rightarrow\ 2\alpha\ge\tfrac1{15}|\lambda|^2 .$$
Hence $\lambda=0$ and $N$ is nilpotent. If $N\neq0$, the powers $(1+N)^n$ grow without bound. So $N=0$, $\bar CC=1$, and $C=\bar C$ since $\bar C^2=1$. **Every question goes to one question up to sign**, with four open signs $e,e',u,v$, and the contact is its own reverse. In particular the two rows of Lemma 0 hold on all tables. $\square$

**Step 6 (the signs).** Three short sequences on three cells decide. In each, two questions become certain, so by (D) their product is fixed. All starts have answer $+1$; acts are written in order of time.

| Start | Acts | Certain afterwards | Product | Conclusion |
|---|---|---|---|---|
| $P_1,X_2,P_3$ | $C_{12},C_{13},C_{12}$ | $X_2=1,\ P_1=1$ | $P_1X_2=e$ | $e=1$ |
| $X_1,P_2,X_3$ | $C_{21},C_{31},C_{21}$ | $P_2=1,\ X_1=1$ | $X_1P_2=e'$ | $e'=1$ |
| $P_1,X_2,X_3$ | $C_{12},C_{13},C_{23}$ | $P_1P_2=1,\ X_3=1$ | $P_1P_2X_3=v$ | $v=1$ |

For example the first line: after $C_{12}$ we have $X_1X_2=1$, $P_1P_2=1$, $Y_1Y_2=u$, $P_3=1$. The contact $C_{13}$ keeps $X_1X_2$, gives $P_1P_2$ the old value of $P_1P_2P_3$, that is 1, and gives $Y_1Y_2$ the value $e$ times $Y_1Y_2P_3$, that is $eu$. The last $C_{12}$ makes $X_2=1$, $P_1=1$, $P_1X_2=u\cdot eu=e$. If a relation fails, a chance is negative: $-\frac12$ in lines 1 and 2, $-\frac14$ in line 3. So $e=e'=v=1$, which is (2). $\blacksquare$

**Proof of the corollary.** Start with $(Y_1,Y_1)$, both answers $+1$, and make $C_{12}$, $T$ on cell 1, $C_{12}$. After $C_{12}$ we have $Y_1P_2=1$, $X_1Y_2=1$, $P_1X_2=u$; after $T$: $Y_1P_2=\eta$, $P_1Y_2=1$, $X_1X_2=u$; at the end $Y_1=\eta$, $Y_1X_2=1$ and $X_2=u$. As $X_2$ is certain, $1=u\eta$ by (D). $\square$

### 4.4 Where the premises are used

| Premise | Used in | Without it |
|:----|:-------|:-------|
| B1 local tomography | $h$ is a combination of 16 entries: Steps 1, 2 | other rules, (a), (b) |
| B3 certain $Y$ | bounds in Steps 1, 3; Steps 4, 5 | (2) holds up to a scale of $Y$ (Addition 2) |
| B3 fresh, independent cells | finitely many in Steps 1-4 and 6, unlimited in Step 5 | not known |
| B4 alike cells, both sides | Steps 1, 2; Step 6, line 2 | other rules, (d) |
| B4 bystanders | (4), Steps 1, 6 | not known |
| B5, B6: each row | Lemma 0, (3), (4) | continuous families, (c) |
| three cells | (4), Step 6 | 16 rules, (e) |

(a) *Three free digits.* Each cell has independent digits $x,p,y$; the contact does $x_2\mapsto x_1x_2$, $p_1\mapsto p_1p_2$ and leaves $y_1,y_2$; a turn may exchange $x,p$ and keep or reverse $y$. Only B1 fails: new $P_1X_2$ is $x_1p_1x_2p_2$, which the table doesn't fix.

(b) *Quantum $X,P$ and a free digit $Y$.* A qubit with $X,P$ as in 4.2, and an ordinary digit $Y$ that contacts leave alone. Only B1 fails: new $P_1X_2$ is $-\sigma_y\otimes\sigma_y$, not one of the questions.

(c) *Each of the four rows is needed.* Follow the controlled-NOT gate by a rotation of one qubit through a fixed angle. If cell 1 is rotated around the $X$ axis, only the row for $P_1$ fails ($P_1\mapsto\cos\theta\,P_1P_2\pm\sin\theta\,Y_1P_2$); around the $P$ axis, only the row for $X_1$. On cell 2 the same rotations break only the row for $P_2$ or only that for $X_2$. B1-B4 hold for every angle, and these contacts can be undone. So the two rows $X_2\mapsto X_1X_2$, $P_1\mapsto P_1P_2$, which are all that Theorem A uses, don't give Theorem B.

(d) *Unlike cells.* Take two sorts of qubits and rename $Y$ as $-Y$ in the second sort. Contacts between the sorts then have $v=-1$, $u=+1$; within a sort the quantum rule holds. This is quantum mechanics renamed, but B4 fails. If only *one ordered pair* of cells ever meets, a contact needn't take a question to a question. An example (a turn that keeps $Y$ is allowed, too): B5, B6, $X_1X_2\mapsto X_2$, $P_1P_2\mapsto P_1$, $X_1P_2\mapsto X_1P_2$, $Y_2\mapsto-X_1Y_2$, $X_1Y_2\mapsto-Y_2$, and
$$\begin{aligned}
2Y_1&\mapsto P_1X_2+P_1Y_2-Y_1-Y_1P_2, & 2P_1X_2&\mapsto Y_1-Y_1X_2-Y_1P_2-Y_1Y_2,\\
2Y_1P_2&\mapsto-P_1X_2-P_1Y_2-Y_1-Y_1P_2, & 2P_1Y_2&\mapsto Y_1+Y_1X_2-Y_1P_2+Y_1Y_2,\\
2Y_1X_2&\mapsto-P_1X_2+P_1Y_2+Y_1X_2-Y_1Y_2, & 2Y_1Y_2&\mapsto-P_1X_2+P_1Y_2-Y_1X_2+Y_1Y_2 .
\end{aligned}$$
From the 36 definite pairs contact and turn reach 122 tables (the contact alone 54), none with a negative chance (complete enumeration, exact).

(e) *Two alike cells only.* Then all 16 choices of $e,e',u,v$ pass every sequence of contacts in both directions (complete enumeration: 56 tables for each). With a turn eight of the 32 choices of these signs and $\eta$ are left: $e=e'$, $u=\eta ev$.

The contacts in (a), (b), (c) and the renamed qubits in (d) can all be undone. So assuming that contacts can be undone would not make B1, B4 or any row of B5, B6 superfluous.

**Addition 1 (one direction per pair).** *It is enough that the cells are numbered by the integers and only the contacts $C_{ij}$ with $i<j$ exist.* In Steps 1 to 5 the pair itself uses one direction only. $L_b$ needs a fresh partner with a higher number, $R_a$ one with a lower number. Each step uses finitely many cells of the endless line, so both exist. In Step 6, lines 1 and 3 use $C_{12},C_{13},C_{23}$; line 2 uses contacts from cells 2 and 3 to cell 1, so number these cells such that cell 1 comes last. $\square$ What matters is that every cell can take either role. If each cell has only one role, example (d) shows other rules.

**Addition 2 (no certain $Y$; proof not included).** If B3 supplies only cells with certain $X$ and cells with certain $P$, the same two rules remain up to one common scale: $Y=\kappa Y^*$ with $0<\kappa\le1$, and $Y^*$ obeys (2). Every $\kappa$ occurs, for example if $Y$ is answered by a coin in some of the runs. The proof changes Steps 3 to 5; it is available separately.

**No finite test, no error bars.** Step 5 uses arbitrarily long sequences and unlimited fresh cells. The proof names no finite set of tests that is enough, and says nothing about contacts that obey B5 and B6 only approximately.

### 4.5 What removes the ordinary rule

**Condition G(r).** There is a cell with averages $x=p=r$, $y=0$, and any number of independent copies of it.

**Proposition.** *Under the ordinary rule, with a turn, G(r) is impossible for every $r>\frac12$. Under the quantum rule it is possible exactly for $r\le1/\sqrt2$.*

*Proof.* Ordinary rule: take three copies and the acts $C_{12},C_{23},T_1,C_{12},T_1,C_{13}$. In terms of the questions before,
$$X_2=Y_1Y_2,\quad X_3=Y_2Y_3,\quad X_1=X_1P_2P_3,\quad P_1=P_1P_2P_3,\quad Y_1=Y_1,$$
and products are formed with $XP=Y$ and no signs. $Y_1Y_2$, $Y_2Y_3$, $Y_1Y_3$ have average 0, so the answers $X_2=X_3=1$ have chance $\frac14$. Given them, new $X_1$ has the average $\langle X_1P_2P_3\rangle+\langle P_1X_2P_3\rangle+\langle X_1X_2X_3\rangle+\langle P_1P_2X_3\rangle=4r^3$, new $P_1$ likewise $4r^3$, and new $Y_1$ has 0. So three copies of strength $r$ give, with chance $\frac14$, one of strength $r'=4r^3$, that is $2r'=(2r)^3$. After $k$ rounds with $3^k$ copies $2r_k=(2r)^{3^k}$. If $2r>1$, some $r_k$ exceeds 1, and the chance of all the answers together with $X=-1$ is negative.

Quantum rule: for $r\le1/\sqrt2$ the cell is a qubit state. For the converse take two copies and one contact; the chance of $X_2=P_1=-1$ is $\frac14(1-x^2-p^2-y^2)=\frac14(1-2r^2)$ by (3) and (2); no turn is needed. $\square$

**Does G(r) already say "not ordinary"? Yes, in substance.** Definite digits with $Y=XP$ obey $x+p\le1+y$ for every mixture, since $(1-x)(1-p)\ge0$. So a cell with $r>\frac12$, $y=0$ is by definition not a mixture of definite digits, and $\frac12$ is the exact border. G(r) selects the quantum rule from the two; it doesn't explain the sign $u=-1$.

**Is one such cell enough? Not beside the cells of B3.** *Under the ordinary rule a single independent cell with any averages $|x|,|p|,|y|\le1$, next to any number of cells from B3 and their mixtures, never gives a negative chance.* Proof: call two words *compatible* if the number of cells on which they have different letters, both not $I$, is even. Turn and contact take words to words without signs, respect the product $XP=Y$ and compatibility. So the questions of (1), traced back to the start, form a group $V$ of mutually compatible words. A word $R_1R'$ of $V$ contributes only if every letter of $R'$ is $I$ or the certain question of its cell. Two such words are compatible on the other cells, hence also on cell 1. So on cell 1 only $I$ and one letter $Q$ occur. The sum in (1) is therefore 0 or a positive number times $1\pm\langle Q\rangle\ge0$. $\square$ In contrast, one cell is enough beside a partner with $x=p=y=1$, a cell with definite digits: after one contact (3) gives $X_2=P_1=-1$ the chance $\frac14(1-2r)$. Such a partner isn't among the cells of B3.

### 4.6 Scope, and what is checked by machine

Theorem B fixes the *contact*, and the turn if there is one. Other acts, the state space of a cell and questions between $X$ and $P$ aren't treated, so it doesn't yield quantum mechanics.

| Statement | Status |
|----------------------------------------------------|----------------|
| Theorem B: a real $16\times16$ matrix fulfils the premises *if and only if* it is one of the two matrices (2), for any number of cells | Lean, `Classify.exactly_two_iff` in `Full.lean` |
| The corollary on the turn, for real $\eta$, in both directions | Lean, `Classify.turn_iff` |
| Additions 1, 2; the counterexamples (a)-(c); 4.5 | paper |
| The rule for one ordered pair in (d); the counts in (e) | complete enumeration by program |

*What the Lean statement says.* A state of $n$ cells is a real function on the $4^n$ product questions. The states are those that arise from cells of B3 by contacts between any two different cells, for every $n$. The premise is that no chance is negative when *two* questions are put to two different cells; larger joint questions aren't needed. The Lean proof uses no other act, no mixture and no undoing. That tables describe the states completely (local tomography) and that one matrix acts on two cells whatever they are linked with are built into the definitions. They are physical premises, not results.

## 5. Relation to known results

**Theorem A.** Section 3.7 states what is known: the inequality is Uffink's [1]; the argument with two copies is Cabello's [4]; Banik, Gazi, Ghosh and Kar [17] have the bound of Corollary 2 for equal strengths; information causality gives $2\sqrt2$ [2] and is reported to give the quadratic inequality [3]. Two further papers are close. Yan [5] combines an experiment with an independent one on the complementary graph; the joint events are assumed there, too. Skrzypczyk, Brunner and Popescu [6] postulate a joint measurement on two boxes, a "coupler"; the quantum bound appears as the border above which two boxes can swap non-locality. We regard Theorem A as a *reformulation of a known argument*, not as a new result.

**Theorem B.**

- *Coecke, Edwards and Spekkens* [7] come closest. In categories with three alike, mutually unbiased two-valued observables on a system with six states, the correlations of three-party states "can take only two forms", belonging to the two groups with four elements; simple quantum mechanics and Spekkens' toy theory are the examples. Theorem B has the same pair of survivors. The premises differ: they assume copying structures for every observable, a composition with adjoints, and that every state is one of six. We assume positivity for product questions, local tomography and one linear interaction with four prescribed rows, and we classify the interaction. We haven't found a proof of either theorem from the other.
- *The sign* that separates the two rules is known: for a maximally correlated pair the number of anti-correlations in $X,P,Y$ is odd for qubits and even for Spekkens' toy theory [8]. Höhn [9] meets the same alternative between products of correlation questions in his reconstruction from rules about information.
- *Continuous interactions.* De la Torre, Masanes, Short and Müller [10] get quantum theory from local tomography, ball-shaped systems that are locally like qubits, and one continuous reversible interaction. They remark that their method "does not easily generalise to … discrete transformations". Krumm and Müller [11] and Masanes, Müller, Augusiak and Pérez-García [12] also assume connected groups of transformations. Theorem B assumes no continuity, but it assumes reciprocity and doesn't yield the state space.
- *Two solutions with opposite sign* also occur in Dakić and Brukner [13]: quantum theory and its mirror image, which fails for three systems. That is another pair than ours: our second rule is the classical one.
- *Discrete interactions* are part of a listed open problem [16]: which locally tomographic theories have reversible interactions? It names two discrete examples, classical bits and stabilizer states, both with the controlled-NOT gate. These are our two survivors. The problem is wider than Theorem B: it doesn't prescribe rows of the interaction. For box-like systems with the largest composite state spaces only trivial reversible interactions exist [14, 15].

**How far we read.** Full texts: [1, 4–7, 10, 16, 17]. In part: [2, 8, 9, 11–15]. [3] is known to us from its abstract. The search was made by AI participants in less than an hour. It can't show that the results are new.

## 6. What remains open

1. **The frame of Theorem B.** Why should separate questions fix the state, and why should a system have three alike questions? Theorem B fails without local tomography, with explicit competitors.
2. **Why reciprocity?** A one-way interaction can be reversible as well.
3. **Which survivor?** Condition G(r) selects the quantum rule, but it is close to saying "not classical".
4. **Robustness of Theorem B.** Its rows are exact, and the proof uses arbitrarily long sequences.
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

[17] M. Banik, M. R. Gazi, S. Ghosh, G. Kar, *Degree of complementarity determines the nonlocality in quantum mechanics*, [1206.6054](https://arxiv.org/abs/1206.6054).
