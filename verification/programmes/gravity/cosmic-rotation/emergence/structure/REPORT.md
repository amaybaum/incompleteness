# B2: a structured vacuum for the rounded rule

Rule: X_{t+1} = R(sum of six neighbours) - X_{t-1} mod q, R(m)=floor((m+1)/3). "Unit" means one level. S is the neighbour sum.
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading].

## 1. Answer
1. Yes, for a limited range. There is an explicit exact vacuum with only three adjacent levels, period four in time, on which smooth one-level waves travel at 1/sqrt3 in all five directions tested. Speed is right to about 1% and damping is below resolution.
2. The range is finite at fixed q. Rounding noise heats every such medium, and wrap-around then kills the wave after about 0.2 q^2 ticks. So q=12 carries wavelength 24 well, 48 partly and 96 not at all.
3. The pattern need not be special. Almost any disordered low background works, and flat space melts by itself into such a medium once the disturbance is dense enough.
4. Isotropy and robustness exclude each other in a periodic vacuum (proof). A vacuum that carries weak waves isotropically must let one-cell errors grow without bound.
5. For guided signals the answer is different. At q=2 a wire one cell wide in empty space carries an arbitrary bit stream at one cell per tick, exactly and for ever [Lean], and nothing inside it leaks out.

## 2. Results
| | Statement | Status | Weakest point |
|---|---|---|---|
| A | A bounded integer field obeying the exact lattice wave equation has no long-wave content except along the four body diagonals. Bound on "long": all angles below pi/210, whatever the amplitude | [proof]; key lemma [Lean] | Needs exactness; says nothing about approximate waves |
| B | Isotropic dilute response on a periodic vacuum forces unbounded one-cell damage | [proof] | Weak-density limit is taken before the long-time limit |
| C | Code vacuum: exact, three levels, arbitrary signs, residues equally likely | [Lean], [proof] | Infinite prepared pattern |
| D | Correct wave law on it in five directions, q=32, wavelengths 32 to 72, about one period | [numerical] | One period; amplitude one level |
| E | Life about 0.2 q^2 ticks | [numerical], q=12 to 32 | Few q; the mechanism is not a proof |
| F | Flat space is metastable: one unit error blinks, two of them two cells apart grow | [finite] to 64 ticks | Growth for ever not proved. Investigator D found the same independently |
| G | Wave noise in a cube of side one wavelength is about 0.1 level for every wavelength | [numerical], with estimate | Wavelengths 24 to 72 |
| H | 1-cell wire at q=2, free bit stream, speed 1 | [Lean] | Errors inside it, or adjacent to it, garble it |
| I | 1-cell wire in flat space at q=8 (and any q>=3), speed 1/3, three levels | [finite] | Single pulse only; bigger errors can leak |

## 3. Statements and proofs

**A. Exact integer waves are diagonal.** Let d(t,r) be integer, |d|<=M, with 3(d_{t+1}+d_{t-1}) = sum of six neighbours of d_t everywhere. Write frequencies as theta=(w,k1,k2,k3) in (-pi,pi]^4. Then every theta in the spectrum of d with all |theta_j| < pi/210 satisfies k_i = +w or -w for i=1,2,3.

