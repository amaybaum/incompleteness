# A · How much of the hidden supply can the apparatus exploit?

In the reciprocal laboratory the least probable half of the stock always bounds loss from below. **It gives the exact adaptive loss through six hidden digits. Seven suffice to defeat equality, even when every individual digit is fair.** A fixed schedule can fail already at four. The seven-digit difference survives appending infinitely many fair helpers. Beyond stationary supplies there is an exact limit test that discards only the part of the law singular relative to fair product.

These are conditional mathematical results for P,G,R of my first report with the hidden supply varied. They concern the two independent original source digits, one preparation and one common classical record before the independent request. The optimum refers to unconditional sum loss L. The same optimum holds for probability J of either hypothetical answer failing. Neither identification of both reports in a single actual use nor return of the specimen is required.

## 1. From many controllers to one survey

Keep the same affine active gates preserving the pairing, classical controls and q retirement port. Count all stock positions, including references, stream positions, helpers and reused storage, in one law independent of the source. Include all independent control randomness in the program before conditioning. A policy can branch on a released q, never directly on an active digit. Release locks that pair. No active input reaches a post-request decoder. Correlations among control seeds are harmless if their joint value is independent of the full source and stock tuple. A public clue about stock is different.

For n auxiliary pairs let w(z) be their joint p law on n-bit strings, with initial q zero. Write F for the smallest sum of minority weights in the following trees. Split the cube into two equal affine halves by a nonconstant linear test. Repeat independently within each child, using affine tests on its current slice, down to lines of two points. Each line {a,b} costs min(w(a),w(b)). With no stock use half the total mass. Use original weights throughout. Let P₀ be the analogous minimum using one common nonzero displacement d in every line. Thus P₀ is half the overlap with the best translate.

The first report proves optimal losses F for adaptive and P₀ for fixed sequences. The following details matter to the extension.

* Combine controllers in temporal order, resolving simultaneous operations on disjoint pairs in either order. Simultaneous coupled operations must themselves satisfy G. Freeze the sequence selected by the observed history. All retired reports are separate q coordinates of this affine sequence, extending later gates by identity on retired pairs. Their linear rows have pairwise zero pairing. Reproducing those values reproduces the choices, including any observable timing and silence, under R. An unaccounted channel through scheduling invalidates the argument.
* Restrict the rows to source X,Y and stock z. If their kernel never changed the source, X and Y would each be a row combination up to known constants. Lift the combinations to the full rows. Their auxiliary p coefficients vanish and their pairing is one, a contradiction. This is the physical step behind the statistical result.
* At any disclosed history, source-column rank r in the row matrix leaves exactly 2^(2−r) equally likely candidate source values for each z in a projected affine slice D, counted before removing points of zero weight. A new report raising r gives a fair split independent of z in D. Otherwise it tests one affine function of z. In both cases F(D) divided by the weight of D cannot decrease on average. Even splitting a line into two singleton costs gives at least its smaller weight. At a terminal history with r below two the joint error is at least half. With r equal to two the kernel direction pairs points of D with differing source answers. Its parallel pairing is a permitted survey of D and costs at least F(D). This proves the lower bound even with cross-controller adaptation.
* To implement a tree, binary row additions and swaps of the remaining p variables expose any selected nonconstant linear form as one p coordinate. The reciprocal q operations keep these zero q slots zero. Exchange that coordinate into q and retire it to a lamp. Continue on its branch with a basis for the remaining free coordinates. At the final line a reciprocal copy to the last blank q keeps X and adds the unknown last p to Y. Retire that helper, exchange the source slots and retire the source. Decode Y by guessing the more likely of the two stock candidates. A mistake affects just Y. Fixed d requires a single basis change taking d to a coordinate and disclosing all other coordinates. Thus the lower bounds for J are attained for L too.

The upper constructions require finite tables, addressed gate sequences, branch wiring, known response timing and enough ready lamps. Swaps and delay allow finite-speed collection with arbitrary finite waiting. They require no feedback from the grader. An architecture that cannot implement these choices inherits only the lower bounds. The register roles and port law remain substantive physical inputs. In particular the lower bound never grants a free log of an active q through reversal.

## 2. Exactly when the less probable half suffices

Order the 2M point weights. Let H be the sum of the M smallest and t any value between the two central weights. Then

    H = sum_z min(w(z),t) − M t ≤ F ≤ P₀.

A line with weights a ≤ b contributes a + t − min(a,t) − min(b,t) = max(t−b,0) + max(a−t,0) to the excess loss above H. Thus equality with H holds exactly when the allowed pairing can put one endpoint on each side of the threshold on every line, allowing equality. Equivalently mark the more probable half red, resolving ties as needed. A fixed displacement must exchange the two colors. An adaptive tree must split red counts equally at **every** node until each line has one red point. This is a necessary and sufficient recursive test, including zero weights. H itself equals half the smallest density relative to fair stock precisely when the bottom half all have the minimum weight.

