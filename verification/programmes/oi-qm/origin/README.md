# From building to origin: does OI supply what was put in by hand?

WIP / UNVERIFIED. Research draft, not for merging. Investigators are AI participants; no human specialist has reviewed this. Plan: [`PLAN.md`](PLAN.md). The premises examined: [`PREMISES.md`](PREMISES.md). Issue: #2104. Builds on #2109.

`SEALED-NOTE.sha` is the checksum of the coordinator's sealed note, published before the first returns. The note is `record/MAIN/NOTE.md`.

**Start with the report: [`REPORT.md`](REPORT.md).** In one sentence: OI's assumption of a linear lattice law contradicts the hidden store of #2109, but such a law limits its own observers without a store, under a premise about the start, and at the price that nothing in it can decide.

All of the following is in `record/`.

| Folder | Content |
|---|---|
| `REUSE` | audit of the premises, builder's side (independent first return); criticism of the other audit and joint table; final reading of the report |
| `OPP` | audit of the premises, doubter's side (independent first return); criticism of the other audit |
| `CRIT` | which contact laws allow reading and keep a limit; check of the joined store |
| `BUILD` | explicit store with faulty clock and key, joined with repair; check of the contact-law result |
| `LEAN` | `Border.lean`: both sides of the border at ratio 1; check of the coordinator's statements |
| `MAIN` | coordinator: sealed note; `Linear.lean`: a store with a known linear law is foretold with one running digit; `InWorld.lean`: limit for observers inside a linear world that keeps the pairing; `Dilemma.lean`: mutual influence between nearest neighbours forces a linear law |

Where a first report and a later check disagree, the check counts; the corrections are listed in the report. All Lean files pass with the three standard axioms; they are outside the release gate.

Closest published work: J. Fankhauser, T. Gonda, G. De les Coves, *Epistemic Horizons From Deterministic Laws: Lessons From a Nomic Toy Theory*, arXiv 2406.17581.