*Proof.*
1. (Dilation, Lean `dilate`, `wave_dilate`; idea of Kari and Szabados.) Let P be a prime above 12M. Let L be the operator with coefficients 3,3,-1 (six times) and L_P the same with all steps multiplied by P. Shifts commute, so L^P = L_P mod P. Hence P divides L_P d. But |L_P d| <= 12M < P, so L_P d = 0. Repeating, L_n d=0 for every n whose prime factors all exceed 12M. This includes n = 1+mK for all m>=0, K the product of the primes up to 12M.
2. Put F(theta)=3cos w - cos k1 - cos k2 - cos k3. If F(n theta) is not 0 for one such n, then 1/F(n .) is smooth near theta, so d has no spectrum there. So on the spectrum F((1+mK)theta)=0 for all m>=0. The closure of {mK theta} is a closed subgroup H, so F=0 on theta+H. Let H0 be its identity component. H0 is divisible and of finite index, so theta = tau+h with h in H0 and tau of finite order. F=0 on tau+H0.
3. Suppose H0 is not a point. Take a line in it with velocities (a0,a1,a2,a3). If a0 is not 0, 3cos(tau0+a0 s) must equal a sum of three unit cosines for all s. That needs all three to coincide with cos(tau0+a0 s), so k_i=+-w. If a0=0 for all lines, the moving cosines must cancel among themselves, in a pair or a triple. Then some cos k_i<=0 and |k_i|>=pi/2, excluded.
4. Suppose H0 is a point. Then theta has finite order and 3z+3/z - sum(x_i+1/x_i)=0 is a vanishing sum of at most eight roots of unity. Split it into minimal vanishing parts. By Mann's theorem the ratios inside a part have order dividing 2*3*5*7=210. All phases are below pi/210 in size, so ratios differ by less than 2pi/210 and must be 1. Each part has equal roots, so each 3 is matched by three of the -1 terms, and k_i=+-w. QED

*Uses.* (i) Four diagonal families f(x+-y+-z -+ t) with any integer profile are exact on any background while nothing wraps [Lean `diagonal`, one family; the others by reflection]. Theorem A says there is nothing else at long wavelength.
(ii) A mean over finitely many runs, or a fixed finite local average with rational weights, is a bounded integer field after scaling. So no such mean can obey the isotropic wave law exactly at all sites and times. Isotropy can only be approximate.
(iii) The constant pi/210 is crude. Up to order 60 the nearest other solution is at pi/2 [finite].

**B. Isotropy forces damage.** Take a background periodic in space and time, with N phases. Edit one cell and let D^j_t be the exact difference for phase j. Let G_t be the mean over j. This is the response per unit density in the dilute limit. Suppose for every vector K, as t grows, the sum of G_t(r) exp(-iK.r/t) tends to A cos(c|K|) + B sin(c|K|)/(c|K|), with A,B not both 0 (for a kick, divide by t first). Then the damage of some phase has unbounded diameter.

*Proof.* Suppose all diameters stay below l. Up to translation there are finitely many local states, so each D^j is eventually periodic up to a shift: it moves with a fixed mean velocity v_j. Along a fixed residue of t the limit is a finite sum of w_j exp(-iK.v_j). For a kick, division by t gives 0, a contradiction. Otherwise put K=s n. The sum of w_j exp(-is v_j.n) equals A cos(cs)+B sin(cs)/(cs) for all s>0. Letting s grow, uniqueness of almost periodic functions gives A=0 unless some v_j.n=+-c. A finite set of v_j meets this only for n on finitely many circles, so a generic n gives A=0. The finite sum then tends to 0, so it is 0 and B=0. QED
For a kick with levels bounded by q the count is explicit: at least about A't/q cells must differ at time t, where A't is the mean charge.

**C. Code vacuum.** Let D be the cells with x+3y+5z = 0 or 1 mod 12. Each site has exactly one neighbour in D, because +-1,+-3,+-5 and the same plus one fill Z_12 once. Put arbitrary signs u,w in {-1,0,1} on D, zero elsewhere. Then c+u, c+w, c-u, c-w, repeated, solves the rule for every q with c-1,c,c+1 inside 0..q-1 [Lean `perfect`, `code_vacuum`].
*Proof.* S-6c is one sign, so R(S)=2c.
With independent fair signs only 1/9 of all cells differ from c, yet S mod 3 is exactly uniform at each site. Hermite's identity R(S-1+m)+R(S+m)+R(S+1+m) minus its value at m=0 equals m [Lean `dither`]. So the mean response over the first tick is exactly the linear one. Later ticks are correlated and only approximately linear.
More generally any two patterns with |neighbour sum|<=1 give a period-four vacuum. Annealing finds disordered ones with balanced residues at once (16^3 and 32^3).