Through three digits a fixed displacement suffices. There are fewer unordered red pairs than nonzero displacements, so some displacement misses every red difference. At four digits use the following integer weights, zero elsewhere, divided by ten.

| label | 0 | 1 | 4 | 6 | 10 | 11 | 12 | 15 |
|---|---|---|---|---|---|---|---|---|
| weight | 1 | 2 | 1 | 1 | 1 | 1 | 1 | 2 |

All four marginals are fair. Every displacement meets a red difference and the smallest fixed loss is 1/10. Displacement 2 attains the fixed minimum. Splitting first on the high digit and pairing by displacement 3 below and 2 above gives F = H = 0. The exact control checks these claims including all adaptive splits. This strengthens the earlier four-digit example, which used an extra digit for fair marginals.

## 3. Why no adaptive failure fits into six digits

It suffices by induction to find one balanced hyperplane split of **any** red half R in each dimension n from two through six. In dimension two choose a linear form separating the two red points. For n ≥ 3 put v equal to the binary sum of R and write

    S(u) = sum over x in R of (−1)^(u·x).

A balanced split is a nonzero u with S(u) = 0. Orthogonality of binary characters, obtained by pairing terms when a character is nonconstant, gives sum over u ≠ 0 of S(u)² equal to 2^(2n−2). Since S(u) is the red count minus twice the high-parity count, it is 2 modulo 4 if u·v = 1 and divisible by 4 otherwise. If no split exists the sum is at least

    4 × 2^(n−1) + 16 × (2^(n−1)−1).

This exceeds the available sum through dimension five. At six and v = 0 even the minimum 63 × 16 leaves only 16 to add, less than the jump from 4² to 8².

At six with v nonzero, choose coordinates putting v last. Pair along v and project to five digits. On each projected point x let g(x) be the number of red endpoints minus one. Let a be the number of pairs with two red endpoints. The same number have neither endpoint red. Write C for the 32−2a mixed points. The binary sum of C is zero by projection of v. For a five-bit argument u define

    q(u) = (1/4) sum_x g(x)(−1)^(u·x).

Then q(0) = 0. Elsewhere 4q(u) is the six-dimensional sum S((u,0)), since the constant subtracted from the projected red counts contributes zero. Thus q is a nonzero integer there. Orthogonality gives sum q² = 4a. Its parity Q is a binary polynomial of degree at most two. Expand the character as the product of (1−2uᵢxᵢ). The constant cancels, the linear sums of g(x)xᵢ are even by the zero binary sum of C, and terms of order at least three vanish modulo two after division. The off-diagonal coefficients are the sums of xᵢxⱼ over C modulo two, since g is odd exactly off C and the whole five-cube contributes an even count.

Let h count odd q values. Then 4a ≥ h + 4(31−h), so h ≥ 20. For the polar bilinear form of Q of rank r, the square of 32−2h equals 32 times the sum of (−1)^Q over its kernel. This follows by expanding the square and substituting one argument as the other plus a shift. On the kernel Q is linear. The square is nonzero here, so it is 32 × 2^(5−r). Thus the only possibilities are h = 20 with rank four or h = 24 with rank two. Rank zero cannot give Q identically one since Q(0) = 0.

If a = 16 then C is empty and the rank is zero. At a = 15 two distinct mixed points cannot sum to zero. Hence h = 20 is impossible since it requires 4a ≥ 64. With h = 24 the minimum sum of squares is 52. The next possible increase is at least 8, by raising an odd absolute value from one to three or an even one from two to four. This leaves only a = 13.

Now C consists of six distinct points summing to zero. After translation it has the form 0, four basis vectors and their sum in its affine span. Indeed the sum relation gives dimension at most four. It cannot fit in three dimensions since the two omitted points of an eight-point affine space would have to sum to zero. The polar matrix is the sum of xxᵀ over C, with zero diagonal by the sum condition. Translation does not change it and a change of basis preserves its rank. On those four coordinates it has zero diagonal and all off-diagonal entries one, an invertible matrix since its square is the identity in binary arithmetic. This contradicts rank two and finishes the proof.

## 4. A smallest failure with seven digits

Write a label as two triples followed by one digit, starting at the least significant end. A test row denotes the binary dot product with that integer mask. Index this symmetric table by the two Hamming weights 0 to 3.

    G = [ 0 −1 −1  0 ]
        [−1 −1  1  0 ]
        [−1  1  1 −1 ]
        [ 0  0 −1  0 ]

