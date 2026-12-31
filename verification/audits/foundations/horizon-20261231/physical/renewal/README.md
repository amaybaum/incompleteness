# Can the rounded dynamics prepare, maintain and renew a physical detector?

Independent Codex research for #2141 and draft #2142, 31 December 2026. [Owner instruction](https://github.com/amaybaum/incompleteness/issues/2141#issuecomment-8242483617) · [Parallel plan](https://github.com/amaybaum/incompleteness/pull/2142#issuecomment-8242484210) · [Previous experiment](../Contact.md). Goal link to #1973 M1–M4. Started at a98ffd1383068f13ab2282adefee85c3e164db54. A1 remains retired. No manuscript or premise change.

**Answer.** A finite seed can form a ready contact, and a small autonomous detector can return to its starting state after acting. One prepared measurement can also tolerate a damaged launch. Supplying independently selectable new measurements has a separate cost. These are different constructions in the binary rounded rule. No single detector here combines autonomous loading, continual error correction and an unlimited supply of new data.

## Three parallel investigations

| Physical task | What worked | What it costs |
|---|---|---|
| [A. Preparation](Prepare.md) | Two active seed cells create the ready contact at tick 1. A blank pointer records the sample at tick 2 and a separate target uses it at tick 3. The full state returns at tick 12 for either sample. | A fixed layout, a blank older slice, an optional sample and a quiet background. Formation from homogeneous vacuum remains excluded. |
| [B. Maintenance](Maintain.md) | Both pointer and action are correct despite any one damaged starting site. The clean final contact has exactly one input that varies, the pointer. | The encoded sample changes 13 current sites. Some two-site faults break the result. A late change of the target's older slot reverses the action. |
| [C. Renewal](Renew.md) | Four sites read two separately chosen bits and restore the complete starting pair every six ticks in vacuum. Six ticks are optimal for the specified four-site reset protocol. | The two bits survive in the source. Repetition reads them again. The apparatus undoes its own output during reset. |

## Combined tests

- [Fresh inputs](SupplyTrain.md). In one fixed seven-site receiver, a pointer writes a fresh supplied bit, a second site responds, and both slots of the receiver return to readiness every five ticks. A finite prepared train suffices for any chosen finite number of independent bits. The prepared volume and time grow. A matched control gives the very same output trace while removing the effect of changing the pointer alone.
- [Return and repair](Return.md). Every binary start of finite support stays confined to its initial bounding cube in otherwise empty space. Its complete state recurs. This gives a repeat guarantee for the damaged starts as well, with potentially enormous delays. It also ensures that a physical error initially present at a site cannot disappear from that site for all sufficiently late times. Correct action can coexist with recurring damage.

The evidence criterion is a physical change of a distinct target, with a counterfactual check of whether the pointer controls it. No external record of the whole history is used as a measurement. A correct zero may leave a site unchanged. Launch timing, input encodings, clean exterior conditions and available carriers are resources. The proofs count sites, possible states and ticks. They provide no energy calibration or identification of a cosmic horizon.

**Next question.** Can a compact source feed the same receiver successive independent samples with a bounded cost per sample while a local clock selects only valid actions? In particular, seek a supply occupying at most a constant times m sites for m bits, with a finite physical reset and a specified fault model. The counting lower bound is linear. The explicit finite cube in this round grows cubically.

## Verification

Run `python3 -I -B replay.py` here with Python 3.11+ and Lean 4.37.1 available as lean or via LEAN. The runner uses a fresh temporary directory, copies the previous Contact.lean and Access.lean from the parent, compiles with warnings as errors and checks the printed axiom lists. There are 31 inventories in five new modules and 14 in the two dependencies. Four bounded programs check independent lattice implementations and failure cases. The runner prints hashes and results. It needs no solver or downloads. Each report distinguishes Lean proofs from computations and written arguments. Ordinary repository CI is separate. This is an internal challenge pass.