**G, estimate.** If residues are independent and uniform, rounding adds noise of variance 2/27 per site and tick. For the local variance this gives growth 1.5164/27 = 0.0562 per tick (1.5164 is Watson's constant). Measured: 0.057 over 120 ticks. In a cube of side lambda after one period, the difference of two runs has mode noise near 0.14. Measured: 0.09 to 0.11, with no trend. In three dimensions the size of the box and the longer time cancel. [heuristic + numerical]

**H. Wire at q=2.** On the z axis put w(t,z)=1 if z-t = 2,3 mod 4, and (t+p(z-t)) mod 2 otherwise. All other cells are 0. For every bit sequence p this solves the full three-dimensional rule at q=2 [Lean `wire`]. The bit p(n) is read at distance d at tick d [Lean `read`].
*Why nothing leaks.* An empty cell has at most one wire neighbour, so its S is 0 or 1 and R=0. The same argument shows that anything put in a rectangular rod, or box, in empty space stays there for ever. (Intersect half-spaces in Investigator D's `confined`.)
- Capacity: two bits per four ticks. Wires may lie side by side if no outside cell touches two of them, e.g. offsets (2,1), (2,2), (3,0). Offsets (1,1) and (2,0) fail [finite].
- With p=0 the quiet medium has period 4 in z and t and (on even cells) is its own mirror image. Single pulses then run either way. Opposite pulses pass through each other and come out four ticks late [finite, two placements inspected].
- This answers the coordinator's question positively: finite cross-section, errors confined to the rod. It does not contradict D5, which excludes media that are static and uniform along the wire.

**I. Wire at larger q.** In flat space b, put (-1,-1,1) now and (-1,1,-1) one tick earlier along z, repeated. Adding +1 at a cell with value -1 at z=1 mod 3 makes a pulse. It moves one cell per three ticks with alternating sign, using levels b-1..b+1 only. Checked in 3-D at q=3 and q=8 for 72 ticks. No wrap occurs for any q>=3 with b-1>=0 and b+1<=q-1. The state repeats up to a shift after six ticks, so it lasts for ever.

## 4. Measurements, controls and negative results

**Set-up.** Add +1 or -1 at random with mean cos(k.r) on both slices, run with and without, take the signed difference and project on cos(k.r). Fit exp(-gt)(A cos wt + B sin wt). Ideal: w equal to the lattice value w0, A=1, B about 0.
| Code vacuum, q=32 | (1,0,0) | (1,1,0) | (1,1,1) | (2,1,0) | (2,2,1) |
|---|---|---|---|---|---|
| wavelength | 60 | 51 | 55 | 38 | 32 |
| w/w0 | 1.000 | 1.000 | 1.005 | 0.995 | 1.000 |
| A, B | 0.98, 0.09 | 0.98, 0.08 | 0.97, 0.09 | 0.98, 0.04 | 0.97, 0.03 |

The annealed vacuum gives 1.000, 1.000, 1.000 at wavelengths 64 to 68 (120 ticks).

**Path-length control.** The speed is the same in the code vacuum, the annealed vacuum, random starts and melted flat space. So these media add no measurable delay or direction beyond path length. I found no medium effect other than noise.

**Range at fixed q.** q=12, response at half a period (ideal -1): -1.00, -0.96, -0.73, 0.00 at wavelength 12, 24, 48, 96. Departure from the no-wrap run by 0.25 happens at t/q^2 = 0.28, 0.21, 0.21, 0.20 for q=12, 16, 24, 32 (random start); 0.31 to 0.22 for the annealed vacuum. q=8 is worse. At the end all levels are equally likely, and that state carries nothing: the response is below 0.03 after eight ticks.

**Melting time** (time until half the cells differ, 48^3, q=32, error density 0.01, 0.001, 0.0001):
code vacuum 15, 30, 50; annealed 15, 25, 35; flat 55, >400, >400. (D sees 0.001 melt a larger flat box by about 300.)
One wrong cell in the annealed vacuum changes 12,000 to 13,000 cells by tick 40 (q=16). The pattern does not re-form. The wave survives this melting, because the melted state is also a good medium until it wraps.

**Weak density.** With only 3 to 10% of cells edited the speed is still right (within 1.5%), but the response is not that of the applied displacement. An extra kick appears: B = -0.45, -0.65, -1.03 at wavelength 24, 36, 60, density 0.1. So B grows with wavelength. The speed is universal, the coupling is not. Below about 0.1 level a single run is lost in noise, whatever the wavelength.

**Flat background.** "Flat freezes long waves" holds only for very dilute disturbances. At density 0.001 the response blinks 1,-1,1,-1. At 0.03 and above clusters melt the medium within tens of ticks, and the wave then has the right frequency (1.00 to 1.01) with a history-dependent amplitude and phase.

**Balanced residues are not enough.** I searched all backgrounds X=f(ax+by+cz+et mod N), without wrap: N=3 to 6, 8, 9, 10, 12 with levels 0..2, and N=7 with 0..3; residue shares within 0.05 (N<=6) or 0.1 of one third. There are 29,790 parameter sets, counted with symmetry copies. None of the best-ranked had an isotropic one-cell response (listed second moments were 0 to 4 times the wave value and differed between axes). These patterns are too correlated. Backgrounds of this type that wrap were not searched. Static, period-three and period-six disordered patterns were not found by a short annealing run; this is no exclusion.

**Wire errors at q=2.** One flipped wire cell garbles a stretch of about 40 cells after 120 ticks, all inside the wire. Random errors around the wire: density 0.0001 already spoils 0 to 30% of the data after 160 ticks, and 0.001 spoils half. At 0.003 and above empty space itself fills up. Confinement is exact for a clean surround only, not fault tolerance.

**Two transverse modes.** The mean response has one scalar soft mode per parity class. I found no second one. [numerical/reading; not a full mode count]

## 5. Resources left open
- Code vacuum: infinite prepared pattern on two slices, with common phase. The signs are free, which is cheap, but D must be exact.
- Waves: prepared random edits of set mean, and a reference run without the wave for the difference. A real observer has no reference run and sees the 0.1-level noise too.
- Wire: infinite along z. The "medium" is itself a co-moving train that a source must feed. Receiver knows phase and alternation. q=2 is special (minus equals plus); the q=8 wire has no stream code yet.
- Wave tests used periodic boxes and at most about one period.

## 6. Meaning for the other questions and for OI [reading]
- Isotropic wave motion emerges from the rounded rule without a tuned vacuum. It is the behaviour of a disordered phase, and flat space is not needed.
- At fixed q that phase is transient. If the 0.2 q^2 law extends, a wave of wavelength lambda needs q at least of order the square root of lambda. OI at fixed small q then has no long-wave limit of this kind. This is an extrapolation from q<=32.
- Theorem A closes the search for exact dithered light at long wavelength outside the diagonals. Theorem B closes "isotropic and self-protecting" for dilute edits on periodic vacua. Aperiodic vacua are open.
- Optical rotation: these media are scalar and show none.
- Circuits: use the q=2 wire. It is exact, one cell wide, and leaves the surround clean.

## 7. Best next step
Build a gate and a source for the q=2 wire. Any finite box in empty space is closed, so a source, bend and crossing can be searched box by box, exhaustively. The four-tick delay when two pulses cross is a ready-made interaction.
For waves: prove or refute the q^2 law, starting with whether some invariant state of the wrapped rule is not uniform.

## Files
check.py (all claims marked finite plus the main measurements, about 30 s), Vacuum.lean (Mathlib), Wire.lean (core), wave.cpp, single.cpp, nucleus2.cpp, find3d.cpp, rod.cpp, wire.py, wire3.py, fit.py, extra/ (longer scans quoted above).