A 1 selects both last digits, −1 selects neither, and zero selects only last digit zero. The result has 64 selected points. Give each one unit. To check all first splits by hand, let K have row i given by coefficients in increasing order of (1+s)^(3−i)(1−s)^i. For a character whose two triple weights are i,j and last digit zero, its sum on the selection is (KGKᵀ)ᵢⱼ except at the zero character. For last digit one replace G by the indicator of its zero entries. This follows by summing the signs of each triple by weight. The respective matrices are

    [  0  −8 −12  12 ]      [10 −2  6 −6 ]
    [ −8  −4   4   8 ]      [−2 −2  2  2 ]
    [−12   4   8  −8 ]      [ 6  2  2 −2 ]
    [ 12   8  −8 −12 ]      [−6  2 −2  6 ].

There is no balanced first test. One child must have more than 32 selected points for its 32 lines. Row 65, in integer binary notation, gives counts 33 and 31. The six-dimensional result allows the optimal lower half in each child, so the exact cost is one unit. A concrete command tree independently replays this, with the only doubly selected line {78,110}. The best fixed displacement costs 15 units.

For fair marginals, add eight units at label zero and one extra at each selected label with last digit one and exactly three ones among its first six. All seven one-counts become 45 out of 90. The support obstruction remains, and the two weights on the exceptional line are now 2 and 1. The same tree still costs one. Fixed cost cannot decrease in integer units and displacement 11 achieves 15. Hence **H = 0, F = 1/90 and P₀ = 15/90**. Mixing either example with a positive fraction of uniform stock makes support full and scales each difference by the residual fraction. Every tree and every fixed pairing pays exactly one half on the uniform component.

## 5. Infinitely many positions and controllers

Fix a single joint law μ on the countably many available stock digits. Grant all finite prefixes and count only finite activity on successful trials. Write Fₙ for the prefix result. Additional stock may be ignored, so the infimum F∞ is the decreasing limit. Conversely truncate time and addresses and score incomplete trials as losses. Every finite successful path eventually survives this truncation. This covers many initially deployed and later recruited controllers as long as their joint resources really embed in the same law. For finite public information about stock, available before the program branches, use the probability-weighted average of the conditional optima if all corresponding conditional tables can be switched in. Marginal independence from each individual path is insufficient.

**Fair helpers do not repair the seven-digit failure.** Appending one independent fair digit preserves F. Induct on the dimension of the original affine slice. If the first split uses the extra digit, each half is an affine graph over the original slice carrying half its weights, so the two optimal continuations cost F in total. Otherwise apply induction in the two original halves. On an original line splitting the old digit costs half the total weight, no less than its minority weight. A singleton extended to a line also costs half. Ignoring the helper attains equality. Repetition proves the infinite-tail assertion. H and P₀ are invariant too, by duplication of weights and the translate formula respectively.

In fact any fixed number k of individual stock digits may look independent and fair. Replace each special digit by k independent fair digits and their parity plus the original digit in a final position. Any k observed positions are uniform conditional on the originals. The replacement is an invertible linear change after adding fair helpers, leaving H,F,P₀ unchanged. Joint inspection of the blocks matters.

### Exact limit test for arbitrary correlations

Here is a measure-theoretic extension. Take U the fair product law and write μ = fU + ν by Lebesgue decomposition, ν singular to U. A selector is a finite union of cylinders formed by choosing one endpoint from every terminal line of a permitted affine tree. It designates the endpoint where the guess will err. Such sets have U mass one half. Then

    F∞(μ) = inf over selectors E of ∫_E f dU.

The lower bound follows from the finite formula, since minority endpoints minimize the selected mass and ν is nonnegative. To prove the other direction fix a selector on n digits. For any ε > 0 take a union T of k-digit cylinders, k ≥ n, with U(T) < ε 2^(−n) and ν(outside T) < ε. Such a set exists by approximating a singular support in measure U + ν by the generating cylinder algebra.

Lift every oriented prefix line (x,x′), with x selected, to pairs (x,y),(x′,y+h) for k−n suffix digits y and one common displacement h. This is implementable. After the prefix splits, test the suffix coordinates plus the corresponding bits of h times an affine bit separating x from x′. Keep the original endpoint unless it lies in T, in which case switch to its partner. This choice depends on the known pair, so it can be compiled into the decoder table without identifying the actual member. The unswitched contribution is at most the old integral plus ε. Averaged over uniform h, each switched cylinder contributes at most 2^(−(k−n)) of μ mass. In total this is at most 2^n U(T) < ε. Some fixed h suffices. Sending ε to zero proves the identity.

For H∞ the same argument works with arbitrary half-size subsets by pairing them bijectively with their complements. Its value is the integral over the lower half of f, splitting ties. Indeed the fair conditional averages of f on prefixes converge in L¹ by approximation with cylinder functions. Each such step function has the finite sorted optimum, and replacing f by an approximation changes each integral by at most the L¹ error.

