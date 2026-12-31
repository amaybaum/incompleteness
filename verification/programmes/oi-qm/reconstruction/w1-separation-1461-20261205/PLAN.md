# Does the other separation class of the head-on W1 encounter stay on the wire?

The accepted head-on result (`verification/programmes/oi-qm/reconstruction/w1-head-on-collision-1461-20261205/RESULT.md` at `fdae0d14`) concerns E1 packets centred at ∓3. At tick 3 both wire neighbours of the centre hold −1, so $y_4(0)=H(-2)-y_2(0)=-2$, and the four transverse neighbours reach $c-1$ at tick 5. This paper unit asks whether the head-on encounter in the other separation class keeps every wire value in $\{-1,0,1\}$ through the encounter. If it does, the unit asks whether the exits differ from the solo controls while the two packets and the wire are restored. UNIV-1 states the missing block at `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md` lines 76–90 and §3, "The missing block".

## Family, fixed in advance

Use the rule, background $B_0$, templates and notation of the accepted plan (`e2bd635a`). These are $q=65536$, $c=32768$ and $H(s)=\lfloor(s+1)/3\rfloor$, with a right-moving E1 template at odd $m_R$ and a left-moving one at odd $m_L>m_R$, both on $B_0$ at tick 0. The family is the set of separations $d=m_L-m_R$, taken modulo three symmetries: translation by two sites, the six-tick return of each solo packet to its template two sites on, and reflection through the midpoint. The templates are supplied on $B_0$ only, so a relative phase other than a whole number of periods is not an available input. A separation therefore fixes the encounter. Step 1 derives the reduction. The class $d\equiv2 \pmod 4$ contains the accepted case. The new member is $d=8$, with centres $m_R=-3$ and $m_L=+5$. Its midpoint, $x=1$, is odd, and reflection $x\mapsto2-x$ preserves $B_0$ and exchanges the templates. Parallel wires and other templates are excluded. A two-wire background at distance one or two is not a supplied confined solution, and building one would be formation or search work.

## Supplied and derived

Supplied: the rule; $B_0$ with its period six; both templates and their exact two-site translation per period (UNIV-1 E1 and its mirror); Lemma 2.2; and the accepted equivalence that, with the exterior quiet, the next exterior slice stays zero exactly when every current wire value is ternary, since $H(s)=0$ iff $|s|\le1$. Derived by hand in this unit:

1. **Class reduction.** From E1's six ticks, write out one solo packet's deviation from $B_t$ over a period, with every site whose update reads it. Find the least $d_0$ such that, for $d\ge d_0+4$, no site reads deviations from both packets during the first period. The joint state at tick 6 then equals the separation-$(d-4)$ input. This sends every member with $d\ge d_0$ to $d=6$ or $d=8$. Members below $d_0$ are recorded as not reduced.
2. **The $d=8$ table.** Give the on-wire active values for ticks $-1$ to $24$ on $x\ge1$, with reflection supplying $x<1$, and the exterior induction at every tick. Use the joint recurrence of the accepted result, kick values included.

## Controls

The empty wire returns to $B_{24}=B_0$. Each solo packet arrives at tick 24 as its template, the right-mover at $+5$ and the left-mover at $-3$, on the original background phase with ordered read $(x_{23},x_{24})$. A further control is that step 1, applied to the accepted case, must reproduce its tick-3 and tick-4 rows from the stated input. If it does not, the reduction is void.

## Decision rule and stops

1. Any wire value outside $\{-1,0,1\}$ at a tick $t\le23$ excludes the confined 24-tick timing operation for $d=8$. It does so for its whole class only as far as step 1 reaches. Report the first such tick and its sites, and stop.
2. If every value stays ternary, require at tick 24 equality on the entire ordered pair of slices with one right template at odd $m_+>1$ and one left template at odd $m_-<1$, with disjoint supports, on $B_0$ elsewhere. A wake, missing packet or wrong phase defeats the operation. Clean continuation needs the separated-neighbourhood argument of the accepted plan, item 3. Without it, record only the finite-time match.
3. Report $d_+=m_+-5$ and $d_-=-3-m_-$. Two zeros mean transparent passage, which is not an interaction. A nonzero value under item 2 is a conditional outward shift, read at a fixed downstream odd site as $3d$ ticks earlier.
4. Stop and put the matter to the owner if the table cannot be closed by hand, or if deciding the family would need any member beyond $d=8$ and the step-1 reduction.

A favourable outcome gets the hardest check. A nonzero shift is accepted only after an independent hand recomputation of every row from tick 0 and a check of the full slices, not just the peaks.

## What it would and would not establish

Together with the accepted result, and within step 1's reach, the unit classifies confinement for every same-wire head-on encounter of two E1 W1 packets. A confined nonzero shift would be the first verified case of one line signal changing another's timing with the sector restored. It would still not be the off-line transfer that UNIV-1 names, nor a turn, gate, fan-out, circuit or universality. Endpoints cannot identify which packet took which path, or a detector event. An exclusion holds only for these templates on this background. The unit uses no new premise, code or search, edits no manuscript, and does not produce or launch packets (#1597). Holds on P1–P3, PLANAR-TURN, NU9-CHECK and PM-D5 stand. Paper execution and numerical work are separately gated. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** #1461 asks whether the native rounded rule can host universal computation. The unit would decide whether the one remaining same-wire head-on contact of the supplied W1 carriers can supply a restored, presence-conditioned timing interaction, or whether that route is closed for these carriers.
