# #1913 · Independent review of first arrival and wake clearance

I reviewed [the result](RESULT.md) in #1923 at author commit `34e96409cf4f009446772fb20863ed7077176ce2`. Its SHA-256 is `4168c0dfc4cd259095e694d910298a79fb6e3167299a39d3b0ff696a404ac113`. The [frozen plan](PLAN.md) and [signed plan review](PLAN-REVIEW.md) match the execution freeze.

**Goal link (§A.47).** For #1913, what must a finite excitation regenerate to reach new planes and clear its wake on blank Q, and what must escape if an isolated K2 forms?

**Verdict.** I recommend the result as stated for separate owner acceptance. I found no material defect in the paper derivation. All prescribed controls pass.

## Dependencies and controls

I checked the unsigned rule against UNIV-1, the isolated input against MQ1, the square cycle against S3 and the preparations and separation assumptions against #1920. The four-site cap plays no role in the new bounds. The finite-description argument cited from #1921 is proved directly here. The W2 comparisons use the prepared line of #1918 and #1919. No kernel result for the new bounds is claimed.

- K2 departs from independent evolution at the second tick and returns in six. Opposite signs cancel at the bridges. Both stay ternary. The three companions of the central $+2$ cover its six neighbours in disjoint pairs and lie four steps apart. The drive vanishes and the high value ties memory. All three controls have zero gains both ways.
- In the short window each triple gives a central drive of one and two unit corner outputs. Both outer slices at times $\pm2$ have central value $-1$. Thus the forward centre at $-1$ and the reverse centre at $1$ produce $+2$. Omitting either input group leaves one, while dropping a single triple member still permits two. The two-slot excess heights $0,1,1,0$ disprove conservation without wrap.
- A lone initial $+2$ reaches six sites with units and no gain. Six inputs of $-c$ give $-2c$ before reduction and zero after it.
- On W2 the relative word runs through $22,121,121$ and shifts by one. The distant wire reverses sign relative to that shift. Two such steps give the unsigned displacement two in six ticks. The infinite prepared background explains why this ternary example lies outside the flight theorem.

## Propagation and timing

Centering shifts the integer drive by $2c$. The height thresholds obey $A_{n+1}=3A_n+1$, giving maximum height eleven. Even at $-c$ the isolated neighbour loses one level and isolated memory preserves height. The gain comparison uses the reduced output. It requires joint inputs without assigning unique causation.

The whole forward half-space is blank before first arrival. Each first site therefore reads one inward neighbour of height at least two. Until a gain or either initial slot, a failed strict comparison supplies a backward step costing two ticks at the same site or one tick with at least one level gained. Time strictly decreases. Including the first inward step, at most $h(z)-1$ spatial steps are possible from source $z$, regardless of waits, ties or revisits.

One source covers at most that many distinct new planes per signed axis. Over $n$ periods initial credit enters once and all relevant outputs lie within the $nP$ updates. This allows use across phase boundaries. Reversal by $s\mapsto-1-s$ exchanges the initial slots and sends one period of centres to $-1$ through $-P$. Opposite strict height comparisons preclude a shared centre even modulo translation. The two bounds hold separately on each axis.

For positive projected drift $D$, finite translated phases and the one-step reach give first and last visits to every plane. First arrival forces maximum height $H\ge2$. A run of $H-1$ unit gaps would force $H$ isolated steps including entry to the first plane, requiring height at least $H+1$. Summing the gap bounds counts every gap $H-1$ times even when $D<H-1$. This verifies $HD\le(H-1)P$ in either time direction. The speed limits are componentwise.

## Local clearance and formation

Under the height limit of two, an earlier high input immediately behind the front would have reached the fresh plane already. Reversal gives the corresponding exclusion ahead of the wake. The required gain centres occur two ticks before first arrival and two after last passage. Transverse inputs and memory there have magnitude at most one. The rounding interval gives signed minima $2,5,8$ in order of increasing signed memory, with eight requiring full alignment.

For clearance, the first equality cancels older memory on the entire plane, including its blank sites. The lower half-space reads at most a unit. The second equality clears the remaining slot. Thereafter each facing input must stay at most unit in magnitude. Substitution gives necessity and induction gives sufficiency for the stated half-space blanks. Compatibility of every phase and exterior equation for a finite mover remains open.

Enlarging a fixed box containing the initial data and all forward gains by ten sites confines both slots. Finite coding and the inverse give exact return from preparation. Applying this to the entire autonomous residue, permanently separated by at least three steps, gives a common return with K2. Together they exhaust the field. Inverting the full history contradicts the initially blank square. This requires arbitrarily late, spatially unbounded residue gains under the stated release conditions. Adjacent donors and temporary isolation fall outside them.

Existence of a mover, carrier identity, physical production, selection, robustness and embedded access remain open. The W2 contrast change from four to five at contact and the linear Laurent matrix of ENERGY-INV have separate scopes. No physical energy, mass or momentum balance follows. I recommend no constructive successor on this evidence.

Signed by the independent non-author reviewer · 13 Dec 2026 UTC
