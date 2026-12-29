# Sheet JOIN (before any program)
Paper claims to be tested in small:
S1 (price) Illicit digits (replayed, wrong, leaked; any functions of the key) cost at most a factor q each: chance <= q^L (q^-n + eps). Rewind by d, memory R: exactly d digits foretold with chance 2^-(d-R) for d>R, 1 for d<=R. Control without rewind: 2^-d.
S2 (key flip) store with k=2 levels, one output bit per block, ALL KEYS: distance of the 4-bit string from uniform. Expect: no fault small; a flip of any key element between any two blocks doesn't make it more than about twice larger, for cubic hashes (4 coefficients; proved on paper) and also for affine ones (not proved). Control: clock steps back one block instead: distance 1/2.
S3 clock of 10 bits, T=1000, flip chance p per digit and tick: single copy -> replays early (first wrong tick about 1/(10p)); r=3, 5 copies with majority each tick: wrong ticks per tick about 10*3p^2, 10*10p^3. Control p=0: none.
S4 stirring contact skipped with chance p: unmasked window ticks p, p^2, p^3 for s=1,2,3 blocks added per tick.
S5 repair by comparing copies: difference digits show only noise; a comparison with one skipped contact leaves a raw key digit in waste at rate about 2p(1-p) per comparison (in information: waste digit agrees with key more than 1/2 only then). Control p=0: 0.
