# #2035, #2036 and #2038 / What the binary sign can decide

## 1. A calibrated comparison

Take the inherited two-cell comparison. All signs are ±1. The array is

    X₁      X₂      X₁X₂
    Z₂      Z₁      Z₁Z₂
    X₁Z₂    X₂Z₁    T

Ask for each row and column as one compatible triple. The comparison fixes the first four entries and the four pair products by independent calibration. In the supplied sign benchmark the first five contexts (three rows and the first two columns) have product +1 and the last column has product −1. Thus T in the last row has a different relation to the other two answers from T in the last column. If T is the ordinary fourfold product on one undisturbed assignment, every context product is +1. If only the first eight entries are calibrated, an arbitrary common T gives the same sign in both final triples, possibly negative in both. Reordering a fixed function, including nonlinear rounding of fixed arguments, cannot by itself implement the inconsistent calibration. An update changing the contents between queries requires checking identity of the measured event again.

Every consistent relabelling of one entry changes the signs in two contexts. The product of the six signs stays unchanged. With one deterministic value per observable it has to be positive, since every value occurs twice. At least one relation must fail. The all-positive assignment misses exactly one, so the cost is sharp. If instead separate contextual values are allowed but every relation is required, at least one shared entry must differ between its two appearances on every joint assignment. One changed incidence suffices. Neither argument establishes availability, perfect matching nor absence of a more general stochastic explanation.

**Stochastic control.** A model with one underlying state, one preparation and uniform choice among the four triples of required parity per context has all nine single effects fair and all pair marginals uniform. Shared single effects have identical response functions. Even all event equivalences for this single preparation are respected by the one-state probability model. It supplies the sign pattern and cannot be excluded by the deterministic count. Compatible joint events are not assumed to factor into independent responses. This example covers these one-shot measurements. Requiring additional preparations, comparison records or transformation equivalences changes the experiment.

## 2. The isolated reference, including errors

Let each of the six contexts C return a triple A_C. A second apparatus is asked for one shared entry i in C and returns B_i. Let f_C be the probability of the wrong parity, and e_Ci the disagreement probability for the incidence (C,i). Use the same source ensemble for all incidence choices. Include all relevant completed records and fix a policy for losses. Assume the conditional joint law factors into local responses given common past λ with the same law of λ in each incidence. Local memory and randomisation may be arbitrary. This is a Bell-local model with independent sampling of the settings relative to λ. Equal marginals or a short physical distance check alone do not establish these assumptions.

**Necessary bound**

    sum over the six contexts of f_C
      + sum over the eighteen incidences of e_Ci   ≥ 1.            (2)

To prove it, sample one λ. On the same mathematical probability space, draw each local triple from its response and one answer per reference entry from its response, independently given λ. Their matched incidence laws are exactly the observed ones. Any draw with all incidences matching would give a single value per entry, which violates at least one parity. Hence the number of failed parity and matching tests is at least one on every draw. Take expectations. A fixed positive assignment on both sides attains equality. Alternatively change the one required incidence on the first side, making all parities right and one comparison wrong. This is a weighted way of recording the familiar magic-square obstruction. It does not purport to be an optimal inequality for every noise model. It requires neither deterministic outcome responses nor full simultaneous physical access to the triples.

For a different test, suppose each entry i has a physical ensemble tagged with a predicted sign for i, and all nine untagged ensembles are operationally equivalent. Preparation noncontextuality assigns them a common distribution of λ. Disintegrate each tagged ensemble to get a predictor distribution given λ, independently of the later choice of context. The same coupling works, with B_i the auxiliary tag, provided the actual response to a prepared system is independent of its tag given λ and every f_C uses that same ensemble. Thus (2) also supplies a **conditional** preparation test. It is not an exclusion of arbitrary stochastic models absent these additional resources. For the isolated version, local factorisation is an extra hypothesis beyond generalised noncontextuality.

**Loss control.** In trials with a common preparation herald before settings and identical sampling, one may use that herald to define the source ensemble. If a triple or reference fails to return, fill the missing outputs by fixed local conventions and recompute the errors, or give a separate detection analysis. Comparing only matching runs, or allowing settings to choose a different λ law, cannot support (2). The native source audit in physical/ is decisive for applicability.

## 3. First discriminatory hierarchy test

Use the signed binary control with zero parity coefficient. At (a,b)=(4/5,3/5) its weights in bit order 00,01,10,11 are (6,3,2,−1)/10. The two-answer bound is saturated. For m copies ask whether all local parities x_i XOR y_i coincide and the sum of the x_i is odd. This is one of the allowed additive joint tests of #2043, not an asserted operation of either lattice. Direct integer enumeration gives probabilities 1/10, 0 and −47/1000 for m=1,2,3. The first two follow their known bounds and the negative value at three is a contradiction to positive record probabilities for that model. The phase convention matters at three. In the ordinary product representative with the same two marginal biases the single measurements agree, but its parity coefficient is 12/25. The multi-input event involving the missing mixed contrast is not guaranteed to agree and can also destroy hidden parity. The numerical comparison is a control, not a new proof of the all-order hierarchy.

A cap of two records has no independent physical support here. An indirect or sequential record, including answers from preparation or selection, would have to be counted. Conversely a formal three-answer test is not a physical exclusion unless it can be run. The binary calculation in Protection.md tests all events instead of imposing such a cap.

## 4. What survives the physical audit

On a bipartite lattice a fixed scalar in either law cannot itself acquire the two different sectors of a site's adjacent-time pair. The mechanical transfer examples in physical/ test acquisition and control. They do not supply the six calibrated triple records, untagged equivalent ensembles, a menu of compatible repeatable instruments or every isolated reference comparison. Using a second sector as an external analyst's register, declaring an arbitrary phase, or fitting a programmable output table would supply the sign. No law-generated sign has been verified. For a different encoding inside one sector, the two-colour argument alone gives no exclusion.

A sign is a necessary feature for this particular comparison under these calibrations. It has not been proved necessary or sufficient for every rule preserving a circular binary boundary. No shared, repeatable sign operation qualified for an interference experiment. Under #1995 the splitter, two-path recombination, partial record and repeated-stage comparisons remain blocked by that missing operational input. No independent histories study or interpretation of the Born rule follows.
