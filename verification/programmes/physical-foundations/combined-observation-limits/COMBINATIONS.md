# What all 31 comparisons say

**Read a row as requiring its listed conditions, leaving everything else free.** This is the implication test in [the fixed protocol](PROTOCOL.md). For example R1 plus R5 also permits a world satisfying R2, R3 and R4. It is a different problem to require those three to be false. No premise here restricts the output to one bit before the late request.

| Number required | Subsets | Both individually perfect | Both perfect on one record possible | Gap forced even with enlargement |
|---|---:|---:|---:|---:|
| 1 | 5 | 5 | 5 | 0 |
| 2 | 10 | 10 | 10 | 0 |
| 3 | 10 | 10 | 10 | 0 |
| 4 | 5 | 5 | 5 | 0 |
| 5 | 1 | 1 | 1 | 0 |

[Full 31-row register](depth/writer/subsets.txt) · [generator](depth/writer/subsets.py) · [Lean data and logical implication](depth/writer/Recovery.lean). The register expands **one proved witness**, with exact hits before any enlargement. It is not a numerical search over possible worlds. The issue is entailment. Some eligible worlds also restrict their inhabitants.

## Two collisions, including an independent physical answer

Here is a completion of [A's elementary construction](exploration/A/FIRST.md). Represent the two requested bits by $s=X+2Y$. In the rest of this paragraph $\oplus$ means bitwise XOR. Supply two packets at a source station and a separate calibration memory, all with the same two-bit word r drawn independently of s. A synchronized enabled contact applies
$$
(s,r)\longmapsto(s\oplus r\oplus g(r),\,r\oplus s),\qquad
g:\ 0\to 3\to 1\to 2\to 0 .
$$
The two outputs XOR to $g(r)$. Hence they determine r and then s, so the local update is a permutation. There is no fixed point of g. Every contact changes the source and the kick depends on the actual incoming equipment. Two identical charges cancel **without a decision about the observed data**. The first outgoing packet, together with the retained calibration, contains both original bits. Every s and r works.

Install a shift lane passing two tagged packets through the station one tick apart. An independent finite ring of phase marks successively advances the two contacts and copies the first outgoing word by reversible XOR into a zero memory. Each lane slot has a presence bit unchanged by the contact and a tag initially zero. A station strobe acts only when that slot is occupied and the station enabled. The same control toggles the tag. Otherwise station and packet data pass unchanged. Thus a physical blank with no packet cannot create a valid tag. The two scheduled tags are sampled into separate blanks at their prescribed arrivals. The conjunction enables the downstream answer. An out-of-slot packet cannot supply a missing strobe. The controlled gates retain their controls. On all other ticks gate actions are identities apart from specified wire shifts. A cyclic phase label with a period longer than the requested storage and read time makes these prescribed permutations a single time-independent bijective update on data and phase. Equivalently, allow any delay on an idle holder with no arriving write pulse. Adjacent finite delays carry packets and tags between sites. The original packet and displaced bits leave on the lanes. Initialization, memory, blank wires and timing are resources, and a longer finite delay can use a longer program. Reuse of a colliding pulse for a later write must count as rewriting.

Only after storage does an independent request enter the holder. Add a valid bit and the requested bit of the decoded word into a zero outgoing pair, controlled by the two tags. A reversible finite Boolean circuit implements these XORs, the address selector and tag conjunction by controlled bit additions on blanks while retaining inputs. Another site receives the result. The same record permits both queries in either order without consuming either datum. There is no communication with a grader during acquisition. A separate mathematical audit compares initial and reported bits. In a physical audit a copy at a distant site needs a causal boundary through the last response. Transport, gate pattern and initial calibration are supplied parts of the law and installation. One finite terminal workload suffices for the counterexample. No claim about free indefinite maintenance follows.

| Requirement | Why this example qualifies | Decisive control |
|---|---|---|
| R1 | Fresh dependence enters by a contact. | Disable the station. All other initial equipment is independent. |
| R2 | Receiver contents affect the source and conversely. Even unavoidable change on each use holds. | Compare charges 0 and 2, or two source words at fixed charge. |
| R3 | The external memory persists and drives a fresh physical reply. | Remove a tag or substitute one stored digit and read again. |
| R4 | All gates are local. Phase, signals, compensator and storage take physical time. | Delay the second packet. The nominal compensated experiment fails or times out. |
| R5 | The controller, memory, switches and waste are part of the installation. | No later operation is selected by a spectator. The request only activates a physical response. |

This witness includes jointly prepared apparatus, a clock, a meter and a fixed gate set. For a second realization requiring one everywhere-identical update, [B](exploration/B/FIRST.md) puts an actual conditional reply in the propagating fields of a reversible nonlinear lattice. For a first disturbance unknown even to the crew, [C](exploration/C/FIRST.md) recovers through a repeated physical kick. Their resources differ. All three are conditional models, without an OI selection argument.

## What deleting a condition means physically

* With fresh independent inputs in a closed local world, removing every path (R1 or the operative part of R4) also removes separate feasibility. The output distribution conditional on either bit is then the same by induction on its ancestors. Granting preinstalled answers would change the preparation test.
* A one-way fanout can keep both digits on a record. This drops a compulsory-return reading of R2. Conversely a second reversible contact can erase each kick without erasing the old answers. Losing the original entirely by exchange would also be allowed. A compulsory change is too weak.
* Dropping independent persistent use can make a single retained phase carrier perfectly adequate for either of two alternative reads. Dropping all usable retention conflicts with the fixed task. Delayed memory at a different site only defeats a requirement about the original site.
* A free outside selector, clock log or notebook drops R5. It can join perfect separate reads in some models. In others the relevant data never reach the selector. That is a matter of paths. Varying the description of an external agent without changing its actual physical influence cannot decide the issue.

Thus a table of all 31 **exact truth patterns** with every omitted clause negated would confuse logically dependent requirements and change the experiment in several rows.

## A genuine minimal combination in a specified class

Hold the old paired input, independently prepared team, common cut, unlimited size and finite-network comparison fixed. With arbitrary reciprocal transport available, strengthen the question along three axes.

1. In each fixed installation the complete data-plane dynamics preserve the binary alternating form by paired linear response.
2. Material has a uniform readiness law on a coset with only mutually compatible fixed degrees, independent of the source.
3. Both answers must be independently deliverable to disjoint registers, or retained through a common list of compatible coordinates. All information channels used for that delivery must count. Alternative consumptive reads of a pooled unrestricted pair do not meet this strengthening.

[The proof and removal controls](depth/writer/JOINT.md) give a half-unit loss for the sum and individual perfect transmission with the stated gates. Dropping 1 allows a disturbed but decoupled copy. Dropping 2 allows a single doubly clean blank. Dropping 3 allows a complete old pair held together and inspected after the request. Each witness keeps the other two conditions, with delivery of a final **pooled** microscopic record admitted when testing omission of 3. If the admissible interface never grants pooled reads, that last witness is unavailable. Changing the paired encoding also defeats the inference. This establishes irredundancy for the specified sufficient implication. It is not uniqueness, since some nonuniform preparations still give a price and other laws have other mechanisms.

Strengthenings have to be justified separately. In particular R3 does not say that a stable record can be handed to two other readers. The selected wave law gives the first condition for one specialization. It does not derive the other two.
