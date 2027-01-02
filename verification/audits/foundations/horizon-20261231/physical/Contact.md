# A one-bit physical question in the binary rounded rule

**Goal link to #2141 and #1973 M1–M4.** Can an actual pointer in the same dynamics as the data use a distant distinction? The [earlier incoming stream](../Diagonal.md) prescribed values at a site. Here one independent setting selects a bit of a finite word. That bit is written and controls the later change of a different cell. There is no intervention during the run and no decoder reading its history.

## Result

For every N ≥ 1, every N-bit word and every index j from 0 to N−1, the **same three receiver sites** work. The word occupies N sites. The question is a single excitation at one of N different sites. For fixed N and enable, the entire older slice and all equipment can be identical for all words and settings. The data sites are identical across settings. The pointer holds bit j at tick 2N+2. At tick 2N+3 the pointer is still present in the older slot and the enabled target has toggled exactly if the bit is one. With the enable off the same pointer is written but the target stays ready.

This is an exact implementation **given a prepared finite two-slice state** of the q=2 six-neighbour rounded rule of SM §4.2. Free evolution after loading implements the contact. The command is part of the initial conditions. One may fix the data pattern and then choose the marker independently before launch. This is a factorization of the physical input registers. No apparatus for loading them or choosing a distant setting after launch has been derived.

## How to build one run

Let D=2N, k=2j+2. Denote coordinates by (x,y,z). Use the binary update with s the sum of six nearest neighbours and p the value at the same site one tick earlier,

    next = (floor((s+1)/3) + p) mod 2.

For integer s this rounds s/3 to nearest. Subtraction and addition agree modulo two. Prepare both slices inside the cube of radius D+4 in maximum norm as follows. Unlisted sites in that cube are zero. Values outside the cube may be arbitrary.

| Sites | Older slice at −1 | Current slice at 0 |
|---|---|---|
| Pointer P at (0,0,0) | 0 | 0 |
| Target A at (0,0,−1) | 1 | 1 |
| Enable at (0,0,−2) | e | e |
| Prior row (i,D−i,1) for 0 ≤ i ≤ D | 1 | 0 |
| Data (i,D−i,2) for i=2,4,…,D | 0 | Complement of bit i/2−1 |
| Question (k,D+1−k,1) | 0 | 1 |

For example a three-bit word 101 has a single active data cell (4,2,2). Choosing the middle bit places the marker at (4,3,1). The pointer is zero at tick 8 and the target stays at one at tick 9. Choosing the last bit moves the marker to (6,1,1). The pointer is one and the enabled target goes to zero on the same dates.

## Why the selection works

1. At the first update consider the half-space x+y+z ≤ D+1. Inside its front the receiver is quiescent. On the front the old row has ones. The question and a stored complement can meet only at row position k. The marker also neighbours position k−1, which is odd and has no data. One input alone contributes zero after rounding. Two active inputs toggle the old one to zero. Thus the row is now all ones except that position k holds the requested bit. On the adjacent data layer no two consecutive locations carry data. The other layers receive at most one relevant input. The older slot throughout this half-space is the receiver background.
2. A row on z=1 with x+y=D travels inward by one diagonal per tick on its leading edge. Each new leading value is the AND of the two adjacent parent values because only the joint input rounds to one. After D steps the apex above the pointer is the AND of the whole row. At this point the pointer is still blank. Detailed behaviour behind the edge is immaterial. Half-space agreement shrinks by one per tick and covers the pointer at the write date and the target at the use date.
3. The ready target supplies one neighbour to the pointer. Together with the apex it writes exactly the apex value. One step later the only possible active neighbours of the target are the pointer and the enable. The older target is one. It toggles just when both neighbours are active. Replacing just the pointer by any value v before this last step gives the same action rule with v substituted. This diagnostic separates mediation from a correlated change elsewhere. It is not needed for operation.
4. Each update shrinks the guaranteed cube by at most one on each face. Radius D+4 suffices through D+3 for the target one step below the origin. The construction uses at most 2(2D+9)³ prescribed binary coordinates including blanks. Data and marker are at taxicab distance D+2 from P and D+3 from A. A change there cannot influence either site earlier by nearest-neighbour evolution. These times are tight for this layout.

## What a finite physical observer can rule out

The enabled target alone implements the complement of the indexed bit. Consider a classical model that must first represent the word independently of j and then answer j using only its retained state and the setting. Include every surviving data-dependent path, including any original carrier, in that state. Any two different words disagree at some j and therefore require distinct states for exact deterministic simulation. The sharp minimum is **2^N states**, achieved by keeping the word. Exact randomization cannot help since alternative words cannot share a state of positive probability with conflicting sure responses at a fixed setup. For the uniform-error classical extension see [C](Equivalent.md). These bounds concern the common representation. The action in one run has just two outcomes.

For a concrete bounded apparatus budget, let R be an available prepared cube radius and T the available ticks after loading. This construction supports every positive N with 2N+4 ≤ R and 2N+3 ≤ T, provided all listed settings and starts are available. Each such N gives a finite experimental lower bound. Failing the inequalities says nothing about other apparatus designs. Given any proposed fixed initial radius, choosing D sufficiently large puts every data difference beyond it while keeping the chosen question, receiver and inner region identical. That refutes a universal spatial cutoff only for a class admitting these arbitrarily extensible preparations.

## Failure tests and proof boundary

- [contact.py](contact.py) evolves the full sparse lattice from finite starts, without using the front reduction. All 516 word, question and enable combinations through N=5 pass. In 124 runs without the marker the pointer always gives one. In 516 runs removing the single older excitation at (0,D,1) the pointer always gives zero. A pointer flip immediately before use flips the target exactly when enabled in every run. The disabled and damaged devices are controls. The fault counts are bounded computations.
- [Contact.lean](Contact.lean) proves the general row reduction, write, action and finite cube protection. [Access.lean](Access.lean) proves selection in three dimensions, propagation from the first step, the finite preparation result readAction, the mediated action test, indexed targetBit and the deterministic common-state lower bound exactCapacity. The latter uses one canonical exterior. Arbitrary exteriors are covered by readAction. The resource interpretation, minimal travel time and stochastic arguments are on paper.
- This supplies a transient physical record and action within a specified rule. Reliable preparation by an embedded agent, noise tolerance, durable retention, renewal, extension to other alphabets and any identification with our cosmological horizon remain open. The finite cost grows with N. No one observer is assumed to have unbounded resources.
