# VERDICT5 K2 (own proofs OWN5.md; checks chk6.py, chk7.py; Lean Step3.lean mine, clean; C4.lean recompiled, clean)
| No. | Verdict | Reason / wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K5.1 | CONFIRMED | Tried to break it, failed. Own proof before opening C4, by a different step 3 (split by Z, coin record); theirs (mixture identity) checked functional by functional, correct. Words to add: see "Hidden in the wording". | paper; algebra of step 3, extremality and CHSH value now Lean | qubit formula yes; arbitrary device: don't know |
| K5.2 | CONFIRMED | Deficits average delta over Z-parts and over x+-, |x|<=sqrt(2d), concavity. Example 2.376 recomputed. T must still leave a_1,a_2 exactly intact. | paper | don't know |
| K5.3 | CONFIRMED WITH CHANGE | Worlds exist, but W hides two premises with separate worlds: in-between readings (bit cells) and "two numbers" (clock hand). Argued, not computed; for the memory-key world (L) "applicable to a fresh A" should be written out. | paper | parts yes |
| K5.4 | CONFIRMED | Silence is linear; odd records; W's bracket fails there. | paper; coin step Lean | elementary |

## Tests of K5.1
- **Own non-ball device, exact:** B = SQUARE, readings (e,g) in [-1,1]^2, r_1,r_2=(+-1,0): side midpoints, not even extreme states. T(a,r0): A=(a_z,0), B=(a_z,0), E[Ze]=1, E[Xg]=a_x. R_u: (z,x)'=(Z_A, E[Xg]), legal on every pair state allowed by W. All premises hold, V=1. S=2sqrt2; scan over all A angles finds no more.
- 20000 random devices (flag plus square sheets, signed and leaking undoing): E[Xg]=V to 1e-16, g built from fresh-A runs only. Weak test, it uses the same algebra.
- Lean Step3.lean: `restored_is_correlation` (if both Z-parts come back with X=0, restored X = X-g correlation; device space an arbitrary module, so any dimension), `opposite`, `certain_part`, `chsh_value`. Not in Lean: that L makes the undone mean a sum of three device functionals.
- Infinite devices are fine: A has only three coordinates, so three device functionals suffice.

## Hidden in the wording (add these)
1. U: "R_u's output statistics depend only on the pair's LOCAL statistics", and the fresh A may stand beside every device state that arises GIVEN a result at A. This is the engine of step 3, not a detail.
2. L in full fails for real qubits (YY). Only item 1 is needed, for these two processes.
3. R_u's output is a state of the same disc (Z=1 forces X=0).
4. V+ = V- follows; it needn't be assumed.
"Nothing is assumed about B" is right for shape, size and readings, not for the processes acting on it.

## Shared noise
Excluded, by **W's bracket** ("also conditional on any record made elsewhere"). Test: if B's outcome uses the noise of A's click, A given that outcome has X_45=X_-45=1, length sqrt2, outside the disc. The bracket is my 6' with the roles exchanged. It is needed for BOTH bounds: step 4 uses E[X_t f]=cos t E[Zf]+sin t E[Xf] for joint statistics. Without it: S=4. Not excluded by L, silence, R or U.

## Which premise contains entanglement?
- None alone. R alone: classical record. U alone: do nothing. W: one system.
- R + U with V>0, given W and L, IS entanglement: for a separable pair with Ze=1 the two Z-parts are certain, so V=0. V is preserved coherence and CHSH is a function of it: a conversion of one-system fringe visibility into a Bell value.
- 2sqrt2 as ceiling is W alone (disc + bracket + no signal). That is where the quantum rule enters.
- "2sqrt2 is DERIVED" means: from the disc with its bracket. The disc is reduced by R1 to four hypotheses; I read that proof line by line: correct (c=0 in the last step follows from sharpness at both ends). Its "two numbers fix every reading, also given records elsewhere" is the strong one, not derived.

## Against "undoable records need entanglement" (Richens-Selby-Al-Safi, from memory)
Theirs: every theory with a classical limit through decoherence has entangled states. Qualitative; entangled needn't violate Bell. New here:
 (i) a Bell VALUE for every V>0, with named settings and a constructed device record; (ii) no assumption on the device's state space; (iii) ceiling and floor meet at V=1; (iv) error terms. Not new: the idea that undoing a record demands a nonclassical pair.
Price: W is far stronger than their premises on the single system.

## Most serious objection
Bell violation is obtained from preserved coherence of a record plus a round carrier: two quantum features of one system and one contact. The theorem relates them, tightly. It doesn't say why an inside observer's world has either. No law delivering W, L, U together is known here, and by the floor it can't be Bell-local.
## Labels
K5.1, 5.2: sufficiency (with sharp value at V=1). K5.3: independence. K5.4: counterexample. Uniqueness: none (square device passes, so B needn't be a qubit). Enforcement: none shown.
