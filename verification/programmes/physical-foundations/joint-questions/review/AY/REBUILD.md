# Rebuild (AY), written before opening A1

Words: u_b = (x_b, z_b) = (c(X,b), c(Z,b)). 'Even string': word of X and Z of length n with an even number of Z.

**Exact form of the premise.** All even strings are read in one run, giving signs R_s. The far side picks b_1..b_n (they may differ from copy to copy) and multiplies its answers: B. Premise: E[R_s B] = product of c(s_i,b_i); the law of the R's doesn't depend on the b's. Then, drawing B afterwards given R, the n-copy table restricted to even strings is a table of *ordinary shared instructions*. Conversely, any such table gives a joint law. So the premise for n copies says exactly:
P_n = { c : the even rows of c⊗…⊗c have an ordinary (local) model }.

**(T1) Passing for every n implies quantum. Proof.** Let W be any weights on (near, far), w = ΣWc, q the quantum maximum (unit vectors) of W, w' = the same sum with the sign of the Z row reversed. Sum W⊗…⊗W times the n-fold table over even strings only: this is (wⁿ + w'ⁿ)/2. Local tables are quantum, leaving rows out can't raise a quantum maximum, and the quantum maximum of a tensor power of an XOR game is qⁿ (Cleve, Slofstra, Unger, Upadhyay). For even n: wⁿ ≤ 2qⁿ, so **w ≤ 2^{1/n} q**. All n give w ≤ q for every W; the quantum set is closed and convex, so c is in it. ∎
For CHSH n = 2 already gives S² + S'² ≤ 8. 

**Converse is false.** Quantum theory meets the premise if X ⊥ Z near by (two even strings differ at an even number of places, so they commute). If X·Z = t with 0<|t|<1, XX and ZZ don't commute: commutator proportional to t√(1-t²)(Y1+1Y).
It isn't only that operators fail. For two copies the premise is exactly
max|xx'+zz'| + max|xx'-zz'| ≤ 2 (maxima over far pairs).
For a full circle of far vectors at near angle t it reads 1+|t|+√(1-t²) ≤ 2: false for every 0<|t|<1.
Exact quantum table failing n = 2: t=3/5, u_0=(4/5,24/25), u_1=(1,3/5): 0.64+0.9216+0.64 = 2.2016 > 2. So the theorem is one way. What passes: all tables in the unit disc (right angle) and all ordinary tables. Some genuinely quantum tables don't.

**(T2) Two copies don't suffice.** u_0=(1,1/2), u_1=(-9/20,3/5). max|sum|=5/4, max|difference|=3/4, total exactly 2: passes. Quantum needs t=1/2 (because x_0=1) and (x_1 - t z_1)² ≤ (1-t²)(1-z_1²): 0.5625 ≤ 0.48 is false. Its CHSH value is only 2.55.

**(T3)** For n pairs, any dependence, averages over pairs: p_i = 2·(sign)·X_i·B_i has mean x0+x1 and square 4, likewise q_i for z0-z1. For i≠j, E p_i p_j + E q_i q_j ≤ 4 from the comparison reading. S² ≤ 2[(mean p)²+(mean q)²] ≤ 2[8/n + 4(1-1/n)] = 8+8/n. With n=2g: **8+4/g**. So 8+16/g holds (not sharp), if the comparison matches the *joint* averages of the single answers on both pairs, for each i≠j (or on average).

**(T4)** S=4 can remain. Let near halves that belong to a link be treated by the comparison device as giving random signs; local averages of single answers are 0, comparisons 0=0·0. Locally prepared product states may be quantum bits with right comparisons. Extension to far answers: when the near state *conditioned on a far choice and answer* counts as one of the preparations for which the rule holds, and the device acts on mixtures as the mixture. Then E[XX β β'] = Σ p p' β β' x x' is the product. So the needed physical sentence is 'remote conditioning is a preparation like any other'. For S=4 the conditioned states are the four corners of the square; no mixture-respecting device can read XX, ZZ correctly on them (corners (1,1),(−1,−1) mix to the centre with XX·ZZ=+1 against (1,1); corners (1,−1),(−1,1) mix to the same centre with −1).
