# A1: can energy be read from a surface?
Proofs: PROOFS.md. Lean: A1.lean (4 theorems, standard axioms). Checks: chk.py, chk2.py, inv.py. Unreviewed.

## Answer
**Yes, as mathematics, for total energy and for its centre, exactly and at one time, with finitely many states per cell while two species exchange energy.** The price is a constrained class of starts. A reversible law can't bring other states into this class, so the class is a new premise. OI's printed posits don't contain it; OI's uniform law on all states contradicts it.
**It does not force equal speeds.** An explicit law has a readable centre and top speeds 1 and 2.
"Energy" here is a conserved whole number per cell, not the generator of time evolution. No gravity-like wave results.

## Verdicts
| Level | Total energy | Centre of energy |
|---|---|---|
| (a) on the surface at one time | **possible** on a constrained class (F1, F2); **excluded** for free contents | **possible** on a constrained class, d ≥ 2 (F2, F3); **excluded** for free contents and for d = 1 with finite whole-number registers |
| (b) from the surface's history | **possible** without constraint if the value is known at one time; **excluded** for unknown free starts in windows shorter than depth/speed (F5) | same, but contacts must also keep the energy flow Σe·v; otherwise it fails (counterexample) |
| (c) after propagation | **possible** without constraint if all energy finally leaves; **fails** for a resting body | possible only under the same conditions *(argued)* |
| (d) constraint kept by the law | **possible** (F1) | **possible** (F2, F3) |
| (e) only in attainable states | **possible**, but only if the class is put into the start; **excluded**: entering it later under a one-to-one law with finitely many states (F6) | same |

Control: electric charge with link flux passes (a) and (d), as F1 with signed charge. *Approximate reading at long waves:* exact reading is possible, so approximate too. For independent free contents the absolute error is at least the energy's standard deviation; the small relative error is only the law of large numbers.

## Findings
**F1. Energy with a fixed register bound** *(proved)*. Whole-number flux on each link, |h| ≤ K, net flux = energy. Species change inside cells at fixed energy. Neighbouring contents exchange together with their flux; if the flux would overflow, nothing happens. One-to-one, energy ≥ 0, constraint kept on all allowed states. *Doesn't say:* that matter moves freely; full links block it.

**F2. Law 1: energy and centre, finite alphabet, two speeds** *(proved; constraint in Lean; computed without error)*. In the plane, A moves by 1 along x, B by 2 along y. A+A ↔ B+B on contact, if the register is even; so matter also reacts to the register. One register K with K_new = K(x+1)+K(x−1) − K_old − source. The kept relation K(x+1)+K(x−1)−K(y+2)−K(y−2) = energy makes E and centre explicit surface sums. K never grows in flight. Finite matter has finitely many contacts, so K stays bounded for ever and a finite alphabet suffices on a kept class. *This closes the gap named by R-G1 (readable centre and bounded registers had no common example).* *Weak side:* it keeps many further quantities.

**F3. General construction** *(proved; example computed)*. In two or more dimensions every contact gas with whole-number energies and finitely many velocities whose contacts keep energy and energy flow can be extended in this way. After each contact flat fronts spread at finite speed. Registers are bounded by a constant times the number of past contacts, not by time. For a gas that is dense for ever this gives no fixed bound: **open**. *Drop "flow kept":* centre not readable. *Drop d ≥ 2:* zero energy only.

**F4. What movement needs** *(proved; Lean)*. If a surface looks the same at two ticks, the centre inside hasn't moved. So movement freezes if distant registers stand still. It is possible if every moving body carries a pattern that crosses every enclosing surface at every tick. Needed in addition: contacts keep the energy flow. Not needed: that this flow is a wave number.

**F5. Free starts** *(proved)*. A surface learns nothing about contents deeper than speed × time. This also holds for irreversible laws. So no local law can *establish* the relation quickly from free starts.

**F6. Origin** *(proved; Lean)*. Under a one-to-one law with finitely many states, a kept class is never entered from outside.

**F7. Consequence** *(proved)*. With whole-number registers up to K and a linear constraint for the centre, no region in three dimensions beyond R ≈ 4050 K²/σ² cells can show ordinary energy fluctuations (variance σ² per cell, growing with volume). This holds with any constant background subtracted. A constraint for total energy alone has no such conflict. So the centre constraint is much stronger, and excludes an ordinary hot medium at cell level.

## Equal speeds
Readable centre alone: no (F2). Readable centre with *only* energy and energy flow kept: still no; example with 34 channels, energies 1 and 2, top speeds differing by a factor 2 *(proved with F3, rank computed)*. What the earlier argument (GEM G1 T3) needs beyond it is wave kinematics: speed = ∂E/∂p, with E depending on p. For the wave's own speed one also needs a massless wave coupled to energy, with no extra modes. None of this follows from readability.

## Does OI permit it?
- *Site product (viii):* permits it. The full state space stays a product; the allowed class is a subset. Contents are then not independent.
- *Maximal entropy (iv), Main.md:779:* the uniform law on all states is excluded (error ≥ energy variance). "Compatible with the records" would permit a constrained class only if the constraint counted as a record. That isn't printed.
- *Second-order form (xiii), centre independence (xi):* K has this form, but its source reads the same cell's matter, and matter moves as a gas. So these are not OI's printed rule.
- *Conserved energy:* GR.md:704 says that Lemma 3 supplies none. It must be supplied first.
**Extra commitment:** (1) a conserved whole-number energy with conserved flow; (2) registers and a constrained start class. Both are put in by hand: logical possibility, not origin.

## Level of failure
Excluded: *reconstruction from free starts* and *reading under the uniform law*. Not excluded: the framework, or the class of constrained laws. The Hamiltonian no-go 1409.2509 (published, recorded) isn't touched: these laws have no Hamiltonian, and e isn't the generator. If both were demanded, it would apply again.

## Strongest objections
1. A register that adds up energy flow exists for nearly every conserved number. Readability is cheap and explains little.
2. Every body needs a pattern reaching to infinity in the start.
3. The registers carry no spin-two wave and exert no attraction.
4. The bodies are lattice-gas bodies, not waves.

## Open
Fixed bound for permanently dense matter; energy as generator; waves as matter; slow approach to the class under irreversible laws.
**Next paper question, if approved:** does F3 survive if e varies with the momentum of a *wave* (v = ∂E/∂p)?

**Relevance for A3:** readable energy is an independent input, not a consequence of horizon arguments or of a common speed.
