# Source conditions for a native report-controlled write

**Paper result under #914 and #1723.** Independent additive report and selector inputs give zero mixed contrast at the fixed ring receiver. The full allowed launch family fixes the first nominated release slot at zero, even when compensating fields are allowed. An off-port launch difference can reach the second release slot and the receiver, with the desired product already present at launch. At the specified Native Y handoff the incoming triples cancel and the old-local field is occupied. Granting a selector difference in the nominal $D$ input still gives zero in the product coordinate at the first overlap. **Physical measurement sourcing remains NOT PASSED.**

The derivation uses the separately authorized 75-minute paper plan at SHA-256 `391158426292aa94e24b0e4372c61716363ac2c0983f8c382c01799d437e416b`. It covers the two fixed ring contrasts and the one retimed Native Y handoff. [Authorized plan](NATIVE-REPORT-WRITE-SOURCE-NEXT-PLAN.md) · [Independent plan review](NATIVE-REPORT-WRITE-SOURCE-NEXT-PLAN-REVIEW.md)

## Independent additive inputs at a fixed receiver

Write $X_{bi}$ for the full two-slice ring state at the cut at which both input resources first coexist, with report value $\ell_i$ for $i\in\{0,1\}$ and selector $b\in\{0,1\}$. For independent additive placement the four states have the form $X_{bi}=X+L_i+B_b$. This gives the mixed difference

$$
X_{11}-X_{01}-X_{10}+X_{00}=0.
$$

