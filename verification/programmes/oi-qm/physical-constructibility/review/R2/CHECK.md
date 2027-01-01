# R2 · Focused recheck after sealing the original review

**PASS §§3–5, the §1 balance identity and its two information bounds. QUALIFY one consequence in §1.** The no-gain sentence needs the uniform-affine context of the preceding sentence. A zero paired rank alone does not guarantee it.

Goal link #2164, #1973 M1–M4. Check paid preparation, returns and the limits of the newly stated balance. I read the corrections only after sealing the original nonauthor AI review. The original MANIFEST.sha256 digest is `9cd30491ed98f03ab61ff9809810fa7db63e12fc52d290b8f99e69452af31744`. REPORT.md has digest `d8184f77b4e780b7c543f7a48395bf8fba9e3cdd58e0da0f894691d22c7473c2`. The recheck scope.sha256 digest is `dfe49aaef8bbbfc95da4e3221d2a4c4ab6720fc036e1d55d5a952d810a3faff1`. Both inventories were verified.

## Corrections

- **§3.** The two tail sums are launch variables. Following the incoming characteristic six steps cancels all intermediate previous slots. Either sum can flip its consumer at 7 independently of the two stored bits. At fixed pair, menu and request the four resulting reply pairs require two extra binary distinctions. A joint table suffices for this restricted test. The calculation grants neither a reader of hidden histories nor access to new samples. I checked the vertex and input indexing in errors.py and reproduced its JSON byte for byte. The 262,144 cases cover the four menus, two commands, four tail settings and all ring starts, with other equipment blank. The characteristic argument covers the more general stated launch dependence.
- **§4.** The correction resolves the original qualifications. The 19 constraints leave 111 apparatus dimensions. The tick-6 load, tick-7 response and tick-9 first possible ring disagreement are consistent. The separate equipment and whole-field counts for A and the supplied offset in WAVES are now explicit.
- **§5.** The four-site example has two free directions, each orthogonal to both, giving two paired units. In C's meter choose m = 1. The first y receiver has current X at 1, so oy has current X at 2, then previous X and current Y+j+1 at 3. External slot selection is essential. On the 77-site baseline, B entrance currents still cancel at tick 6. Subtracting the two stated A slots from its entrance current at 7 gives the ring current at 8 at tick 6. Its previous-input terms include p7 once. This is renewed source contact through a still-connected path.

## Independent attack on the balance

For joint support differences indexed by the actual starts, let E and Z be matrices of initial and final exterior difference columns. Conservation and pointwise passive source agreement give identical pulled-back pairing matrices. For either matrix of columns, choose a basis of its image and write the columns in that basis. The coordinate matrix has a right inverse, so pullback through it preserves the rank of the restricted pairing even if the two affine dimensions differ. Injectivity of the whole transform, with fixed final source for each initial source, gives conditional injectivity on that fibre. Conditional entropy thus agrees, and the claimed difference of mutual informations equals the drop in b. Since the radical lies in the orthogonal complement of the variation space, the affine dimension is at most c. Counting exterior words therefore gives the peak inequality for **each prescribed error word** at fixed nuisance coordinates and independent seed, with failures excluded from that event. No uniformity of distinct fibres is needed.

**Precise qualification.** Read “entire preparation is unpaired” as “the whole preparation and the independent additions are uniform affine with k = 0”, equivalently b = 0 for each supply. For a counterexample to the rank-only reading, connect one source site with independent fair slots to one exterior site initially q = 0, p independently one with probability 1/4. One tick reproduces isolated source evolution and gives exterior current X XOR p and previous zero. The joint hull and exterior hull each have k = 0, yet the gain is 1 − h₂(1/4) bits. This equals the initial bias charge. The identity survives this attack.

## Reproduction and limits

From the corrections directory, run the following in Bash with assertions enabled. The independent small check expects 285 admitted nonempty supports and 20 lacking passivity on the product of their marginals. Each site is encoded by q + 2p. On one exterior site, three or more distinct words span the full affine plane, the sole case of positive restricted pairing rank. The second assertion checks conditional injectivity.

~~~sh
set -euo pipefail
sha256sum scope.sha256
sha256sum -c --quiet scope.sha256
time timeout 20 python3 -IB errors.py | cmp - errors.json
time timeout 20 python3 -IB - <<'PY'
from itertools import product
def alone(s):
    return (s>>1)+2*(s&1)
def advance(s,e,t):
    for _ in range(t):
        s,e = alone(s)^(e&1), alone(e)^(s&1)
    return s,e
tested = outside = 0
for t in (1,2,3):
    allowed = {(s,e):z for s,e in product(range(4),repeat=2)
               for f,z in [advance(s,e,t)] if f==(alone(s) if t%2 else s)}
    for mask in range(1,1<<len(allowed)):
        pairs = [p for i,p in enumerate(allowed) if mask>>i&1]
        src = {s for s,e in pairs}
        old = {e for s,e in pairs}
        new = {allowed[p] for p in pairs}
        assert (len(old)>2)==(len(new)>2)
        assert len({(s,allowed[s,e]) for s,e in pairs})==len(pairs)
        outside += any(p not in allowed for p in product(src,old))
        tested += 1
print(tested,outside)
PY
~~~

The two scientific commands passed with 0.373 and 0.020 CPU seconds on 1 January 2027, 15:00–15:02 UTC. No failed scientific checks in this recheck. The finite test attacks the paper argument on small supports. Correlation.exportGram addresses the graph pairing identity on supplied differences. I inspected its statement without recompilation. Entropy, rank and interpretation remain paper arguments. No claim of physical preparation or external acceptance.
