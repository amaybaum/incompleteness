# P1 • What the enclosing patterns cause and how often they occur

26 December 2026 UTC. One fixed 64-site enclosing region, the integer cube from −1 to 2 without O, plus 3I. Two entries per site. Binary N1 runs everywhere. There are no external writes, starts at invented boundaries, free search or independent clock. Symbols and earlier proofs come from the accepted #868 records, specifically analysis/PHYSICAL.md, formal/N1.lean and bounds/Enclosing.lean. The one-sided 7/32 to 25/32 bound is retained only for its original early data.

## 1 • Trigger and occurrence

Write O for the origin, I,J,K for the positive unit axes and N(P) for the six neighbours of P. Put R=I+J. Each site at t+1 is its bit at t−1 XOR F of the sum over its neighbours at t. Here F is one only at 2,3,4. The unfiltered independent fair starts on −1,0 give independent fair values at any two consecutive slices by conditioning on the earlier current slice and applying fixed flips to fresh previous bits. This is a distributional fact. It grants no internal ability to reset an entry.

X=O[2] and Y=O[3] are independent fair. I[1] is high on 1/2, effective high on 5/32, ineffective high on 11/32 and absent on 1/2 of all trials. The last three disjoint rows put, respectively, 5/128, 11/128 and 1/8 on **each** word. The other five neighbours must sum to 1 or 4 for sensitivity. O[0] still masks X and Y has separate colour. All archived patterns lie wholly in the absent group. The high trial is not their trigger.

For each word x,y the pattern Kₓᵧ uses I[−1]=x and I[0]=y. At 0 the three negative neighbours and J are one, K is zero, 2I is one and I±J, I±K are zero. At 1 all six neighbours of O are zero, 2I,2J,2K hold 1,0,0, and exactly the three doubly negative unit diagonals are one among the twelve. The omitted O[0] is forced to x by 0=I[1]=x XOR F(1+O[0]). Conversely these cut restrictions with O[0]=x imply I[−1]=x.

| Initial block on the fair cut 0,1 | At 0 | At 1 | Probability per value |
|---|---|---|---|
| Even, containing X | O, 2I, I±J and I±K | Six neighbours of O | 2⁻¹² |
| Odd, containing Y | Six neighbours of O | Three positive double steps and twelve diagonals | 2⁻²¹ |

Each factor depends on only its own target value. Recombination on this cut is valid back to −1 because each previous bit is its next bit XOR the same F in its own colour. The four disjoint products each weigh 2⁻³³. If w=O[1], each negative neighbour of O at tick 2 is 1 XOR F(2+w+u)=0 for its own free exterior bit u at the corresponding negative double step on 1. The three positive neighbours at 2 are y XOR w, 1, 0. Hence X=x and Y=w XOR F(1+(y XOR w))=y.

Let A and B be the unions over both target values of the first and second projections. For either intended parity p the complete attempt counts below refer to the analyst's event. Recognition of these cases within the apparatus has not been established.

| Event | Probability | Contribution for a specified word x,y |
|---|---|---|
| Both projections, intended parity | 2⁻³² | 2⁻³³ if x XOR y=p, else zero |
| Both, crossed parity | 2⁻³² | 2⁻³³ if x XOR y≠p, else zero |
| A only | 2⁻¹¹(1−2⁻²⁰) | 2⁻¹²(1/2−2⁻²¹) |
| B only | 2⁻²⁰(1−2⁻¹¹) | 2⁻²¹(1/2−2⁻¹²) |
| Neither | (1−2⁻¹¹)(1−2⁻²⁰) | (1/2−2⁻¹²)(1/2−2⁻²¹) |

Each word totals 1/4. Any single sorted class excludes 1−2⁻³² of all trials. The joint unsorted occurrence of any of the four patterns excludes 1−2⁻³¹. No rate for an actual extra eligibility mark or later physically selected subset follows.

## 2 • Causal controls on the primitive starts

