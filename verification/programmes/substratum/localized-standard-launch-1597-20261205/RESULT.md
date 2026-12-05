# #1597 — The two feed banks write into the plaquette and then interrupt its cycle

Both prepared feeds produce a local write in the initially blank target. The first produces the intended ordered two-slice phase at tick 0 and follows the next two phases. At tick 3, two residual bank excitations drive two corners to deviation $-2$. The second feed reaches $-2$ at the other two corners on tick 2. Either value lies outside every phase of the isolated period-six standard. Neither trial forms the required prelaunch cycle within ticks 0–8. The launch pulse is still outside the causal past of these failures. [Accepted plan](https://github.com/amaybaum/incompleteness/blob/75cc723d3b63b279b3b5cc21af2820b31a632255/verification/programmes/substratum/localized-standard-launch-1597-20261205/PLAN.md) · [Execution authorization](https://github.com/amaybaum/incompleteness/issues/1597#issuecomment-7441143266)

## Local calculation on the native rule

Keep the plan's $Q$, its constant background $32768$, the labelled order $A,B,C,D$, and its two initial slices. Write $a=(1,0,0,1)$, $b=(0,1,1,0)$, and $0$ for the blank word. Let $U_t$ be the word on the target square at $x=0$. The two bank squares at $x=\pm1$ have the same word $V_t$ in the local calculation. For the two neighbours of each corner within its square let $M$ be the neighbour-sum map, so $Ma=2b$ and $Mb=2a$. On all inputs used below the centred integer update is exact, with $G(s)=\lfloor(s+1)/3\rfloor$ applied separately at each site. Thus $G(0)=G(\pm1)=0$, $G(2)=G(3)=G(4)=1$, and $G(-2)=-1$. The core and bank updates through the stopping ticks are

$$
U_{t+1}=G(MU_t+2V_t)-U_{t-1},\qquad
V_{t+1}=G(MV_t+U_t)-V_{t-1}.
$$

The external-neighbour terms vanish on these steps for a geometric reason. Every exterior site has at most one neighbour in the rectangular block of three squares. The only sites that can also touch the rail are $(j,1,0)$ for $j=-1,0,1$. Where the rail and the facing corner both contribute, their deviations are $-1,+1$ at tick $-1$ on the odd bank planes, and $-1,+1$ at tick 0 on the central plane. In all other inputs through the respective stops the absolute sum at the gap is at most one. Its two initially blank slices therefore stay blank. The rail away from the ends has its published blank-background sequence: positive on odd sites at $-3$, blank at $-2$, negative on odd sites at $-1$, negative on even sites at 0, blank at 1 and positive on even sites at 2. No exterior site with only one perturbed neighbour can activate before the first nonunit core value. This establishes the reduction only as far as needed for each feed. [One-step confinement](https://github.com/amaybaum/incompleteness/blob/babf65bd61f599c017d08a6407fc3358e57e7fb8/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L210) · [W1 rail and finite propagation](https://github.com/amaybaum/incompleteness/blob/babf65bd61f599c017d08a6407fc3358e57e7fb8/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L289)

| Tick | $\alpha$ core $U$ | $\alpha$ bank $V$ | $\eta$ core $U$ | $\eta$ bank $V$ |
|---:|---:|---:|---:|---:|
| $-3$ | $0$ | $-a$ | $0$ | $0$ |
| $-2$ | $0$ | $0$ | $0$ | $b$ |
| $-1$ | $0$ | $a$ | $b$ | $a$ |
| $0$ | $a$ | $b$ | $a$ | $0$ |
| $1$ | $b$ | $0$ | $0$ | $-a$ |
| $2$ | $0$ | $-b$ | $-2a$ | $-b$ |
| $3$ | $-2b$ | $-a$ | stopped | stopped |

For $\alpha$, $G(2a)=a$ writes the diagonal pair at tick 0. At tick 1 the isolated core would receive $2b$, while the prepared apparatus gives it $4b$. Rounding gives $b$ in either case. The empty core at tick 2 also matches the reference, but each bank now contains $-b$. At $B,C$ the next update gives $G(-2)-1=-2$. For $\eta$, $G(2b)=b$ writes the other pair at tick $-1$. Its intended phase at tick 0 has ordered slices $(b,0)$. The actual pair is $(b,a)$: the four positive inputs give $G(4)=1$, and the earlier core was blank, so there is no earlier $+1$ to subtract. When both adjacent banks contain $-a$ at tick 1, the update at $A,D$ gives $G(-2)-1=-2$ at tick 2.

## Controls and scope

- **Rest references.** The isolated four-site control, starting from $(0,a)$, has current words $a,b,0,-b,-a,0$ in order. The isolated one-site control has period four. These are supplied positive controls for the update. Every six-tick return interval contained in ticks 0–8 begins at 0, 1 or 2. Each contains tick 3 for $\alpha$ and tick 2 for $\eta$, so a different common phase offset cannot rescue formation. [Published plaquette and single-site controls](https://github.com/amaybaum/incompleteness/blob/babf65bd61f599c017d08a6407fc3358e57e7fb8/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L329)
- **Delivery controls.** Removing either bank leaves a single unit input per target at the first write. It gives $G(1)=0$ at $A,D$ on tick 0 for $\alpha$, and at $B,C$ on tick $-1$ for $\eta$. With both banks blank, both rail branches leave the core blank throughout the matching window. The finite rail ends lie outside its backward cones. The nearest live-pulse change on the current initial slice is at $x=-12$ at tick $-2$; the changed previous entry is at $x=-13$ at tick $-3$. Even by tick 8 their radius-one cones have not reached the core or its nearest contact drives. The table therefore applies to the live and disabled trials alike.

The first unmet physical requirement is sustained rest formation from these specified inputs. Four nonzero donor entries per tag, their placement and phase, the background and the finite rail are prepared resources. The native interaction writes into blank sites, and the later native return from the banks interrupts their cycle. Spatially separated recoil would have been allowed. Here the residual excitations remain adjacent and their influence is explicit.

**Launch, sustained motion and material identity are unreached.** The accepted tracking rule starts only after a complete prelaunch cycle. No post-release velocity or internal period was measured. The reference period and the transient phase matches do not supply an independently readable material clock. There is no surviving tracked receiver on which to test readiness, phase transfer and later readback. These conclusions concern the stated feeding geometry, stock and time window. Physical measurement sourcing remains **NOT PASSED**.
