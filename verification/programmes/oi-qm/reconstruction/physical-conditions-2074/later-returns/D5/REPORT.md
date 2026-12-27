# D5. Finite times and small errors
**Answer.** The one-cell theorem survives errors well: contrast 1-e after m half turns puts the state body within about 2e/m of a disc. Seven measured numbers then imply CHSH>2 without a Bell test, given two structural premises that no finite test proves. Percent-level errors suffice.

## Results
1. **Cell, shape.** *SUFFICIENCY; proved.* Two numbers, one unchanging law, contrast at least 1-e at time T, m completed half turns. Then damping/angular speed <= ln(1/(1-e))/(pi m), and the body lies between concentric discs of radii (1-e)^(2/m) and 1. For e=0 **one half turn already gives an exact disc and exact rotation**: infinite time isn't needed. Contrast can only fall, so testing the last time is enough.
2. **Cell, does it turn?** *SUFFICIENCY; proved with a crude constant, real-rate case uses a literature inequality.* Yes if g > e+(sqrt(e)+91 s/(T-s))^2. A numerical optimum suggests about 2.2 instead of 91 for e=0. For larger errors turning must be established otherwise, for example by following several oscillations.
3. **Failure world.** *COUNTEREXAMPLE; exact.* Two real rates r and 2r: perfect contrast up to T, gap g=0.136 at s=0.63T, irreversible, never turns. So T must be long compared with s.
4. **Finite hidden worlds.** *NECESSITY; proved.* Time-independent laws need n of about pi^2 m/e hidden states; e=0.01, m=100 gives n>=98201. At e=0, m>=1 none survives.
5. **Contact.** *NECESSITY; proved only for the real two-qubit body and laws without a preferred state.* Joint sharpness 1-e at T limits the total weighted loss of the eight visible numbers to 8e; uniform loss to about 4e/3. The smallest excludable damping rate is therefore of order e/T. For an unknown body I have no explicit bound.
6. **Combined list.** *SUFFICIENCY; proved for an exact disc, argued to first order otherwise.* With eta=1-(1-e)^(2/m), rho=1-eta and z about 1.5e+eta:
   **CHSH >= 2 sqrt((1-2eps)^2+(rho V-sqrt(2(delta+10 eta)))^2) - 4z.**

| e | m | g, s | eps | delta | V | CHSH at least |
|---|---|---|---|---|---|---|
| 0.01 | 100 | 0.55, quarter turn | 0.01 | 0.01 | 0.95 | 2.46 |
| 0.02 | 100 | 0.50, quarter turn | 0.02 | 0.02 | 0.90 | 2.23 |
| 0.03 | 60 | turning must be shown otherwise | 0.03 | 0.03 | 0.85 | 2.01 |
| 0.05 | 60 | same | 0.05 | 0.05 | 0.80 | 1.69, nothing follows |

From memory, the first two rows are within reach of good trapped-ion or superconducting devices; I didn't check data. e must include preparation and reading errors.

## Attack
- **Not measured in the list:** that two numbers fix every reading of the cell, also given any distant record; that pair states are fixed by local statistics, with silence; that processes respect mixtures; one unchanging law. These carry the conclusion. A local world violating one of them can fake all seven numbers. So this is no replacement for a Bell test, which needs none of them.
- "Two numbers" can only be tested up to an error, and result 1 has no robust version for a small third number. That is the largest remaining gap.
- Ideal contact plus noise of strength 4e/3 passes any finite test and is irreversible. Exact reversibility is never testable; only a rate bound is.
- Result 6's allowance 10 eta is not proved. It matters little: eta is 2e-4 in row 1.
- Known? Result 1's spiral argument: probably known in spirit. Rate bound for finite worlds: known. The combined list: don't know; close to device-dependent entanglement certification, which is known.

## Failures
My first failure world was wrong: its fixed point stays certain for ever, which violates the gap (BFS.md, check.py part 1). The replacement is checked exactly in check2.py. An explicit bound for unknown pair bodies was not found. No Lean: these statements are analytic; everything is on paper with exact or numerical checks as labelled.

## Most valuable next step
A robust "two numbers" premise: if a third number contributes at most h to any reading of the cell, how much does the lower bound on CHSH drop? Without it the list can't be fully measured.
