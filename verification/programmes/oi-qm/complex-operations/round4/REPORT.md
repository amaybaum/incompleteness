# Rewriting the same marker in the rounded rule

## Decision

**With the original incoming channel alone, a cleared marker stays cleared. With a fixed supply prepared in two additional layers, the same site can be rewritten repeatedly.** The extra supply is identical for both target values and all old states. The command uses an original path. The lattice runs forward throughout.

This separates two questions in #2116 and #1973 M2. The [previous apparatus](../round3/REPORT.md) can control independent messages repeatedly. Its ordinary traffic cannot recover an erased one. The extension below keeps the microscopic law, marker, source planes, output sites, timing convention for reads and outward propagation. It changes what is prepared upstream. The extra preparation is essential to this protocol.

This analytical argument and the finite checks were developed independently of concurrent Claude work. One investigator, no external or Lean certification. No premise change or inference of complex quantum structure.

## Why the two original paths fail

Use the binary cubic rule of SM §4.2. Each cell's next bit equals its previous bit XOR the indicator that two, three or four of its six neighbours are one. Two slices determine the future and also the past. Put k = x+y. Signals move towards increasing k. The source planes have z = 1 and −3. Their inner faces have z = 0 and −2. The alternating marker M is at (0,0,−1). Read its value on even ticks, with the preceding value zero.

First, any two slices supported on the source planes alone stay there. Every off-plane cell has at most one occupied neighbour. This holds even for arbitrary shapes and collisions within those planes.

