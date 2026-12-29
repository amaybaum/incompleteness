# OPP N9 card 3 (paper only): is a simple store beyond today's mathematics?
## Results first
1. **The guess is right that a proof is out of reach, but the barrier is a different one.** A protecting store is a pseudorandom generator against small-memory read-once machines. A proof for an explicit store with ratio near 1 would imply BPL = L, a known open problem (from memory). The coordinator named time-space lower bounds for re-reading machines (Ajtai; Beame, Saks, Sun, Vee). They don't fit here, because observers can't re-read the store.
2. **It says "no proof is within reach", not "no simple store exists".** Most experts believe BPL = L. If so, explicit generators of this quality exist, and simple stores may well protect.
3. Raz escapes the barrier because his stream isn't short-seeded: it carries N fresh public random bits per use.

## 1. The reduction (PROVED in outline, standard)
- **Store to function:** a passive observer returns only known constants. It sees the window stream w_1..w_T, an explicit function G(s) of the N hidden digits s. An observer whose whole outside holds R digits, with unlimited computing, is a read-once branching program of width q^R and length T. Each window digit is read once, in order.
- **Protection = next-digit unpredictability = pseudorandomness** (Yao's hybrid argument, error times T). So "store protects for T ticks against memory R" means: G is a generator with seed N and output T, fooling width-q^R read-once programs.
- **Direction that holds:** proof of protection implies a generator. Interactive observers are stronger, so a proof against them implies the passive case too. The converse isn't needed.
- **Explicitness needed: weak.** For derandomization, the t-th output must be computable in space about N. Any local rule qualifies (iterate it t times), and even a short program for pi in linear space does. Polynomial time isn't needed. Random tables (Theorem D) are not explicit: they need about N q^N digits to write down. That is why they are free.
- **Consequence:** an explicit store with N = O(R) and T = q^(Omega(N)) gives seed O(S + log T) for space S. With S = log n this derandomizes randomized log-space: BPL = L. The best known is about L^(3/2) (Saks-Zhou, Hoza; from memory).

## 2. What is provable now (from memory, not checked)
- **Explicit stores with R much smaller than N exist unconditionally.** Nisan's generator (also Impagliazzo-Nisan-Wigderson) has seed about R log T. So life is about q^(N/(cR)): exponential when R is constant, only polynomial when R is a fixed share of N. It needs a clock of log T digits and hashing, not one local step.
- **Raz (and bounded-storage cryptography) escapes** because the stream's entropy is N per use plus N, not N in all. That is an extractor statement with lots of true randomness, not derandomization. Making the public a from a short hidden seed runs into the same barrier again: my card 2 point that the a-source must exceed observers' memory.
- Lower bounds for read-once programs on explicit functions with high-entropy inputs are known and strong. Only short seeds (low-entropy streams) are hard.

## 3. Consequence for the programme
Ratio-1 protection by a simple local law can't be proved with current mathematics. It can be stated as a named hypothesis ("this local rule fools small-memory observers"), tested by attacks as in cryptanalysis, or replaced by provable explicit stores with R much smaller than N, or by a stream of fresh public randomness from the environment. None of these is a derivation from OI, and a failure to prove ratio 1 is no evidence that it is false.
