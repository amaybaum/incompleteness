# Theorem A: a reciprocal contact bounds the correlations of two alike links

## A.1 Setting and premises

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

## A.2 Two lemmas

**Lemma 1 (linked cells).** Let $\beta=\pm1$ be any function of Bob's answers. Then
$$\langle X_2\,\beta\rangle_{\rm after}=\langle X_1X_2\,\beta\rangle_{\rm before},\qquad \langle P_1\,\beta\rangle_{\rm after}=\langle P_1P_2\,\beta\rangle_{\rm before}.$$

*Proof.* By A5 we may let Bob ask first. Sort the runs by $\beta$. A sort with chance $w_\beta>0$ is a state of Alice's pair (A1), and $C$ acts on it as on any other state (A5). So A4 gives $\langle X_2\rangle_{\beta,\rm after}=\langle X_1X_2\rangle_{\beta,\rm before}$. Multiply by $\beta w_\beta$ and add over $\beta$. The second row is the same. $\square$

*Where this can fail.* It isn't enough that A4 holds for the average over all runs. Example: let an act give each of Alice's cells a new answer, drawn separately and without regard to Bob, with averages $\langle X_1\rangle$, $\langle X_1X_2\rangle$, $\langle P_1P_2\rangle$, $\langle P_2\rangle$ for $X_1,X_2,P_1,P_2$. Both rows hold for the pair taken by itself, there is no signal and no negative chance, but every link is cut. Such an act treats a mixture of runs differently from its parts: applied to each sort of run it would keep the products with $\beta$. A5 together with the second half of A1 excludes it. These two premises therefore carry weight; they say how a contact acts on *parts of larger systems*.

**Lemma 2 (joint agreement).** Let Bob ask $b_t$ on $B_1$ and $b_{t'}$ on $B_2$ and let $\beta$ be the product of his answers. After $C$ Alice asks $X$ on $A_2$ (answer $a$) and $P$ on $A_1$ (answer $b$). Then $a,b,\beta$ have a joint table with non-negative chances, the table of $(a,b)$ doesn't depend on $t,t'$, and
$$\langle a\beta\rangle=e_{0t}\,e'_{0t'},\qquad \langle b\beta\rangle=e_{1t}\,e'_{1t'}.$$

*Proof.* The two questions sit on two different cells, so A1 gives the joint table; A6 gives the second claim. By Lemma 1, $\langle a\beta\rangle$ is the average of $(X_1\,b_t^{(1)})(X_2\,b_{t'}^{(2)})$ before the contact, which is $e_{0t}e'_{0t'}$ by A3. The same with $P$. $\square$

Before the contact, "do the two $X$ agree?" and "do the two $P$ agree?" need two different questions on each cell. The contact moves the two agreements to two different cells. This is its only use.

## A.3 The bound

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

## A.4 Ceiling, attainment, and exceeding 2

1. **Ceiling.** Theorem A says $S\le2\sqrt2$. It says no more.
2. **Exceeding 2** isn't implied. Give each cell two ordinary digits $x,p=\pm1$, let $C$ be $x_2\to x_1x_2$, $p_1\to p_1p_2$ and let a link be any shared randomness. All premises hold and $S\le2$.
3. **Attainment** isn't implied either. Quantum mechanics fulfils the premises with $X=\sigma_z$, $P=\sigma_x$ and the controlled-not as $C$. For a maximally entangled pair, with Bob's questions halfway between $X$ and $P$, $e=(1,1,1,-1)/\sqrt2$. Then $u=v=\sqrt2$ and all inequalities of the proof are equalities.

The theorem bounds only $S$ with $X$ and $P$ on Alice's side; for other pairs of questions a contact with the same two rows is needed for them.

## A.5 What happens without each premise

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

**(d) Signal.** Ordinary digits as in A.4, but Bob's choice $b_t$ sets Alice's cell to $x=1$, $p=(-1)^t$, and he always finds $+1$. Then $e=(1,1,1,-1)$. A1–A4 hold for every choice of Bob; Alice's $P$ shows his choice. (A5 holds here only if Bob chooses first.)

**(e) Negative chances.** Two strong links as in (b). After $C$, for $(a,b,\beta)$ and Bob's choice $(0,0)$: $\langle a\beta\rangle=\langle b\beta\rangle=1$ and $\langle ab\rangle=0$. The chance of $a=b=-\beta=1$ is $(1-1-1)/8=-1/8$.

*Not known:* how far A3 can be weakened with the bound kept.

## A.6 What the premise costs, and what is known

**The cost.** A4 is a strong premise. It says that the two agreements can be learned together. In quantum mechanics this is the fact that $\sigma_z\otimes\sigma_z$ and $\sigma_x\otimes\sigma_x$ commute although $\sigma_z,\sigma_x$ don't. It isn't special to quantum mechanics: two ordinary digits per cell have it. On $x$ the contact is then the usual controlled-not, on $p$ the controlled-not with the roles exchanged. But whoever assumes A4 for cells that are parts of links has assumed the step that makes the bound possible. The theorem doesn't explain why nature should have such contacts.

**Known.** The idea of taking two copies of a link, asking joint questions about them and obtaining $2\sqrt2$ is in the literature (Cabello, arXiv:1406.5656, and related work). The quadratic inequality of Theorem A is, as far as we remember, Uffink's inequality (2002), and it is known to follow from information causality (Pawłowski et al. 2009). That a bound on $S$ follows when two of Alice's questions, or noisy versions of them, can be asked together is also known (Wolf, Perez-Garcia and Fernandez 2009); Corollary 2 is of this kind. *These references are quoted from memory and must be compared line by line.*

**Possibly new,** subject to that comparison: that the joint agreement question needn't be postulated but follows from a two-row property of a *contact*, with neither a sign rule nor local tomography nor a third question; and the form $|SS'|\le8$ with a joint question on one side only. The inequality and the value $2\sqrt2$ aren't new.
