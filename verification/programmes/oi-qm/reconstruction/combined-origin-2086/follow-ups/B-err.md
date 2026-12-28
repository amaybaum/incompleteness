# How good can decisions be with finitely many states?
**Answers.** (i) With S sharp states some statistic is wrong by at least **ε ≥ ¾·16^{−S}**, whatever the shape of K; by **ε ≥ 1/(12S)** if a cell has three numbers and all directions are tested. (ii) About 2·log₂ of a power of S decisions per prepared cell are enough. (iii) One decision and three cells exclude the six toy states; quantum bits need visibility above **3/5**. Paper proofs, unread by others; `err.py` (0.3 s) searches the tests.

ε bounds the error of every chance, given the filters' success. The target is the quantum table.

## 1. Any shape: a direct inequality
**E1.** *Let N states x₁…x_N and questions q₁…q_N of one cell have chances t_ij = q_j(x_i), ideally t_ii = 0 and t_ij ≥ s for i ≠ j. If K has S sharp states and N > C(S,⌊S/2⌋), then*
> **ε ≥ (√(1+s) − 1)².**

*Proof.* Write x_i = Σ_k p_i(k) v_k with sharp v_k. Let A_i be the set of k with q_i(v_k) ≤ √ε. As t_ii ≤ ε, x_i has weight at most √ε outside A_i. If A_i ⊂ A_j with i ≠ j, then s − ε ≤ t_ij ≤ √ε + √ε, so (1+√ε)² ≥ 1+s. Otherwise no A_i contains another, and N ≤ C(S,⌊S/2⌋) (Sperner). ∎

*If a cell has m numbers*, each A_i is cut from S points by a half-space. So N > H suffices, where H is the smaller of C(S,⌊S/2⌋) and 2Σ_{j≤m} C(S−1,j). For m = 3 that grows like S³/3.

**With decisions.** F2's circuit with h cells gives the states u_k ∝ (2^h−k, k), k = 0…2^h, each with chance at least ½. Two of them differ by sin² ≥ 4^{−h}: the determinant is at least 2^h, each length² at most 4^h. For question j take a second such cell, turned to the opposite of u_j, and read both jointly (toy reading, "same" pair): chance ½sin². So s = ½·4^{−h} and N = 2^h+1. Take h = ⌈log₂H⌉ ≤ S−1. Then
> **ε ≥ (√(1+½·4^{−h}) − 1)² ≥ ¾·16^{−S}**, and ε ≥ 1/(320 H⁴).

**(ii)** So about 2h = 2⌈log₂H⌉ decisions per prepared cell exclude S sharp states: at most about 2S; for a cell with three numbers about 6·log₂S. The errors must stay below the bound.

## 2. Known number of numbers: the right power
**E2.** *Let K have m numbers. For all directions u, v of R^m let there be states x_u and questions with chance (1−u·v)/2 of "no", up to ε. Then*
> m = 3: **ε ≥ 1/(12S)**; m = 2: **ε ≥ (1−cos(π/S))/18.4** (S ≥ 3).

*Proof.* Let g_v = 1 − 2q_v, so |g_v| ≤ 1 and g_v(x_u) = u·v ± 2ε. Suppose ε ≤ 1/(8m); otherwise the claim holds.
1. Take y_i = g_{e_i} as coordinates. Then |y(x_u) − u| ≤ 2ε√m, and g_v = α+c·y.
2. The states x_{±e_j} give |c−v| ≤ (4/3)(2√m+2m)ε and |α| ≤ 2ε(1+|c|√m).
3. For a sharp state at y take v = y/|y|: 1 ≥ g_v ≥ |y|(1−|c−v|) − |α|.
4. S caps of angle φ can't cover the sphere if 1−cosφ < 2/S, nor the circle if φ < π/S. So for some u every sharp state has u·y ≤ |y|cosφ. But u·y(x_u) ≥ 1−2ε√m.
5. Together 1−cosφ ≤ 18.4ε (m = 2) or 23.4ε (m = 3). ∎

**How small can ε be?** S well-spread points of the sphere as sharp states, with the usual questions: ε ≤ 4/S. A regular S-corner: ε ≤ (1−cos(π/S))/2 ≈ 2.5/S². So both powers are right **for one-cell tables**. Whether such worlds have decisions equally good is open. So is the true rate without fixed m.

## 3. The smallest test
Cells 1 and 2 in n, recorder in r. One decision: cell 2 decides whether 1 is recorded. Keep runs where cell 2 answers n and the recorder answers "yes" to the third question y (chance 3/8). Then cell 1 has

||n|y or y′|a|sum|
|---|---|---|---|---|
|quantum chance|5/6|5/6|2/3|**7/3**|
|six toy states, at most||||**2**|

*Exact:* cell 1 is (2, 1∓i)/√6, with means (2/3, ±2/3, 1/3). Any mixture of toy states has sum of |means| ≤ 1.
- **Toy error:** some chance is wrong by at least **1/9**.
- **Threshold:** means shortened by a factor above **3/5**. For white noise on all three cells: above **1/2**, as the kept share of noise is 1/4.
- *Two questions only* (recorder asked r): chances 9/10 and 4/5 against at most 3/2; threshold 5/7; toy error 1/10.
- *Best of its kind:* over all toy starts of three cells and toy readings of the other two, nothing beats 5/3 or 1/2 (search in floating point). Without a decision: never above 1. A decision about a record needs three cells.

## 4. Objections
- Any directly prepared tilted state excludes the toy cell too. The test shows that *toy steps plus one decision* do.
- It excludes this octahedron, not every cell with six sharp states. For that use E1 or E2.
- E1's readings assume that the second cell is prepared independently.
- E1 and E2 use the quantum table as target, not only hypotheses 1 to 4 of Theorem D.