Consequently, with t a U-median of f, F∞ equals H∞ exactly when selectors can make

    ∫_E max(f−t,0) dU + ∫_{Eᶜ} max(t−f,0) dU

arbitrarily small. This is the exact excess above the median prescription. F∞ is zero exactly when U(E ∩ {f > 0}) can be arbitrarily small. For necessity restrict first to f ≥ δ and let δ decrease. Sufficiency follows from absolute continuity of the integral. Thus a missing fair component alone does not settle the question. The fair dominance constant c equals the essential infimum of f. Indeed an inequality μ ≥ cU on every cylinder extends to all measurable sets by the monotone class theorem, and one can then remove a U-null support of ν. Apply the same zero test to f−c to get equality F∞ = c/2 exactly when selectors can asymptotically avoid the region f > c in U measure. These criteria need the full infinite supply law and need not be effective finite diagnostics.

For an absolutely continuous law there is also an error estimate. Let fₙ be its fair conditional average on the first n digits. Then

    0 ≤ Fₙ − F∞ ≤ (1/2) ∫ |f − fₙ| dU.

Indeed the law fₙU is the true prefix followed by independent fair helpers. Its limiting value is exactly Fₙ, and any selector probability changes by at most the displayed total variation. Without regularity there is no uniform rate across worlds. A delayed deterministic digit following n perfect fair digits already hides a drop from 1/2 to zero.

### Position and repetition controls

For independent digits let bᵢ be the absolute bias, twice the distance of their zero probability from one half. Complementing every digit pairs the highest prefix weights with the lowest since the product of the two weights is constant. A deterministic digit instead gives an immediate zero-cost pairing. Hence Hₙ = Fₙ = P₀ for every prefix. The square-root affinity with the complementary law is ρₙ = product of √(1−bᵢ²). Twice the loss lies between 1−√(1−ρₙ²) and ρₙ, by Cauchy–Schwarz on the difference of squares and the geometric mean bound on a minimum. The uniform loss is positive exactly when no digit is deterministic and the sum of squared biases is finite, by the infinite product criterion. For bᵢ = 1/(i+1) starting at i = 1, the minimum fair density is 1/(n+1) while ρₙ² = (n+2)/(2n+2). The limiting loss is positive.

For stationary stock the first report gives F∞ = half the infimum c of all finite densities relative to U. The key control was repeated **marginal** exposure of a low-probability word in disjoint blocks, with independence needed only under the comparison law U. The proof also works for stationarity under any fixed positive shift, by spacing the repeated blocks at multiples of that shift. Even arbitrary correlations under μ need not obstruct the averaging argument.

For example give each controller one digit, zero with probability 3/4. With a shared fair coin deciding between an all-zero supply and independent fair stock the loss is 1/4 at every positive size. With independent choices of that regime across controllers the digits are independent, all with the same bias 1/2, so the loss tends to zero. Both supplies are stationary. The probability that every controller receives fair material is 1/2 in the first law and 2^(−n) in the second. This argument concerns multiple controllers of one preparation. It grants neither repeated independent specimens nor an estimate conditioned on lucky outcomes.

## 6. Verification and scope

The standalone Std file `Survey.lean` proves the clipped inequality and equality criterion on integer-weight trees, plus comparison with a straddling reference. It kernel-checks the seven-digit list and equivalent bit mask, all 127 first tests, the lower bound from the two child totals, fixed displacement counts, the six-level tree replay and the fair reweighting. The bridge from an affine physical survey to those totals is a paper argument. The file uses normal kernel decisions and prints the axioms of its eleven theorems. Only `propext`, `Classical.choice` and `Quot.sound` occur, with some theorems using fewer or none. Lean 4.33.0 with one worker passed without warnings.

Run `python3 -I -B survey.py` and compare `survey.txt`. It constructs the selection from G, checks the two character matrices against direct counts, rebuilds the successful tree and checks its cost and the fixed alternatives. It checks small arithmetic from the dimension proof, small product and controller cases, and exhaustive affine split recursion only through five digits. Greedy choice of the displayed rows is a witness here. The proof does not use greedy optimality in general. The minimality proof, physical reduction and infinite-law arguments remain paper proofs.

**Qualification to the initial account.** The stationary component formula is a statement about the infimum, which need not be attained. A fixed sequence in the translate formula may still decode by any table after releases. The tree survey is the exact adaptive result. Holding a different fixed sequence on each observed branch would not by itself justify unconditioning a fixed-sequence bound. The history and rank argument is essential. I found no numerical correction to the first result. The main unresolved physical question is whether the common release and control restrictions survive enlargement in an independently specified medium.
