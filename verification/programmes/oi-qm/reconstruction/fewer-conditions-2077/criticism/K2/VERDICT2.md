# K2 verdict, sheet 2
OWN2.md was fixed first (sha256 3633ef61...), then D, R3, K1/VERDICT.md were opened. "Known" is from memory.

| No. | Verdict | Reason / exact change | Layer | Known? |
|---|---|---|---|---|
| 2.7 | **CONFIRMED WITH CHANGE** | Proof right, constant weak. **d^(-D) holds instead of (d+2)^(-D)** (d=3: 15 ln 3 = 16.5, not 24.2). Say "affine", "no memory outside the pair", "at every N". Contacts that don't recur may be irreversible | paper, symbolic check | volume argument elementary; use: don't know |
| 2.8 | **CONFIRMED** | Same proof (difference of two pair states beside a turnable third cell). Say: given IC, the three-cell premise contains local tomography for pairs; it is not weaker | paper; Lean `cstar3` (abstract form; "such states come from a law" isn't in it) | real-bit example Wootters/Hardy; the remark: don't know |
| 2.9 | **CONFIRMED WITH CHANGE** | False as worded; explicit counterexample below. True if "all states come from products by laws and mixing", or if IC includes that readings F x e are linear in the pair reading F **on every state** (D says this only in PROOFS2) | paper; two sign facts in Lean | generation from pairs: standard; de la Torre et al. 2012 close; loop sign don't know |
| 2.10 | **CONFIRMED** | My proof is the same one. Essential: every direction of B and E is readable. With two readings each and different A settings: 32-16 sqrt2 = 9.37 (own exact check). With the same A settings, 8 holds even for such devices | paper; Lean: averaging, Bessel, final sum | quantum case Toner-Verstraete; for balls don't know |
| 2.11 | **CONFIRMED WITH CHANGE** | Needs **n>=2**. n=1 is false: ball in R^(d+1), laws SO(d+1), turns SO(d), hidden coordinate unmoved by turns. Proof for n>=2 checked line by line and by another route | paper only | don't know |
| 2.12 | **CONFIRMED WITH CHANGE** | Write both clauses (see below); "non-local" = not made of turns, reflections, exchange; NC0 for all compositions, inverses, limits. Clause 1 alone fails | paper, conditional on T18 | don't know |
| 2.13 | list below | | paper | |
| 2.14 | **CONFIRMED WITH CHANGE** | Core right, -1/2 recomputed. Missing premise: given any result on cell 3, pair 12 is in an **allowed** pair state. D's "only non-negative readings, so it is a pair state" is true for Jordan pairs (self-dual), not from C1p alone. d=2 worlds right | paper + exact | transposition not completely positive: well known; as exclusion of quaternions don't know |

## 2.9: the counterexample
n=3, laws SU(8), all pairs in contact. State = (rho, nu): rho an ordinary three-qubit density matrix, nu in N, an SU(8) representation inside Sym^2 of the 63-dimensional one, other than 1 and 63. The type "vector on each of the three cells" occurs 12 times in Sym^2 but only once in the 63 (counted), so a suitable N exists. Product reading = ordinary one + f(nu), f using only that type. Body = hull of all (rho,0) and all g(centre, nu0), nu0 small. All readings stay >=0; products have nu=0; IC holds for r x c; one- and two-cell statistics never contain nu, so every pair is an exact qubit pair; overlapping laws act. But the body is larger than three qubits, and nu becomes visible after laws. D4(b) "nothing else is" excludes only states inside the span of products. Repair: F x e linear in F on all states. Then every later reading is a combination of product readings, and the claim follows.
Consequence for wording: "no local tomography beyond pairs is assumed" is right only in the sense that the repaired IC + pair tomography **imply** it for n cells.

## 2.12: exact wording
"NC0: (1) a law that changes no joint local reading of any state does nothing; (2) a turn of one cell changes no further number." Clause 2 is C*. Clause 1 replaces connectedness. Clause 1 alone: the complex pair read in discs (SU(4), d=2) and d=5 with SO(16) satisfy it. Proof point to add: the identity component is non-local also after dividing out what it can't bring into view, and this invisible part N is untouched by the whole group (turns generate the component as a normal subgroup). Strictly weaker than local tomography: yes (real pair).

## 2.13: complete list for n qubits
Frame: finite dimension; probabilities affine; cells of one kind, not segments; joint readings without order effects or influence; laws may be composed.
1. One-cell reversible laws carry every boundary state to every other, also while linked, and act on that cell only; each boundary state has an outcome certain exactly there. [(Ia),(Ib) superfluous]
2. **A pair's state is fixed by joint local readings.**
3. Every pair in contact has a recurring affine contact, without outside memory, not made of turns, reflections and exchange; the contact graph is connected.
4. Joint sharpness survives any number of steps (<=> contact reversible + products available).
5. Composition: a pair (and its laws) can stand beside any state of all other cells; separate readings multiply; for every state of the whole, pair reading x other readings is linear in the pair reading; given results elsewhere a pair is in an allowed pair state.
6. Laws of overlapping pairs may be used one after the other on the same states; product readings of all n cells stay >=0.
Conclusion: exactly the density matrices of n qubits, laws generated = all SU(2^n), one orientation; contacts are unitary (an antiunitary one is excluded by a third cell, 2.14).
Uses cited theorems: 1111.4060 Thm 1 and 2, Wigner/Kadison, two-cell laws generate all.
**Premise 2 alone removes real quantum theory:** n real bits satisfy 1 and 3-6 (gates from SO(4), disc cells). One may replace 2 by NC0, which leaves real or complex, plus one selector. Not derived: 2, 4, 5, 6.

## 2.14: exact wording
"At d=3, let a third cell be added with composition 5-6, C1p for pair 12, and a Bell state and singlet reading for pair 13. Then no law of pair 12 acts on products as an improper map of ball 1 times an orthogonal map of ball 2." Then: "With Theorem J's premises for every pair, d=3 and a third cell, pairs are complex." Local tomography is then a result, but bought with strong symmetry; d=3 is put in.

## Most serious objection
The savings sit in composition (5, 6). The linear "pair reading x other reading" rule and the harmlessness of pair laws on linked cells are what quantum theory calls complete positivity. They must be listed as principles, not as a convention. 2.8 and 2.1 (IIIb) are equivalences or containments, not weakenings. Real gains: 2.12 (no connectedness, weaker than tomography), 2.10 (no quantum input), 2.14 (a third cell removes quaternions at d=3).
Labels: 2.7 necessity; 2.8 necessity (containment); 2.9, 2.13 uniqueness, conditional; 2.10 necessity; 2.11 necessity; 2.12 uniqueness up to real/complex; 2.14 necessity + counterexamples (d=2). Enforcement: none.
Lean: D.lean, D2.lean recompiled, clean, no sorry; statements as D says. No theorem of this sheet is in Lean as a whole; 2.7, 2.9 (n cells), 2.11, 2.12, 2.14 not at all. Programs: k2b.py.
