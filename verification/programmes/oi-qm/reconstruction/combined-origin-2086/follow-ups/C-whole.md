# What must the whole contain?

**First answer.** (1) For every group of n cells, later answers must depend on at least about **0.19·2^n bits** about how the group was prepared, though only n bits can be read. No fixed content per cell suffices, Bell argument aside. (2) As many outside coins as there are fair answers nobody inside can foresee. (3) By result 3 (Lean), a dependence that is not local. Amplitudes as such are not forced; what they distinguish is.

*Frame.* λ is everything on which later answers may depend (notebooks and surroundings included). Preparing x gives λ with distribution μ_x. The later question is independent of λ given x. Independent preparation is not assumed.

## (a) Theorems

**W1 (content). Proved on paper.** Let N=2^n, n ≥ 2. For each sign vector x in {±1}^N take the group state with equal weights and signs x. Under the conditions x can be prepared, undone and tested. If the tests are exact, then for *any* whole, finite or continuous, and x drawn evenly:

> I(x;λ) ≥ N − log₂ a_N, with a_N = 4·Σ_{i<N/4} C(N−1,i). For large n: 0.1887·2^n bits.

*Proof*
1. If x and y differ in exactly N/2 places, "undo x, ask every cell" separates them with certainty. So no λ serves both. The x compatible with one λ form a set A without two members at distance N/2.
2. Flip signs so that the first entry is +, and fix the parity. Factor 4. Distances d are now even, d≠N/2, d<N.
3. Put q=N/4, a power of 2. The matrix C(d/2−1, q−1) is odd on the diagonal and even elsewhere, since C(m−1,q−1) is odd exactly when q divides m. So it is invertible.
4. It is a polynomial of degree q−1 in N−1 free entries, so its rank is at most Σ_{i<q} C(N−1,i). So |A| ≤ a_N. ∎

|n|2|3|4|5|6|10|
|-|-|-|-|-|-|-|
|bits ≥|2|3|4.83|8.2|14.7|198|

From n=4 on this exceeds n (at least 29 hidden states, not 16). For N=4 and 8 the bound a_N is attained (computed).

**W2 (no fixed content per cell).** If λ sits in the cells, with at most b bits each, then b ≥ 0.1887·2^n/n for large n. Two-bit cells fail at n=6, whatever their law. Otherwise answers depend on things far from the group.

**W3 (errors).** With error ε in each test, the number H of hidden states obeys H ≥ (2^N/a_N)/(1+2ε·C(N,N/2)). (Two preparations overlap by at most 2ε; then Turán's bound in each level set.) For n=4, ε=10⁻⁵: H ≥ 23. Errors must be tiny; for a fixed error a known result (Bar-Yossef, Jayram, Kerenidis) gives about 2^(n/2) bits.

**W4 (memory follows history).** Let groups be prepared by T contacts from a finite list. Storing the list is enough (besides coins): about T·log T bits. About T/log T bits are needed until T reaches n·2^n (W1 on log T cells). So, up to logarithms, the whole needs *a memory of its own past*. A one-to-one whole always keeps its past; here answers must *depend* on it.

**Must supports differ?**
- *Not contained in each other: always.* Only the state itself passes its exact question with certainty.
- *Disjoint:* for perfectly distinguishable states; for all pairs if independently prepared cells have independent hidden states (Pusey–Barrett–Rudolph). Otherwise models with overlap exist (Lewis and others). W1 limits the overlap: one λ serves at most a share 2^(−0.19·2^n) of the sign states.

## (b) A candidate

The whole is (ψ, y): amplitudes ψ of all cells, and one number y in [0,1).
*Law:* ψ → Uψ, y → y. One-to-one.
*Actual values:* cut [0,1) into pieces of length |ψ_c|², memory cells first, in the order they became memory. The piece containing y gives the values c.

- Records, undoing, gradual contacts and quiet start: inherited from ψ.
- *Memory is stable:* a later law that uses it only as control leaves its pieces fixed (computed: 0 changes in 3,000).
- *Balance, proved:* given all memory values, y is still even on their piece, so later chances are quantum.

**By hand:** the space of ψ, the law U, lengths |ψ|², the even y, and what counts as memory. Part (a) forces only content that separates preparations: the list of contacts could replace ψ, at the price of long computation. Which *function* of the past gives the answers is put in, not explained. Close to Bell's and Bohm's models; no novelty claimed.

## (c) One property behind both limits

**E:** *given everything held inside, y is even on its piece.*
E at the start implies E later. It gives "nobody foresees beyond quantum chances", hence "no usable signal".
*Without E (computed, Bell value 2.83):* B's answer depends on A's choice for 71 % of all y; whoever knows 0.1<y<0.4 gets a **certain signal**.

**W5 (it must come from outside). Proved.** If R fair answers can't be foreseen jointly from the start of everything inside, the outside holds at least R bits given the inside. *Proof:* the answers are a function of inside and outside. ∎ A finite outside runs dry. OI supplies an outside, not its evenness or independence.

## Known, from memory
Hardy: infinitely many hidden states for one bit. Montina: exponential growth. Sign-vector bound: Frankl; in communication: Buhrman–Cleve–Wigderson, Brassard–Cleve–Tapp. Valentini: equilibrium and signals. Colbeck–Renner: free choice without signals excludes better foresight. *Perhaps mine:* W1 as information for any whole, W2, W4.

## Weak points
W1 needs exact tests, and sign states that take about 2^n contacts. A λ that knows the later question escapes. ψ, U and E are not derived.
