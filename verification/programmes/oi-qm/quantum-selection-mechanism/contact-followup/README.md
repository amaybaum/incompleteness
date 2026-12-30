# Can an embedded apparatus supply the contact?

WP-2 follow-up to [the conditional result](../CONTACT.md) · #2131 · draft #2132 · QS-CONTACT-20261230-02. This is scoped research for #1973 M2 and M4. No adopted principle. No scientific input from parallel programmes. Each independent investigator first wrote from a separate brief containing the earlier conditional target. The coordinator preserved the three returns and a separate clock calculation before comparison. This author checkpoint is for non-author examination. Review verdicts and errata belong with the draft.

* [Physical origin](PHYSICAL.md) gives a clock obstruction, a stationary rotating factor and a classical oscillator for mean variables. A finite Bell test distinguishes the oscillator's missing separated readout from the full contact. This test needs independent choices and conditional factorization for its classical bound.
* [Rate versus accuracy](CLOCK.md) quantifies a related obstruction and gives a construction matching its order for one trace only.
* [Access](ACCESS.md) gives a one-bit spectator that hides parity while defeating a proposed signal description, even after all signal-only contact checks. The model uses ordinary quantum mechanics as an explicit comparison.
* [Stability](STABILITY.md) bounds the channel error inside two-qubit Markov dynamics and gives a nonquantum alternative outside that regime. One erroneous idempotence assertion in the initial square calculation is corrected inline.

The resulting obstruction is conditional. Neither a fit to the transfer curve nor absolute smallness of current residuals fixes all the accessible degrees of freedom. An explanation must also supply separated readouts, the absence of extra record channels or their explicit accounting, and a rate scale for the stability tests.

## Finite controls

Use Python 3.12 with assertions enabled from this directory. Each command must exit zero. These are formula checks, not validation of the operational assumptions or of any physical apparatus.

~~~sh
python3 -IB controls.py
python3 -IB clock.py
python3 -IB check.py
~~~

Expect the Bell expression to cross 2 between two and three fresh contacts per wing and six corrected square checks. The clock check uses 105 direct ring comparisons, 16 windows and 256 finite mixtures. The memory check compares three wirings at three angles, including 0.23 radians where the recovered and control scores round to 0.85355 and 0.84424. Standard double precision with tolerances given in the programs. The claims here are paper proofs and constructed counterexamples, with no new Lean certification.
