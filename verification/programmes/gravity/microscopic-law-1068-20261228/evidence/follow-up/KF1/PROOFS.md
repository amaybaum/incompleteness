# KF1: own proofs (one author, not checked by anyone else)
Class K as in F1: cell = 2d slots; slot a holds a whole number n_a, value n with weight g(n) (= number of labels), slots independent; T one-to-one on the cell's states, keeps E = sum n_a and every P_i = n_i - n_-i; then streaming. A_i = n_i + n_-i, q_i = dA_i - E, eta = avg|q+q'|^2 / (2 avg|q|^2), q' = q after T. m2 = variance of one number, R = largest minus smallest value. avg|q|^2 = 2d^2(d-1) m2.

## 1. F1's Theorem 3, reworked: correct
Centre the numbers (q unchanged, E shifted). T permutes each sector (E,P), so avg|q+q'|^2 >= 4 avg|qbar|^2. Test function phi = E P_1^2 depends on the sector only.
avg(phi Q_1), Q_1 = A_1 - E/d: = (1-1/d)[avg A_1^2P_1^2 - 4m2^2] = 2(1-1/d)(m4 - 3m2^2). avg phi^2 = 2m6 - 2m4m2 + 2(d-1)m2(2m4 + 6m2^2). avg Q_1^2 = 2(1-1/d)m2. Cauchy-Schwarz gives F1's Lemma 3b. For m consecutive values m4/m2^2 <= 9/5, |m4-3m2^2| >= 1.2 m2^2, m6/m2^3 <= 27/7 (as -12m^2+28 < 0). d=2: 2.88/26.9 = 0.107. d=3: 3.84/46.1 = 0.083.
Untouched by: offset, half-integers, any common step (q ignores shifts, eta ignores scale), d even/odd, q prime/composite, parity rules, any table, equal label numbers.
**Used and necessary:** (a) equally spaced values, each with the same weight; (b) slots independent; exactly 2d slots, no rest particle; (c) E and all P_i kept in every single cell at every tick; (d) collision inside one cell. Second-order laws (posit xiii) are not in K.

## 2. Counterexample to the wider wording
"Every value counts equally" alone is not enough; equal SPACING is used. Choose a symmetric set V of whole numbers in which n is present with probability exp(-n^2/2s^2), every value counted ONCE, no labels. Exact optimum over all tables in d = 2 (opposite sorting per sector; exp. sheets 1, 2): s = 64: 0.24, 0.13, 0.13; s = 256 (about 650 values): 0.053, 0.065, 0.054, below 0.107. (P-pairs sampled: 1500 and 250.) Consecutive control: 0.430, 0.408, 0.402. For s <= 32 the same sets gave 0.24 to 1.09, and a regular (non-random) choice up to 1.55: my first prediction failed there.
Such a letter set is just Z/q with another reading of the letters as numbers. So the bell shape can sit in the reading. Last round's gas does it by labels: g(n) ~ exp(-n^2/2s^2), all STATES counted equally, values not. It breaks hypothesis (a), and nothing else.

## 3. New: a much stronger price for whole numbers, any weights
**Theorem.** d = 2 or 3, class K, any weights g on whole numbers, not all weight on one value. Then for every table eta >= c_d/R^2; for d = 3, c = 0.009.
*Proof.* p = a prime dividing d. Build x0 by choosing at each level j the likeliest residue mod p^j given the earlier ones; for large j it is one value. Put n -> n - x0 (q unchanged). e(j) = Prob(p^j does not divide n), non-decreasing, e(0) = 0, e = e(infinity) > 0. "Perfect" means q' = -q, i.e. d(A_i + A'_i) = 2E for all i.
(i) *One stray.* Fix J. Suppose modulo p^J exactly one slot is non-zero, value v, say slot +1. If the result is perfect, at least three slots are non-zero mod p^J afterwards. Axis i >= 2: A_i = 0, so for p odd dA'_i = 2v, for d even (d/2)A'_i = v, mod p^J; hence A'_i != 0. Axis 1: P_1 = v kept. If n'_-1 = 0 then A'_1 = v; if n'_1 = 0 then A'_1 = -v. Inserting gives 2(d-1)v = 0, resp. 2v = 0 (p odd); (d-1)v = 0, resp. v = 0 (d even): impossible, as p doesn't divide d-1. So both are non-zero: at least 2+(d-1) >= 3. T preserves the count and slots have the same law afterwards, so
 Prob(not perfect) >= 2d e(J)(1-e(J))^(2d-1) - C(2d,3) e(J)^3.
(ii) *No stray mod p^(J-1).* Divide by p^(J-1). If all slots before AND after are divisible, perfection forces p | E/p^(J-1) (p odd: from d(A+A') = 2E; p = 2: A_i = P_i = A'_i mod 2, so E = (d/2)(A_i+A'_i) is even). The likeliest value of a sum of independent residues is no likelier than the likeliest value of one of them. With theta >= e(J-1):
 Prob(not perfect) >= (1-theta)^(2d-1)(e(J)-theta) - 2d theta.
(iii) d = 3. If e <= 0.2 use (i) at the end of the chain: Prob >= 1.16 e, and m2 <= R^2 e. Otherwise take the first J with e(J) >= 0.015: if e(J) <= 0.2, (i) gives >= 0.083; if not, (ii) gives >= 0.0815.
(iv) If not perfect, q+q' is a non-zero vector of whole numbers with sum 0, so |q+q'|^2 >= 2. eta >= Prob/(36 m2) >= min(0.032/R^2, 0.0815/(9R^2)). d = 2 the same with other constants. QED
Consequences (heuristic link nu = eta/(d(2-eta)), as in F1): the target needs R of about 1.5e12 sqrt(a), a = cell size in Planck lengths. For CONSECUTIVE values: at least about 41 digits per number, not 10. (Sparse value sets: the bound is on the range, not on the number of values.)

## 4. Cell size
Needed nu = 6.5e-28/a (k grows like a, ticks fall like 1/a): confirmed. With sigma = ln(states per slot), a = sqrt(6 sigma):
| Recipe | digits/number | sigma | a |
|---|---|---|---|
| Section 3, necessary (consecutive values) | 42 | 29 | 13 |
| Fewer letters: eta ~ 10..40/(number of letters), from my d = 2 runs, extrapolated | 95-97 | 66 | 20 |
| F1 (last round's recipe) | 141 | 98 | 24.2 |
F1's own proved bound (Theorem 4) alone would give only a = 6.5. sigma = ln(states) is F1's assumption. GR 3.1/4 has only sigma <= ln q, "bounds it from below only by sigma > 0"; H-count fixes the energy-dependent part of the entropy only, "up to an energy-independent constant".

## 5. Coin construction
b = parity of 2d travelling bits is kept by T' and by the cube group; T' is its own inverse; Prob(b = 1) = 1/2 independently of the numbers, so eta' = (1/2)2 + (1/2)eta. T-invariance: with R = exchange of opposite slots, RSR = S^-1, RT = TR; the same for T'. Correct. It proves: no list of properties that survives adding travelling labels implies small eta. It doesn't prove "no symmetry protects": symmetries of the whole law, symmetries acting on labels, and bans on added labels are outside; and eta' >= 1 is a one-tick statement.
eta is not the loss: in this very class the loss along the diagonals is exactly zero for EVERY table, whatever eta (K3 section 4a).
