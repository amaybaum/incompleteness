# The head-on W1 encounter first leaves the wire at tick five

With both prescribed packets present, the scalar at the centre of the wire reaches $c-2$ at tick 4. At tick 5 each of its four transverse neighbours reaches $c-1$. The wire was quiet off its axis through tick 4. This first leak excludes the confined 24-tick timing operation for this encounter. [Accepted plan](https://github.com/amaybaum/incompleteness/pull/1780#issuecomment-7440644342) · [Execution decision](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7441143266)

## Inputs and free controls

Use the rounded six-neighbour rule at $q=65536$ and write $y_t=x_t-c$ with $c=32768$. On the infinite wire $(x,0,0)$, the input background has $y_{-1}=-1$ at odd positions and zero at even positions. The current slice $y_0$ and both slices off the wire are zero. A right-moving packet centred at $m=-3$ replaces the previous value there with $+1$ and sets the current values at $-4,-2$ to $-1,+1$ respectively. Its reflection centres the left-moving packet at $+3$, with current values $+1,-1$ at $+2,+4$.

The empty wire has period six. Each solo packet returns under native evolution to its complete two-slice template translated two sites per six ticks, with the exterior at $c$. Thus the three controls at tick 24 are the empty background, the right-moving template at $+5$ and the left-moving template at $-5$ respectively, all on the original background phase and with ordered read $(x_{23},x_{24})$. These controls reuse UNIV-1 E1 and its mirror on the infinite line. [E1 definition](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/checks/univ_checks.py#L249) · [Propagation and confinement](https://github.com/amaybaum/incompleteness/blob/1af0795e950cc06d7668b5ff425394394374d1a9/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L289)

## Joint recurrence

Put $H(s)=\lfloor(s+1)/3\rfloor$. Removing the common $6c$ from the neighbour sum gives $y_{t+1}(p)=H(\sum_{r\sim p}y_t(r))-y_{t-1}(p)$. All deviations below lie between $-2$ and $+1$, inside the native representative range after adding $c$.

The joint input is symmetric under $x\mapsto-x$. A wire slice has active positions of the parity of its time. The other parity stays zero by the recurrence while the exterior is quiet. At an active output site on the wire, apply $H$ to the sum of the left and right previous-tick neighbours and subtract the value at that site two slices back. For ternary neighbours the kick is their common sign if both have the same nonzero sign, and zero otherwise. At $x=0$ the neighbours have equal values by reflection.

The table gives the entire on-wire slices by hand. Columns list active sites in increasing order on the nonnegative half-axis, starting at $x=0$ for even ticks and $x=1$ for odd ticks. The last column applies to every remaining active site. Reflection supplies the negative half-axis.

| Tick | First active site | Second | Third | All later active sites |
| ---: | ---: | ---: | ---: | ---: |
| $-1$ | -1 | +1 | -1 | -1 |
| 0 | 0 | +1 | -1 | 0 |
| 1 | +1 | -1 | +1 | +1 |
| 2 | +1 | -1 | +1 | +1 |
| 3 | -1 | +1 | 0 | 0 |
| 4 | -2 | +1 | -1 | -1 |
| 5 | +1 | -1 | -1 | -1 |

For example, $y_1(1)=H(0+1)-(-1)=1$ and $y_1(3)=H(1-1)-1=-1$. These give $y_2(0)=H(2)-0=1$ and $y_2(2)=H(1-1)-1=-1$. Hence $y_3(1)=H(1-1)-1=-1$. Both neighbours of the centre now have value $-1$, so

$$
y_4(0)=H(-2)-y_2(0)=-1-1=-2 .
$$

A site off the straight wire has at most one wire neighbour. As long as the preceding two exterior slices are zero and the current wire values are ternary, $H(-1)=H(0)=H(1)=0$ keeps the next exterior slice zero. The rows through tick 3 establish this induction through tick 4. At tick 5 a transverse neighbour of the centre has just the one contribution $-2$ and its own tick-3 value is zero. Its deviation is $H(-2)=-1$. The four sites are $(0,\pm1,0)$ and $(0,0,\pm1)$. Every other off-wire site still reads at most one ternary wire value and stays at zero. Together with the last two rows, this specifies the complete ordered lattice state at the first failure.

## Scientific scope

The two freely moving packets can therefore interact strongly enough to excite sites transverse to their prepared line. Confinement at every tick was required even if an excitation later returned. The stopping condition is met at tick 5. The subsequent joint state, eventual recombination, exit displacement, arrival times and clean outward reuse remain undetermined. The result concerns this initial separation, phase, wire and pair of E1 packets. Other collisions, circuit composition, native universality and physical preparation remain open. Physical measurement sourcing remains **NOT PASSED**.