A real clearing collision leaves nonzero debris, so this observation alone is insufficient. Suppose a single hit at even T clears the marker. From T+3 on, the [exact travelling solution](../round3/REPORT.md#exact-evolution) has the following moving parts, with r = t−T.

| Layer | Location |
|---|---|
| Incident source | full line k = r |
| Inner face | segment k = r−1 with x,y ≥ 0 |
| Memory plane | segment k = r−2 with x,y ≥ 0 |

Earlier separated outgoing groups keep moving ahead. The old M no longer oscillates. If the preceding state was already cleared, the clearing front just passes.

**Separation bound.** At any cut s ≥ T+4 assume the two slices at s−1 and s contain this outgoing solution, possibly earlier separated groups, and arbitrary further traffic confined to the two source planes at k ≤ t−T−3. Then source traffic behind that bound can never reload M. Even extra changes there on every future tick cannot do so.

Indeed the later traffic alone stays in its planes. Its largest k advances by at most one per tick. Its Manhattan distance from the three outgoing parts is at least 3, 2+1 and 1+2 respectively, counting vertical separation. Thus no cell sees neighbours from both populations. The XOR of the two separately evolved fields satisfies the full nonlinear update. Induction keeps the separation forever. This handles traffic that is neither diagonal nor spaced into clean pulses. At a gap of only two on one source plane, a common neighbour can be forced by two individually ineffective cells. The proof cannot simply discard the gap.

The ordinary forward protocol lies within this bound. The impossibility does not cover a signal placed ahead to intercept debris, a returning boundary, or pre-existing resources in the inner planes. Finite truncations have the conclusion only where their causal cones agree with the infinite solution.

## Constructing a reusable write operation

First send one isolated top hit to clear either old value. Wait 12 ticks to an even reload time R. Prepare a top line for R and a bottom line for R+v, where v is the desired new bit. A line arriving at u occupies k = t−u. On each initial slice t = −1,0 also provide these segments, **independent of v**, with r = t−R.

| Layer | Fixed incoming segment |
|---|---|
| Upper inner face z = 0 | k = r+1, x,y ≤ 0 |
| Memory plane z = −1 | k = r+2, x,y ≤ 0 |

They approach from negative k and shrink. Neither touches the marker initially. All reloads and commands can be prepared together at the start. These segments are a substantial ordered supply. With the given choice of starting time their two slices contain 4R occupied site-time entries per reload, excluding the ordinary source lines.

**Why it works.** Reflect x and y through zero and reverse time in the isolated top clearing solution. The rule has both symmetries. The outgoing segments become exactly the two incoming segments above for r ≤ −2. At r = −2 the memory segment has contracted to M. At r = −1 only the upper face origin remains inside. At r = 0 M is on and the top source is overhead. The upper face origin, on at r = −1, is toggled off for r = 1. The top source continues unchanged.

- For v = 1 the lower front arrives one tick later. The alternating M is off then. No lower response starts, and the one survives.
- For v = 0 the lower front arrives at R. It sees M across the lower face and creates the lower face origin at R+1. From R and R+1 the state is exactly the single lower clearing solution with an extra departing top line. The upper face stays empty because that line has moved past M and the lower clearing segment trails the line by two k levels. Hence M stays cleared after R+2.

In the approach, the lower front never lies directly across the lower face from the incoming memory segment. Their k levels differ by two or three. It therefore cannot spoil the contraction. Time reversal is used to derive the initial pattern. No step of the operating apparatus is reversed.

The moving pieces for each nominal event u lie between k = t−u−2 and k = t−u+2. A nominal spacing of 12 suffices to separate their neighbour sets. Only the stationary marker persists locally between events. This proves composition for any sequence of clear, reload and read cycles. The read uses two matched fronts arriving at Q for message 1 or Q+1 for message 0, as before. At Q+1 the raw response on each inner face is v times the message. The original carriers continue and M is restored by Q+6. At Q−4 all earlier moving pieces are outside the radius-five ball about the top answer on both slices. Holding the query fixed, only M can convey the stored value there.

## Checks and limits

Run `python3 -I -B rewrite.py` in this directory and compare with [rewrite.txt](rewrite.txt). The [test](rewrite.py) imports the six-neighbour update and diagnostic helpers from [the previous implementation](../round3/memory.py). Geometry predicts the result separately and never drives the update.

- Start from all four previous write histories, including the actual outgoing debris. Check the old bit at 38. Clear at 44, reload at 56, read at 68. Clear again at 80, reload at 92, read at 104. The two desired values and the two query bits vary independently. The source timing is the only target-dependent input.
- Across the 64 histories all 7,104 tested slices agreed with the propagation formula in the observation region. All 128 replies and 128 post-read recoveries passed. Changing only the local memory pair in separate diagnostics gave the predicted replies in all 256 tests. Four complete finite states, covering both rewrite directions and both old values with positive probes, reversed exactly.
- An extra 32 ticks before the second clear gave eight correct replies across four histories. Removing both fixed supplies in eight controls left every read zero even with positive probes. Twenty-four reproducible source-only challenges changed both planes repeatedly behind the separation bound. The inside still matched the outgoing-only prediction over 600 slices.
- For final tick H each initial source line uses |x| ≤ H+6. The two inner segments are finite already. For comparison the code retains |x|+|y| ≤ H+6−t at tick t, at all heights. Finite propagation makes the retained fields exact. The four reversal tests evolve untrimmed finite states. The separate source-only challenges start at the clearing hit and compare within a shrinking ball. The memory substitutions and source challenges are diagnostics only.

**Resource limit.** For the isolated successful reload, requiring the exact entire clean pair at R and R+1, including the continuing source lines and no other outgoing trace, fixes the past uniquely by reversibility. It forces the displayed incoming segments in that particular history. Their cost is not a lower bound for a device allowed to leave different waste. Here every cycle consumes another prepared pattern. Unbounded operation uses unbounded preparation. A finite preparation suffices for each fixed finite horizon.

Shifting the lower arrival between R and R+1 selects the opposite bit. The apparatus has no demonstrated protection against such an error. The old outgoing information is preserved globally. There is no self-replenishment, automatic creation of a clock, or demonstrated renewal from a generic environment.

The next discriminating test is whether a bounded upstream device can produce the required inward signal repeatedly from a simpler supply, allowing specified waste. Compare total prepared support and timing precision as the number of writes grows. No further round is launched.
