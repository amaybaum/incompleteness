# F1: when are amplitudes forced?
Known: Pusey, Barrett and Rudolph (PBR), 2012. Literature is from memory; no novelty is claimed. Test checked in `check4.py`.

**Answer.** They are forced if separately prepared cells have independent hidden states. Neither OI nor condition 1 as observers see it gives that.

## (a) One cell
λ is a cell's hidden state, μ_a its law after preparing the sharp state a. The *overlap* of a and b is ω=∫min(μ_a, μ_b); it is 0 if λ always tells them apart.

**Assume (IND):** for separately prepared cells the law of (λ₁,…,λ_N) is the product of the μ's. Answers to a test chosen later depend only on these λ's, the test and fresh chance.

**Theorem (PBR).** *a≠b at angle α, c=cos(α/2), k the least whole number with c^k ≤ 1/√2. If a test on 2k cells has error ε, then **ω ≤ (4ε)^{1/2k}**. Exact tests give ω=0.*

*Proof.*
1. *Blocks.* Give k cells the same state, a or b. The two block states have overlap c^k ≤ 1/√2. So some unitary law, with fresh helpers, takes them to |0⟩⊗χ and |+⟩⊗χ′: choose χ, χ′ so that the total overlap is unchanged.
2. *Test.* Take two blocks: four preparations, giving 00, 0+, +0, ++ on two cells. Ask which of these holds:
(01+10)/√2, (0−+1+)/√2, (+1+−0)/√2, (+−+−+)/√2.
They are orthonormal, and each has chance 0 for one preparation, in this order. The main theorem supplies this test.
3. *Count.* ν=∏min(μ_a(λᵢ), μ_b(λᵢ)) lies below all four joint laws and has mass ω^{2k}. Under ν each answer has weight at most ε, all four together ω^{2k}. So ω^{2k} ≤ 4ε. ∎

|Angle|90°|60°|30°|10°|
|---|---|---|---|---|
|Cells needed|2|6|20|182|

For near states the bound is weak. For any countable list of sharp states, λ fixes which one was prepared, apart from chance 0. Half-known states aren't fixed.

## (b) Groups
Take a whole group as the block. If separately prepared *groups* have independent hidden states, the group's hidden state fixes its complete visible state: 2^{n+1}−2 real numbers, up to the common phase. In a linked group no single cell's λ does this.

## (c) Giving up independence
- One cell alone allows overlap: Kochen and Specker's model on a hemisphere has ω=1−sin(α/2), 0.29 at 90°. With IND, the two-cell test would then err by at least 2.1% for some preparation.
- Lewis, Jennings, Barrett and Rudolph give models with overlap for every finite dimension. Applied to all cells as one system, they break IND.

**Is a common past enough?** Hardly. Let z be everything common, independent of the choices. Let the λᵢ be independent *given z*, each depending on its own choice only. The proof holds for each z: of any 2k cells at least one has ω(z)=0. So with exact tests **at most 2k−1 cells, however many there are, can keep an overlap given z**.

*Caution.* Here λᵢ *together with z* fixes the state. λᵢ alone may not: z could hold the key to a code.

The true exits are stronger: choices tied to z; a hidden state that depends on a distant choice; or a joint hidden part that depends on both preparations. OI excludes none of them.

## (d) Does condition 1 give independence?
- **As observers see it: no.** Every hidden model with the quantum chances satisfies it, overlap or not.
- **Hidden version, "elsewhere" meaning records only: no.** λ₁ may still be tied to λ₂.
- **Hidden version as defined in PRINCIPLE.md: yes.** There "elsewhere" includes the other cells' hidden states and the choices. So the joint law is a product. But this *is* IND, assumed.
- **Middle way.** If *some* supply of cells has independent hidden states, PBR holds for that supply. Condition 1 doesn't carry this over to other cells.

## (e) What can "without amplitudes" mean?
- **With IND: contained, not avoided.** Other variables may be used, but the amplitudes, up to phase, are a function of them.
- **Without IND:** a cell's λ may leave them open. The exponential memory (WHOLE.md) stays.
- **A one-to-one whole keeps its past,** so it always holds the preparation *somewhere*. The real question is whether the cell holds it, or its links with the rest.

**For the text:** *a whole without amplitudes must give up independence of separately prepared cells; a common past alone isn't enough.*
