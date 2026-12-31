# Does a reset receiver have to read the same bit again?

Goal link to #2141 and #1973 M1–M4. The four-site [repeating detector](Renew.md) reuses two retained bits. Here one receiver acts on an arbitrary finite sequence of independently chosen bits and returns to the same local state every five ticks. The receiver is fixed. The incoming material carries the whole sequence in advance. The construction makes the cost of that distinction explicit.

## From a site value to a physical action

Use the binary rounded rule and the [earlier diagonal stream](../../Diagonal.md). At site (x,y,z) and tick t let s=x+y+z. Write u(s+t) for a binary profile. Invert this bit at precisely the following two fixed locations on the **initial two slices**.

- The target A at (0,0,0).
- A reference at (1,0,0).

The pointer P is at (0,1,0). No cell is forced during evolution. On both slices initialize the stated pattern only within the required cube. The initial reference and target are ones for the spaced train below.

**Propagation.** Any two adjacent sites in the cubic lattice have no common nearest neighbour. Thus each site sees at most one inverted neighbour. Without the inversions its neighbour sum would be 3a+3b, where a=u(s+t+1) and b=u(s+t−1). Changing the sum by at most one leaves its nearest integer after division by three equal to a+b. The old value cancels b modulo two and preserves any inversion at the site itself. This proves exact propagation of the tagged profile. The argument works for any fixed set of inversions with at most one in each neighbourhood.

**Use.** At tick t the pointer holds a=u(t+1). Replace it just for diagnosis by p. The other two forward neighbours of A have values a and 1−a. Its three backward neighbours have value b=u(t−1), and the older target holds 1−b. The sum is 1+p+3b. Rounding and adding the older target modulo two gives 1−p. Thus changing the pointer alone always reverses the next action, even during continuous incoming traffic. The diagnostic is excluded from the actual run.

**Matched control.** Omit only the reference inversion at launch. The target trace remains exactly the same. This time changing P alone changes a sum of 3a+3b by at most one. Rounding removes the change. The reference determines whether one particular pointer is causally effective. Even a perfect observed trace could miss that distinction. In the tagged device P is decisive given its context, while other copies of the data exist. No privileged external transcript, unique information path or autonomous downstream recording is presumed.

## Budget and renewal

Choose any m bits indexed from j=0 through m−1. Put bit j at u(5j+2), with all other profile entries zero. A zero bit uses the same scheduled slot as a one. There is no separate arrival alarm for zero.

| Tick relative to 5j | Event |
|---|---|
| 0 | The target and all six neighbours have both slots at their ready values. |
| 1 | P holds the selected incoming bit. |
| 2 | A takes its complement. P remains in the older slot. |
| 5 | All seven sites have both slots ready again. |

The ready values are one on A and its reference, zero elsewhere. At each reset date the two slots of those sites use only profile locations from 5j−2 through 5j+1. These are blank. A five-tick spacing suffices. It is not claimed minimal. Without the explicit return requirement the transfer equation even works at consecutive ticks.

For T=5m ticks it suffices to prepare both slices on the cube of maximum-norm radius T+1, or 2(10m+3)³ prescribed binary coordinates including blanks. Arbitrary surroundings outside this cube cannot affect the guaranteed contacts. At launch the seven receiver sites are the same across all words. The input is a set of coordinated layers. Preparing the layers, their common phase and the spacing are real costs. The construction exhibits no internal source for those layers. Neither this cubic upper budget nor the five-tick spacing is an optimal resource lower bound. The controller requires no interventions after loading. Its regular zeros alone do not provide an independently observable clock.

The seven sites return locally. There is no claim that the outgoing signal has disappeared or that all initial hardware returns after five ticks. For a fixed m in vacuum the complete finite start also eventually recurs by [the box argument](Return.md). The initial sequence is then replayed. No arbitrary new sequence has been generated.

## Verification

[SupplyTrain.lean](SupplyTrain.lean) imports the previous physical round's update and cube lemma. It proves propagation, finite preparation, the tagged transfer with arbitrary pointer override, the two-slot reset and the full fresh-slot statement for each j below m. The cost count, matched untagged proof and physical interpretation are written arguments. In the definition of train, any values after the requested prefix may be set to zero.

[supplytrain.py](supplytrain.py) evaluates the three-dimensional update directly by counting neighbours in parallel in integer bit planes. It clips to a cube in vacuum, which is exact by confinement. It checks every one of the 30 nonempty words of length at most four at five-tick spacing and all 256 eight-bit words at consecutive ticks. Across 490 spaced ticks and 2,048 consecutive ticks the ordinary target is correct in both devices. A pointer flip changes every tagged response and none of the corresponding untagged responses.