The common update $M(p,c)=(c,Ac-p)$ is linear over $\mathbb F_3$. Propagating this difference and reading one fixed field gives zero mixed difference at the receiver. The required values at that field are $R_{0i}=0$ and $R_{1i}=\ell_i$, so the required mixed difference is $\ell_1-\ell_0\ne0$. In particular, if a fixed field realizes both blocked zeros, its additive selector increment is the same for both report values. That field cannot realize the two live values in this comparison. [Reviewed update and ordered pairs](COMMON-F3-INTERFACE-NEXT-RESULT.md#fixed-donor-columns-and-the-first-readiness-verdict)

The scope of this obstruction is independent additive placement, the same update and the same raw receiver at the same time. A mixed dependence already present at the input cut can propagate under the additive rule. A branch-dependent physical update or addressed contact changes the tested map, and its execution and control field then require accounting. The receiver criterion is a write at site $-6$ and cut 7 before a later verification choice. Branch-dependent interpretation of a stored field leaves that write requirement in force. [Candidate pulse and receiver](SELF-INCLUSIVE-FEEDBACK-COMPATIBILITY-NEXT-RESULT.md#native-gate)

## Full permitted launch and all three write fields

Use the reviewed load $c=u_0$ on the length-32 ring and write $\alpha=u_{-1}$ for the current launch slice, so that $u_{-2}=A\alpha-c$. Keep the eight donor sites $J=\{-8,-6,-4,-2,2,4,6,8\}$ blank in $\alpha$. Stock values and $c$ are fixed within each live/block pair. The baseline $\alpha=0$ passes the six scored cuts, so the allowed variations about it satisfy the same homogeneous equations as a difference $a=\Delta u_{-1}$ between any two passing launches. For $a$ those equations are

$$
a|_J=0,\qquad a_{-5}=a_5=0,\qquad
a_{-7}+a_{-3}=a_3+a_7=0,\qquad
a_0=0,\qquad a_{-1}+a_1=a_{-9}+a_9=0.
$$

The contact previous slots at cut 0 give $a_{\pm5}=0$. The cut-3 current slots then give the two inner odd-port sums. The target previous slots give $a_0=0$. Their current slots at cuts 8 and 10 give the two cross-side sums at distance 1 and 9. The other scored slots already vanish in the difference for these conditions. This characterizes the allowed $a$, with every other field free and $\Delta u_{-2}=Aa$ fixed by $\Delta u_0=0$. [Reviewed launch equations](NATIVE-COMMON-LOADING-NEXT-RESULT.md#four-equations-for-the-scored-records) · [Independent review](NATIVE-COMMON-LOADING-NEXT-RESULT-REVIEW.md)

Apply the reviewed finite-cone formula $\Delta u_t=-Q_{t-1}a$. Its shifts read each site shown once.

| Field | Launch sites in the cone | Exact difference over the whole allowed family |
| --- | --- | --- |
| $u_5(-4)$, first release field | $-8,-6,-4,-2,0$ | $0$ |
| $u_6(-5)$, second release field | $-10,-8,-6,-4,-2,0$ | $-a_{-10}$ |
| $u_7(-6)$, receiver current | $-12,-10,-8,-6,-4,-2,0$ | $-a_{-12}-a_{-10}$ |
| $u_6(-6)$, receiver previous slot | $-11,-9,-7,-5,-3,-1$ | $-a_{-11}-a_{-9}-a_{-1}$ |

For the first release field all five sites are zero under the donor blanks and target previous-slot constraint. For the receiver previous slot the cut-0 contact and inner port conditions cancel $a_{-5}$ and $a_{-7}+a_{-3}$. Hence the first three differences have image $\{(0,x,y):x,y\in\mathbb F_3\}$. The two free launch coordinates $a_{-10},a_{-12}$ suffice for $x,y$. The required vector $(\ell,\ell,\ell)$ is unreachable for $\ell\ne0$ under the common launch. This uses the full launch freedom, including arbitrary compensating fields. [Finite-cone formula](COMMON-F3-INTERFACE-NEXT-RESULT.md#fixed-donor-columns-and-the-first-readiness-verdict)

The absolute fields give a matched blocked diagnostic. In each of $Q_5c(-4),Q_6c(-5),Q_7c(-6)$ the cone reads the two opposite west stock entries and no donors or east stock. Each of those terms is zero. The term $Q_6c(-6)$, in the receiver previous slot, reads the west donors and gives $s_-$. Thus the three release and receiver formulas in the table also hold for absolute fields with $a$ replaced by $\alpha$, and the absolute receiver previous slot is $s_--\alpha_{-11}-\alpha_{-9}-\alpha_{-1}$. In particular, $u_5(-4)=0$ absolutely throughout the allowed family.

For an arranged diagnostic use $\alpha=-b\ell e_{-10}$ and keep $c$ fixed within each pair. At fixed $\ell$ its live/block difference has $a_{-10}=-\ell$ and all other entries zero. This adds $-b\ell(e_{-11}+e_{-9})$ to the earlier slice $u_{-2}=-c$ besides the single change in $\alpha$. The second release field and raw receiver current are both $b\ell$, including a genuine zero in the same blocked receiver slot at cut 7. The receiver previous slot stays $s_-$, and the first release field stays zero. The three off-port cells already carry the product at launch. Supplying those fields costs a jointly dependent preparation before the report is acquired. [Reviewed baseline launch](NATIVE-COMMON-LOADING-NEXT-RESULT.md#fixed-geometry-controls)

For the two-value diagnostic take $\ell=s_-$ in the blank and single-west-donor preparations, at either fixed stock pair. All four arranged rows preserve the six original cuts. At each contact $j$, those pairs remain $(0,k_j)$, $(r_j,0)$, $(0,s(j))$, and $(s(j),0)$ at cuts 0, 2, 3 and 4. Both original target pairs at site 0 remain $(0,s_-+s_+)$ at cuts 8 and 10.

| Report value $\ell$ | Arm $b$ | $u_5(-4)$ | $u_6(-5)$ | Receiver pair $(u_6(-6),u_7(-6))$ |
| ---: | ---: | ---: | ---: | --- |
| 0 | 0 | 0 | 0 | $(0,0)$ |
| 0 | 1 | 0 | 0 | $(0,0)$ |
| 1 | 0 | 0 | 0 | $(1,0)$ |
| 1 | 1 | 0 | 1 | $(1,1)$ |

The table specifies scheduled raw slots. The native attempt record still needs the fixed-root and arm identifiers, stock, readiness, the acquired and retained report and its timing, the actual selector and its arrival time, the release fields and both receiver fields. Keep acquisition failure, load refusal, unreadiness, missing or lost records, delivery failure and stops distinguishable from the blocked zero. Score these branches without discarding them, with their masses left unspecified here. Count the full donor and stock fields, their supplied lag fields, the three changed off-port cells in the diagnostic, and every readable or writer-coupled copy, timing field, selector route and side field. The first physical source gap on the ring remains common loading across independently selectable arms. Beyond loading, the raw west residue has three possible values on the full prepared support. A native binary report needs a sourced read, retention and its conditional law on every calibrated input. The diagnostic provides two contrasts on that support and does not supply this law. [Reference records and full attempt convention](COMMON-F3-INTERFACE-NEXT-RESULT.md#physical-scope-and-stop) · [Native writer resource ledger](EDITORIAL-AND-SOURCING-HANDOFF.md#native-launch-and-writer-resource-ledger)

## Retiming the one Native Y handoff

Use the reviewed cubic-lattice rule on triples over $\mathbb F_2$,

$$
U_{t+1}(v)=U_{t-1}(v)\oplus H\left(\bigoplus_{z\sim v} U_t(z)\right),
\qquad
H(A,B,D)=(B,D,A\oplus BD).
$$

Let $e=(1,0,0)$ and fix the original selector $c=0$. The initial state then has only $(0,s,0)$ at 0 in the current slice and the previous slice is blank. The reviewed first receiver $w=e$ at tick 3 has $U_3(w)=(0,s,s)$, so its raw $B$ value is $s$ and its $D$ coordinate also carries $s$. The retimed translated copy would use $w$ as its report input, $w-2e=-e$ as its new selector input, and 0 as the first overlap site in the update from tick 3 to tick 4. [Rule and prepared support](NATIVE-OPERATIONS-NEXT-PLAN.md#fixed-candidate-and-reason-to-test-it) · [Reviewed first receiver](NATIVE-OPERATIONS-NEXT-RESULT.md#incoming-fields-through-the-first-receiver)

The single-origin prepared slice at $c=0$ and the rule are invariant under signed permutations of the cubic axes. Thus all six nearest neighbors of 0 carry the same tick-3 triple $(0,s,s)$. This includes the nominal selector site $-e$ and all four transverse neighbors. Their sixfold sum is zero. The old-local field at the overlap is the reviewed $U_2(0)=(0,s,0)$. In the actual continuation,

$$
U_4(0)=(0,s,0)\oplus H(0,0,0)=(0,s,0).
$$

A clean copy of the original gate at that cut would use report triple $(0,s,0)$, selector triple $(0,0,b)$, four zero transverse neighbors and a zero old-local field. Its first overlap would be $(s,b,sb)$. No independent late input into the candidate slice has been sourced. Even granting hypothetically a pure $D$-coordinate increment $(0,0,b)$ at the nominal selector site while keeping all actual background fields, the neighbor sum is $(0,0,b)$. The first overlap becomes $(0,s\oplus b,0)$. On the four diagnostic pairs this gives

| Raw report bit $s$ | Granted selector increment $b$ | First overlap with actual background | Clean translated overlap |
| ---: | ---: | --- | --- |
| 0 | 0 | $(0,0,0)$ | $(0,0,0)$ |
| 0 | 1 | $(0,1,0)$ | $(0,1,0)$ |
| 1 | 0 | $(0,1,0)$ | $(1,0,0)$ |
| 1 | 1 | $(0,0,0)$ | $(1,1,1)$ |

The occupied report and selector triples, the transverse fields and the old-local value account for the first mismatch. The grant is an algebraic diagnostic at the nominated incoming slice. A selector acting after the tick-3 report needs a physical route and timing into its update, with all fields that vary along that route accounted for. The first raw $B$ acquisition and continuing readable retention also require physical evidence. The translated continuation stops at the first overlap. The original clean preparation remains the positive control with a raw product at its reviewed downstream $A$ receiver. Here the dormant and active comparison rows retain their residual fields and failed overlap; there is no supplied late-selector law or unreadable-attempt probability. The record must include selector nonarrival, retention loss, other readable $A,B,D$ fields and old-local memory as well as the raw $B$ input and the intended downstream read. [Reviewed continuation and positive control](NATIVE-OPERATIONS-NEXT-RESULT.md#continuation-into-the-second-receiver) · [First physical source requirement](NATIVE-OPERATIONS-NEXT-RESULT.md#first-physical-source-requirement)

The fixed additive ring obstructs the independent-input mixed contrast. The prescribed common launch separately obstructs the nominated paired release over all permitted fields. The prepared Native Y rule supplies a nonadditive product, with the particular report-to-input handoff failing its first overlap once actual fields are retained. A later write from an acquired report still requires sourced timing, a live/block selection route and a complete record. **Physical measurement sourcing remains NOT PASSED.**