Compare actual solutions with altered starting bits and all other −1,0 values fixed. These are supported histories. Their existence does not give the apparatus the means to choose between them.

- **Incoming X paths.** On every Kₓᵧ, I[−1] predicts X. Flipping only I[−1] changes I[1] to one. The sum at O is then one and X remains fixed. The path from this bit through I[1] has no net effect on X here. Flipping both I[−1] and J[−1] instead raises two neighbours, changing X with Y fixed. This latter history falls outside the four patterns. It demonstrates incoming joint sensitivity of two same-colour inputs. It does not turn the high input into a successful pattern trigger.
- **Incoming Y paths.** Flipping I[0] at fixed −1 always toggles O[1], as the other five neighbours of O on 0 sum to four. It can also change the five remaining neighbours of I on 1. Restricting to completions where none of those five changes leaves all six tick-2 neighbours of O unchanged, since I[2]=y XOR w and both arguments toggle. Consequently Y flips by the O[1] path. The alternative stays in Kₓ,₁₋ᵧ. This case has conditional probability 1253/8192 within **each** Kₓᵧ. Flipping O[−1] as well on these same completions fixes O[1] and changes only I[2] among the six tick-2 neighbours. Y then flips through the I[2] path. These controls distinguish the two causal routes to the same output. No free manipulation of O is assumed.
- **All completions for the single I[0] flip.** To compare with the unperturbed pattern, the other five sites of N(I) besides O can change at 1 exactly when their respective sums excluding I at 0 are 1 or 4. The union of those argument sets minus the fixed cut entries has 13 sites. They are 3I, the four 2I±J,2I±K, the four I±2J,I±2K and the four I±J±K. They are fair and independent conditional on Kₓᵧ. Neither the other unknown bits nor an imposed exterior are needed. Group the 8,192 assignments by their five changes, retaining all 32 masks. For each mask recalculate all six neighbours at 2 and O[3] for each of the 16 possible O[1] and negative exterior completions. X remains fixed by colour. This covers exactly 131,072 equally weighted assignments per pattern. Changed histories with any of the five changes leave the early pattern set.

| Initial word | Y unchanged | Y changes, some tick-2 neighbour changes | Y changes, no tick-2 neighbour changes | Conditional frequency of a Y change |
|---|---:|---:|---:|---:|
| 00 | 73,526 | 16,974 | 40,572 | 28,773/65,536 |
| 01 | 58,674 | 31,826 | 40,572 | 36,199/65,536 |
| 10 | 73,526 | 16,974 | 40,572 | 28,773/65,536 |
| 11 | 58,674 | 31,826 | 40,572 | 36,199/65,536 |

These are conditional *causal contrasts on alternative starts*, distinct from success rates or physical settings. The two frequencies have mean 32,486/65,536 under either sorted class. They must not be applied to a different selection. For each row the unfiltered mass of a column is its count multiplied by 2⁻³³/131,072. An unperturbed occurrence produces its word with certainty. The intervention control does not define or physically identify accepted trials.

## 3 • Reproducibility and boundary

The code snapshot audit01.py and its original audit01.log cover the 64-site footprint, both colour counts, four words times 16 relevant completions, example complete local starts, and full I[0] contrast using the grouped reduction. For the example with no extra changes it completes the free tick-0 sites by ones except I+2K, taken zero. It reconstructs the necessary −1 entries using the exact inverse at the covered sites. Unused exterior values extend freely. The general counts sum over the stated 13 free entries. audit02.py and its log cover the independent finite logic controls in PHYSICAL.md. Commands ran from this folder with labels enclosing-audit01 and enclosing-audit02 through the run meter. No Lean build or other mathematical executable was run by this author. Both commands passed on their first run.

The controls show natural production of words and genuine incoming sensitivity. The exact eligibility used for the counts remains an external grouping. I[−1] and I[0] encode the two contents, so treating them as a combined available tag would assume a physical readout. Their presence alone supplies neither parity choice nor an accessible extra route label. No parallel outside investigation, empirical source or literature was used.
