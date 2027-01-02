# Brief given to the investigators
Three investigators worked independently from files only. They did not read each other's work. An opponent came afterwards. Instructions about tools and places are left out here.

## Object
Rounded cubic rule on Z^3. Values 0..q-1, two slices:
  X_{t+1}(r) = ( R(sum of the six nn X_t) - X_{t-1}(r) ) mod q,   R(m) = floor((m+1)/3).
Reversible (same rule backwards), nearest neighbour, bipartite: cells with x+y+z+t even never influence odd ones, in either direction.
Displacement form about a constant c while nothing wraps: d_{t+1} = R(sum d_t) - d_{t-1}, R odd on integers, |R(m)-m/3|<=1/3.
THIS rule is the only primary target. A changed rule or extra assumption is named in the first line of the result.

## The overall question
Does this rule have a background that at the same time (1) lets signals travel, (2) lets signals act on each other or on a memory, (3) recovers from errors or contains them?

## Known facts (claims to use or re-verify, not to repeat)
- Two unit errors two sites apart on an axis on one slice in the flat background (q=8, c=3) grow: 42 changed cells at tick 20, 9410 at 80, 44006 at 120, 130792 at 160 (reach 3/21/34/45). Same size at q=7, 20, 1000. One unit error on one slice blinks for ever on its site. Random unit errors at density 0.01 melt a 96-cube by tick 150, density 0.001 by about 300.
- q=2: a disturbance never crosses a flat coordinate plane [Lean]; insulated two-layer slabs; a one-column wire carries any bit stream [Lean]; no signal passes sideways.
- q>=2: no finite region of changed cells can keep out all outer disturbances; q>=4: no finite region keeps an exact record in arbitrary surroundings beyond a time set by its size [Lean].
- A periodic background whose weak-field response is isotropic forces some one-cell errors to grow without bound [paper proof, see #2122].
- Noise heats up: a wave is lost after a time of order q^2.
- A prepared device (four oscillators on a line x+y=0, infinite sheet) at q=8, c=3 does one observation cycle and resets exactly [Lean]; 9 of 30 single unit errors spoil it; a sheet of finite width K fails after 25/49/95/173/239 ticks for K=4/8/16/32/48.

## Method: BFS, then DFS, then Lean
Breadth: list several genuinely different routes, spend a little on each, note verdicts. Depth: push the most decisive one to a complete construction or a proof. Try to break every favourable result (all one-cell errors, all pairs in a stated neighbourhood, other phases, full 3-D replay). Each positive find needs a failing control and a second, independently written program. Negative results are as valuable as positive ones. "Stable" always states the class of errors, the box and the time, or it is a theorem. Never call "proved" what is only computed.
Tags: [Lean], [proof] on paper, [finite] exact finite computation, [numerical], [reading] interpretation.
Keep apart PREPARED structures (put in by hand) and structures the DYNAMICS maintains or produces. List every resource: preparation, timing, clean space, incoming pulses, free cells, outgoing carriers; say whether each is finite, and where discarded information goes (the rule is reversible, so an erased error must leave somewhere).
Premises of OI are not changed; A1 (a retired premise) is not used.
