# Can physical control force complex quantum structure?

Research decision for #2116 and #1973 M2, 29 December 2026. Independent Codex assessment against release 3.2.4. For the initial criteria see [README](README.md).

**Conditional yes for the predictions. Physical origin unresolved.** Two repeatable transformations of three binary readings can force the geometry and projective probabilities of a single complex qubit in closure. With additional composition assumptions, a reversible recording interaction can supply the nonlocal continuous action required by an existing reconstruction theorem. OI has no derivation here of the required transformations or the composition assumptions. These implications do not select complex microscopic variables uniquely.

## The main distinction

A four-position classical clock supplies a phase plane with a unique multiplication by i up to sign among the maps commuting with its quarter turn. In contrast, the full observable space of differences for a complex qubit has three real dimensions and cannot carry such a map. Thus the commutant test suggested in #2114 needs a physically justified choice of space. Applying it to the entire observable state space would misclassify the target.

The constructive alternative uses measurable contrasts, meaning twice the probability of a yes answer minus one. One control cycles two contrasts and leaves the third alone. The second cycles a shared contrast and a mixture of the other two, fixing a different combination. The exact response identities in [Theory §2](THEORY.md#2-an-operational-sufficient-condition) have to hold after arbitrary histories. They imply a common metric. The rotation axes are neither parallel nor perpendicular, so all rotations are approximated and convex mixtures fill the sphere and its interior. The assumptions demand more than the observation that two settings differ.

The contact test in [Theory §3](THEORY.md#3-a-reversible-record-as-the-link-to-composition) only asks for a change of one input that makes **both** outputs separately distinguishable. The operation must be reversible on the joint state. Conjugating local rotations by that operation then supplies continuous nonlocal action in closure. For a full quantum conclusion, the cells must be identical, their local readings complete, product readings must determine joint states, and operations must work consistently in the presence of other cells, among the assumptions listed there. This is where the argument relies on [de la Torre et al.](https://doi.org/10.1103/PhysRevLett.109.090403).

## What the selected rule actually supplies

| Target | Disposition in this study |
|---|---|
| Signal and independent phase command | **Derived for prepared inputs.** Two travelling profiles in the selected cubic rule modulo four deliver a shifted four-slot signal to a blank site. No self-made reference or physical binary decoder is exhibited. |
| A full qubit from two controls | **Additional conditions.** Exact tilted response identities, calibration, arbitrary reuse, mixing and operational completeness. A six-state classical example works for perpendicular turns. |
| Repeated tilted control from separately additive commands into a fixed detector | **Incompatible with this implementation for arbitrary lengths.** At one site with two residues modulo four and five data bits, the maximum probability error is at least 288/625. The protocol uses interleaved choices. |
| All-time reproduction with fixed finite Markov memory | **Incompatible with this model** for the irrational-angle block and uniform probability error below one half. Exact replication through L repetitions on two readings requires at least L+1 total memory states. This is not a bound on a growing environment. |
| Reversible joint recording, tomography and spectator consistency in OI | **Unresolved.** A clean pointer, a reversible total law or a successful single read does not establish this package. |

[Physical implementation and bounds](LIMITS.md) gives the derivations, a tolerance for the finite protocol and the scope of both capacity results. The proof of the additive bound allows arbitrary final processing. A classical device with command-dependent permutations can pass a related challenge perfectly. The bound therefore tests the physical control model and cannot by itself witness quantumness.

## Recommended next decision

**Seek a reusable interaction where the command changes how the signal is transformed.** Compare such a contact with adding another prepared wave. Require one fixed detector, include the cost of retained histories and clocks, and source the data and query programmes separately. The five-choice test is an inexpensive first rejection criterion for the stated interface. If it succeeds, audit for extra data paths and compare with the classical switching control before testing tilted calibration, repeatability and the two-output record condition. The highest scientific value is in explaining the response identities, rather than programming rotations by hand. No follow-up round is launched here.

## Evidence and limits

- [Theory](THEORY.md) and [Implementation](LIMITS.md) contain analytical arguments, including the scope of the imported results. They have not received human or Lean certification. A useful first formal target is the detector collision bound plus the two readout probabilities. A Lean toolchain was unavailable locally. No proof stub was added.
- [Exact checks](check.py) and [expected transcript](results.txt) use Python 3.10+ with the standard library. From this directory run `python3 -I -B check.py` and compare stdout with the transcript. The checks cover all 16 phase and command pairs over four updates of 117 sites, the matrix identities and commutants, six classical vertices, 65 repeated states, 642 string and index pairs through six slots, and 15,504 five-column additive encoders up to slot permutation. They do not prove the infinite claims.
- [Moretti and Oppio, Theorem 4.3](https://arxiv.org/pdf/1611.09029) use a real Hilbert representation and relativistic conditions. [Garner et al.](https://arxiv.org/pdf/1304.5977) distinguish phases relative to a measurement. A phase on the coarse clock reading should not be confused with a nontrivial phase for a maximal classical measurement. [Olive, §3](https://msp.org/memocs/2019/7-3/memocs-v7-n3-p01-p.pdf) supplies the rotation subgroup classification. [De la Torre et al., Theorems 1–2](https://arxiv.org/pdf/1110.5482) supply the composite classification. Targeted comparison only, no priority claim.
- Main §§3.2–3.4 and SM §4.1 are read at `47e1d0f6fad05f4385392663077c627fb72f9ebc`. The starting question comes from #2113 / #2114. One Codex writer performed the research and checks without consulting concurrent Claude work. No independent non-author review. No change to the premises, papers or release.
