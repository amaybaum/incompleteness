# Check of B3.md, sections B.1 to B.5
**Verdict: no error found; Theorem B holds with four rows, without turn and without undoing.** Everything below was recalculated by hand; [C] = also by my own exact program (c.py). Two premises can be weakened further (last section).

| Part | Verdict | My calculation |
|---|---|---|
| Lemma 0 | right | The row minus $X_2$ vanishes on $(X_{\pm1},\cdot)$, which span $\{1,X\}\otimes$ all, so only words with $P,Y$ on cell 1 remain. $\lvert b+ca+c'ab\rvert\le1$ for four signs gives $c=\pm c'$, hence 0. Mirror image: words with $X,Y$ on cell 2, starts $(P_a,X_b),(P_a,Y_b)$ |
| Acts (4) on linked cells | right | Cell 2 is fresh and has only $1$ and $P=b$, so each word $R_1R_{\rm rest}$ changes by a fixed $4\times4$ matrix on $R_1$. This needs B4 for linked cells |
| Step 1 | right | $F_i$ has exact rows for $x,p$, no constants. $\sum c_i=\sum c_ix_i=\sum c_ip_i=0$, so both letters must be $Y$. 16 terms of size $\le1$ add up to 16. [C] for both rules |
| Step 2 | right | On all four pairs $X_1X_2=a^2=1$, $P_1P_2=0$, so $h=0$. $v-v'$ has no constant and only $Y=t$. Bilinearity is enough, no mixtures needed |
| Step 3 | right | $X_a\mapsto(a,0,\alpha+\beta a)$, $P_a\mapsto(0,ba,\alpha+\gamma a)$. $g_+g_-u=c_1c_0u=-u$. The entries needed later follow |
| Step 4 | right | $\pi$ respects the letter product (all 16 words). $C(X_1X_2,X_2)=1$ since $W$ has no $X_2$; $C(P_1P_2,P_1)=1$ likewise. $\bar C$ and its powers are averages of finite words. Applied twice: both products of $m$ are 1 |
| Step 5 | right | $K(R,R)=m(R)m(\pi R)=1$; the other 15 average to $(16-K)/15$; both eigenvalue inequalities right; $C=\bar C^{-1}=\bar C$ |
| Step 6 | right | All three lines traced by hand, line 2 with control 2, 3 and target 1. Sizes $-\frac12,-\frac12,-\frac14$ right |
| Corollary, B.5 | right | $\eta=u$ recalculated. $r'=4r^3$ with chance ¼ [C, $r=3/5$ and ½]. The proof for a single cell beside B3 is right |
| (a), (b) | obey all but B1 | In (a) $h=x_1p_1x_2p_2$, in (b) $-\sigma_y\otimes\sigma_y$: neither is in the table |
| (c) | right | New $X_2$ and new $P_1$ are untouched by a rotation of the *other* cell; each case breaks exactly one row |
| (d) | right, one sentence unclear | 122 tables are reached **with the turn**; with the contact alone 54 [C]. Say so |
| (e) | right | 56 tables for each of 16 rules; with the turn 8 are left, $e=e'$, $u=\eta ev$ [C] |

**Hidden or badly placed.** (1) The table in B.4 names unlimited copies only for Step 5. Steps 1 to 4 use fresh cells too, but finitely many. (2) (M) is used for averages of words only, never for limits. (3) B2 is needed for up to three or four cells at a time in Steps 1 to 4, for any number only through linked cells.

## Two premises that can go
**1. The state with a certain $Y$ isn't needed (PROVED on paper; checked by nobody else).** *With only the four states $X_{\pm1}$, $P_{\pm1}$ in B3, the theorem holds up to one scale: $Y=\kappa Y^*$ with $0<\kappa\le1$, and $Y^*$ obeys (2).* Changes in the proof:
- *Lemma 0* on $(P_a,X_b)$ is enough for Step 1. Step 1 gives $h(Y_1Y_2)\ne0$ and some $w_{ij}(Y_1Y_2)\neq0$. Step 2 needs only that.
- *Step 3:* $L_b=(x,bp,g_by)$ as before. $|g_b|>1$ would let $w_{ij}(Y_1Y_2)$ grow under $L_b^{2n}$. If $|g_b|<1$, $L_b^{2n}$ erases $Y_1$ from $w$ and keeps $x,p$; the sum of Step 1 would then be 0 instead of 16. So $g_b=\pm1$. If $g_+=g_-$, $F_1$ keeps $Y$ and $\sum_ic_iF_i$ has no $Y$ part: again 0. So $g_+g_-=-1$.
- *Step 4:* the entries for $Y_1,Y_1P_2,Y_2,X_1Y_2$ are read off from $L_b,R_a$ and (D). $C(X_1X_2,X_2)=C(P_1P_2,P_1)=1$ hold because $W$ and its mirror image can't contain these words; more of $W$ isn't needed. Applying $\bar C$ twice to a linked cell beside $X_b$ gives $m(Y_1X_2)m(P_1Y_2)=1$. Both are $\le1$ in size: $\bar C$ takes $P_1Y_2Y_3$ to $Y_1X_2Y_3$, and both have the same upper limit over all tables. $m(P_1X_2)m(Y_1Y_2)=1$ with $|m(Y_1Y_2)|=:\kappa^2\le1$.
- *Step 5:* the tables $w\otimes w$ (cells 1, 2 linked with 3, 4) span all 16 words, so powers stay bounded. *Step 6* uses only $X$ and $P$ starts and the product $m(P_1X_2)m(Y_1Y_2)=1$. [C: with $X,P$ starts exactly the two rules survive on three cells, whether $Y$ is asked dull ($\kappa=0.3$) or not at all.]
- $\kappa<1$ does occur (rename $Y$). The corollary for the turn isn't covered by this. In B.4 "not known" becomes "a scale of $Y$ stays free".

**2. No pair must meet in both directions (PROVED; Step 6 also [C]).** Put the cells on a line without ends and allow $C_{ij}$ only for $i<j$. Every cell still has fresh partners on both sides, Steps 1 to 5 use one direction for the pair itself, and line 2 of the table in Step 6 works with cells ordered 2, 3, 1. **What matters is that every cell can take either role, not that a pair can meet both ways.** If a cell has only one role, (d) shows other rules.

**Rows:** I found no way to weaken a row; (c) shows that none can be dropped. Open: only one $P$ or $X$ sign as start, fewer copies, bystanders.
