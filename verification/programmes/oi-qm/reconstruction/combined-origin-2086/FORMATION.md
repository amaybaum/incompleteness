# Observers, their surroundings, and the retention threshold

An earlier private study claimed a threshold: with surroundings whose sites carry a bias falling off like (1+|i|)^(-α), an observer inside loses all information about what has escaped when α > 1/2, and keeps it when α ≤ 1/2, the deciding quantity being the sum of the squared biases. **The original files were not available.** What follows is an independent reconstruction from the statement, not an authentication of those files.

Model: the one-dimensional rule x(t+1, i) = x(t-1, i) + x(t, i-1) + x(t, i+1) mod 2, with independent bits in the two starting slices, bit i having bias c(1+|i|)^(-α), c < 1. The observer reads and changes a window, with any rule of their own, chance and forgetting included.

## The claim as reconstructed is false, in both halves

| Statement | Status |
|---|---|
| Nothing that has left the window ever comes back to an observer inside, at any α | paper; small cases enumerated; confirmed by a second author from the bare statement, for a window without gaps in which both slices are read |
| If observer and world together follow a one-to-one law, nothing is lost at any α. What is out of reach grows by about two bits per tick | paper |
| If the observer erases, the kept information tends to a positive constant for α > 1/2, not to zero | paper, one step sketched |
| Even for α ≤ 1/2 the whole field does not fix the past | paper |

## What is true at 1/2

> A flip made late at one site can be read from the whole noiseless field with an error that tends to zero exactly when the sum of the squared biases, **over the starting sites to which the flip spreads when it is traced back**, diverges.

For this rule those sites fill an interval that grows with age, so the threshold is α = 1/2. A second author derived this from the bare statement and agrees. The number 1/2 belongs to this rule. For a pure shift such a flip never becomes certain; in three dimensions the set is different and the threshold is not known. The criterion (Kakutani's) is general for linear one-to-one rules with independent bits.

It is a statement about the whole field, read without noise. It says nothing about what an observer inside can know.

## Which surroundings let observers form?

All for the same rule, on paper:
- Forming late selects nothing: the chance that a given pattern forms tends to the fair value for every α > 0.
- Lasting selects only through what enters. The largest gain over fair surroundings stays bounded exactly when α > 1/2.
- **Selection never rewards keeping the past.** Survival depends on what the observer is and on what enters, not on what the outside keeps.
- Success of probability p changes the law of the starting world by exactly log2(1/p) bits, all within finite reach.

## The link to the forbidden observer

In the paired-cell worlds of `RESULTS.md`, an observer whose recorder starts fully known reads two complementary answers. Does selection exclude such observers? No: they can last, and can even protect themselves by error correction. But from a balanced start they never form, because the number of fully known cells cannot grow (`RESULTS.md`, result 2). So the protection comes from **the start and the law**, not from selection among observers.

## What rests on assumptions

- Independent starting bits. They carry the direction of time in this model; the rule itself has none.
- Finite speed, which OI does not supply.
- One dimension. In two dimensions a flip can return (an exact example at three ticks).
