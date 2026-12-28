**Ready.** No error or gap left. Version `8362d7a1…`, read once in full; steps 2, 6, 9, 10, 11 and the frame rechecked line by line.

The proof can be read without any other file. The pointers to `LEAN.md`, `RESULTS.md` and `VERIFY.md` aren't needed for it.

## One clause to correct (step 10)
The contacts for different u, w are *chosen*, so continuity in u, w isn't automatic. Replace "κ depends continuously on n, r and on u, w, so it is one constant sign for all contacts." by:
> "κ depends continuously on n and r, so it is one constant sign. Get the contacts for other u, w by turning both cells, and those for other pairs by relabelling; this doesn't change κ."

## Small points of clarity
1. **Frame, States.** The proof uses a "centre" component without saying where it comes from. Add after "V: its linear span":
> "States are written with one extra coordinate, the total chance 1; so V has m+1 dimensions, and a *direction* is a difference of states up to a factor."

2. **Step 7.** "Half turn of a plane" can be confused with the half turn about an axis. Write:
> "Take the turn by 180° within a plane of W that contains aa′; it leaves everything at right angles to that plane alone."

3. **Theorem.** Say what the trace rule is:
> "Joint readings made cell by cell have the chances tr(E₁⊗…⊗E_n ρ), with 0≤Eᵢ≤1."

4. **What to watch.** "OI" isn't explained. Write:
> "No reason for them is known in a one-to-one law of a hidden whole."

5. **Status.** Replace the last sentence by:
> "The changes that reader asked for are included and were read again."

Paper check only; nothing was computed.
