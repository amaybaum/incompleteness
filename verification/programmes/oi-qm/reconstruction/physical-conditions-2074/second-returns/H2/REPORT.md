# REPORT H2: the pair rule without a linear law
Checks: `check.py` (exact), `H2.lean` (core Lean, compiles), `PROOFS.md`.

## 1. Main result
**T6. No field, amplitude or merging rule is needed.** Let sources be switchable in any order, and responses be arbitrary functions. Suppose
(i) the total has no joint term between a port-a source and a port-b source;
(ii) at outcome g, every source can be imitated, in every context, by a port-a source, by a port-b source and by a source that is dark at the other outcome h.
Then all third-order terms at g are zero. SUFFICIENCY; proved, Lean.

**C6a. Superposition is an output.** If sources also have cancelling partners and can be split into equal weaker ones, and P>=0 with P(0)=0, then P(s)=|psi(s)|^2 with psi additive in a real Hilbert space. No continuity, finiteness or reversibility. REPRESENTATION; proved on paper.

**T7. Which merging rules?** Exactly addition up to change of variable (when dark sources exist for every port-a strength). Associativity is irrelevant. m=a+b+a^2b has no dark family. Proved on paper.

**What does the work:** imitation "in every context". It replaces the additive field by an indistinguishability property, but it's still strong, and being an inside observer doesn't imply it. Complex numbers aren't forced.

## 2. Counterexamples: each condition matters
- **Order-free switching.** -ln cos(x+y) and C+ln(1-tan x tan y) are conserved, and each has its own dark family, but the source laws don't commute. Third-order term ln(77/72). Exact.
- **Darkness.** (a^2-b^2)^2 and 2a^2b^2 are nonnegative with conserved total a^4+b^4; third-order term 36. This shows that "each outcome sees one merged field" was essential in my first return.
- Conditions are sufficient, not necessary: (a-b)^2 and 2ab with a,b>=0 obey the pair rule without additive dark sources.

## 3. Hierarchy (T8)
- m other outcomes with separate dark classes: order m+2 is absent. If sources at h merely don't interfere pairwise (weaker than dark), order 4 is absent.
- **UNEXPECTED: the highest order present is always even** if every source has a cancelling partner and P>=0 at all strengths. So the classical rule (order 1) requires uncancellable sources, and order 2 is the lowest possible order with cancellation.
- With bounded fields and three outcomes, third order can be the top: explicit conserved, nonnegative example with I3=-1/9 and fourth order 0. Exact.

## 4. What observers must check
- One triple: 8 settings. Darkness error e in 4 comparisons and total error f give |I3|<=f+4e (Lean). Statistical error of I3 is at most sqrt(2/n) with n runs per setting. For one triple this gains nothing over measuring I3 directly; the gain is in extrapolating to other triples.
- "All field values" can't be verified by finitely many runs. The integer world passes at every even strength and fails at strength 1 (I3=4). A smoothness bound L and grid spacing d adds an error 12Ld.
- **UNEXPECTED obstruction (T9):** if the conditions hold exactly for unlimited cancellable sources and g is a probability <=1, g is constant. The exact law must be about expected counts, or the allowed sources must be limited. Proved on paper.

## 5. Conditioning (T11)
- Usable record: the joint weights keep the pair rule if (E,r) is itself such an outcome. The normalised conditional doesn't in general: example I3=-1/10. It does when the record's probability doesn't depend on which paths are open.
- Unusable record: no constraint. The observed clicks can obey the rule while the joint law with a hidden label has I3=1.

## 6. Mechanism (T12)
- **Weak strength.** For any smooth law, P>=0 for both signs of every source strength and P=0 with all sources off already give a quadratic rule up to third order in strength. No conservation, darkness or additivity is needed. One-signed strengths generically give the classical sum instead. PHYSICAL ENFORCEMENT, approximate only; proved on paper.
- **Explicit law:** dm/dt=s-m-kappa m^3 with s=a+b or a-b, random clicks 1-exp(-m^2). Every start is forgotten, darkness is exact, conservation holds to leading order. I3=-(72kappa+18)e^4 against P=9e^2. The drives a+b, a-b are put in by hand.
- **Limit:** a source that surely yields one click is not weak. This mechanism doesn't explain exact pairs at total probability 1.

## 7. Failures
- No exact mechanism producing both dark sources and conservation from generic starts was found.
- No reason was found why inside observers must have imitating sources.
- The full class of conserved nonlinear junctions wasn't classified.

## 8. Known? (from memory)
Quadratic functions on groups, web/quasigroup linearisation: known. Quadratic response of weak signals: known. Third order after postselection: probably known. T6 as an operational origin of the pair rule, T8c, T9 in this role: don't know.

## 9. Most valuable next step
Prove a version of T6 for limited sources with total probability exactly 1 (a partial, local set of configurations), and check whether the weak-strength rule plus exact conservation forces the exact one there.
