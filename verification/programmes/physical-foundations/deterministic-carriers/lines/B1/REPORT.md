# B1. Hidden influences with finite reach

Research only. Corrected after opponent review X4. Tags: [Lean] [proof] [finite] [numerical] [reading] [memory]; U universal, C construction, O open.

## Answer

**No law with a fixed neighbourhood can show the quantum results of one certain four-part experiment and stay silent.** This holds however fast its hidden influences are, as long as their speed has a limit. If the quantum table appears whenever one laboratory waits, then a distant question becomes visible when nobody waits, with an advantage of more than 1/40 [Lean, U], and of 0.0272 by exact evaluation. The advantage does not shrink with distance.

The idea is known (four labs: Bancal et al. arXiv:1110.3795; three labs: Barnea et al. arXiv:1304.1812). The inequality here was found again by computer search from a remembered relative and then simplified. Its short proof, the size of the signal and the Lean link to a cellular law are ours; whether this form is new is not known.

**OI's lattice.** Suppose the carriers obey one nearest-neighbour law at every state, light is its long wave, settings are independent of the hidden start, and every run is counted. Then S ≤ 2 whenever the wings are farther apart than √3 c times the time from a setting to the far record. Quantum theory predicts S up to 2√2 there. Experiments with such timing report violations, but with extra sampling or setting assumptions. So this class is strongly disfavoured, not excluded without assumptions. This does not concern the state-dependent links that Main 3.3 adopts as its option for Bell pairs.

*Published timing.* The test of [Hensen et al.](https://arxiv.org/abs/1508.05949) has 1280 m, or 4.27 µs, against about 4.18 µs from setting choice to end of readout [reading, sum by us]: a ratio of 1.02, below √3. The limits near 10⁴ c of [Salart et al.](https://arxiv.org/abs/0808.3316) and [Yin et al.](https://arxiv.org/abs/1303.0614) rest on a scanned phase instead of fresh settings in the first case, and on fair sampling in the second.

Nothing here is a positive construction. A toy law that uses a fast hidden layer reaches S = 4 inside the fast cone, but its silence is made by hand and breaks in two ways.

## 1. The theorem

**Setting.** Four labs A, D, B, C, each with two questions 0/1 and answers ±1. A and D answer first. B and C are outside each other's reach when both ask early; either can also wait. Write a₀, a₁ … for the answers. All averages below involve only A, D, B or only A, D, C.

**The sum.**
Σ = E[(1+d₀) a₁ (b₀+b₁+2c₀)] + E[(1+a₀) d₁ (b₀−b₁+2c₁)] + E[a₀d₀ − 3a₀ − 3d₀ − b₀(1−a₀d₀) + b₁(d₀−a₀)].

**Bound [Lean, U].** Σ ≤ 7 + 16η, under these hypotheses:

| Hypothesis | Where it comes from |
|---|---|
| Definite single record in each run, fixed by start and choices | the law is deterministic |
| Answers of A and D do not depend on what B or C ask; B's not on C's; C's not on B's | finite reach, proved from the neighbourhood rule |
| One law of the start for all choices | free settings; assumed, as in Main 3.3 |
| Every run counted | assumed |
| Records stay as made until they are compared | assumed; a law that rewrites B's record later escapes |
| A's question changes any chance about (d,b,c) by at most η; D's question any chance about (a,b,c) by at most η | silence, a demand on the result |

A's record may depend on D's question or the other way round; the order of A and D does not matter.

**Proof in five lines (η = 0).**
1. For signs, a₁(b₀+b₁+2c₀) ≤ 2 + (b₀+b₁)c₀. Likewise d₁(b₀−b₁+2c₁) ≤ 2 + (b₀−b₁)c₁.
2. The first right side contains nothing of A. So by silence its average with (1+d₀) is the same when A asks 0. The second is treated in the same way with D.
3. Now everything refers to one run in which A and D ask 0. There b₀, b₁, c₀, c₁ all have definite values, because B and C cannot reach each other.
4. If a₀ = d₀ = +1, Bell's limit (b₀+b₁)c₀ + (b₀−b₁)c₁ ≤ 2 closes the sum.
5. The other three cases of a₀, d₀ are checked directly. ∎

**Quantum value [Lean].** Four qubits, order A D B C, state 6|0000⟩ + 7|0011⟩ + 4|0101⟩ + 8|0110⟩ + 6|1000⟩ + 2|1001⟩ − 2|1010⟩ − 6|1011⟩ (length² 245). Questions Z and X for A, D, C; (Z±X)/√2 for B. Then Σ = (10864 + 12928√2)/3920 ≈ 7.435. The best value found is 7.461 [numerical].

**For a cellular law [Lean, U]** (`must_signal`). Law with any bounded neighbourhoods; labs write their choices into their own cells at their own ticks; records read their own cells. If A, D, B show the quantum table when C waits, and A, D, C show it when B waits, then η > 1/40 when both ask early.
- Nothing is assumed about results when both ask early. "Quantum when one lab waits" is a hypothesis on the same preparation at different timings. That A, D, B then keep the same table when C hurries is proved from reach.
- The hypotheses on places can be met: one cell per tick, A and D in the middle, B and C at distance L on the two sides, early questions at tick L+2, late ones at 4L.
- The least signal of any four-lab model with this table is (7.4354 − 7)/16 = 0.0272: the bound Σ ≤ 7 + 16η is attained [numerical]. About 4,300 runs reveal it.
- The full table is not needed. If Σ > 7 in runs where B or C waits, the signal is at least (Σ − 7)/16 when both hurry.
- The number of starts may be infinite [Lean `bound_measure`, `reviews/X4`].
- **The signal is faster than ordinary matter** for every ordinary speed u below the hidden speed v, with suitable places: if B and C sit at share β of the way from A to D, the condition is u/v < β/(2−β) [proof].

**Smallest number of labs.** With three labs and two questions each there is no such inequality [reading]. With three questions of three answers for one lab there is; I rebuilt its bound −2 [numerical], but quantum theory passes it only by 0.0003 [reading]. Four labs give 6 % of the bound instead of 0.015 %, and a shorter proof. Two labs alone give Bell's limit in the synchronous case, but no signal.

## 2. What escapes

| Escape | Is it excluded? | Road or excuse? |
|---|---|---|
| All labs inside each other's cone | No. Then the hypothesis fails and any table is possible | **Excuse for large experiments.** With distance L, timing better than L/(hidden speed) is enough; this gets easier as L grows |
| Hidden speed too high for any experiment | Not by logic | **Not open to OI's reference lattice, if light is its wave.** There reach / wave speed is √3 along the axes and 1.17 on average over directions; see the answer. For another law it is an extra number without a reason |
| Pauli questions on stabiliser states, one qubit per lab, only one pair of labs out of reach | **Not excluded**: the whole quantum table can be copied silently, even when both ask early [proof; finite: 60 of 60 two-qubit states] | **A limited road.** Such tables never give S > 2 for that pair. With three labs mutually out of reach (GHZ) exact copying ends; silence is still possible, but the table is then not quantum |
| Approximate agreement | With 6 % white noise the example state no longer shows a contradiction [numerical] | **Real gap, but a prediction, not a success.** The law still falls to S ≤ 2 in synchronous two-lab tests |
| Quantum inside reach, classical when synchronous | Not excluded for two labs | A different theory from quantum mechanics; testable |
| Links that depend on the state, with unlimited reach | Not covered: "Outside" fails | Open in both theorems, and the option adopted in Main 3.3. A silent law with this table must carry influence without any speed limit [Lean `silent_needs_influence`]. Links that pass news on at a bounded number of cells per tick are excluded; so are old links that do not pass news on, when a new link must first grow [proof, `reviews/X4`]. Open: link ends that read each other without delay. Limits for comparing pairs (#2125) apply there |
| Settings tied to the start | Not covered | Gives up free choice |

Why the stabiliser case escapes: once the other labs have answered, B and C hold a two-qubit stabiliser state. Its single-qubit Pauli tables contain only 0 and ±1 correlations, matched one to one, so shared coins reproduce them.

**How the violation shrinks.** Not with distance or time. The table and the signal stay the same at every scale; only the required timing changes. It shrinks with noise. Whether more labs give larger signals is open.

## 3. Mechanisms examined

| Mechanism | Bell assumption avoided | Does it follow from the dynamics? | Verdict and killer |
|---|---|---|---|
| Fixed lattice, reach near the wave speed (OI's reference law) | none for synchronous wings | – | S ≤ 2; two-lab tests |
| Any finite hidden speed, silent, quantum when connected | (3) inside the fast cone | yes | **Excluded** [Lean] |
| Toy law 1: message to the partner carrier, hidden noise copied | (3) | yes, by a designed contact | S = 4 inside the cone, 2 outside [finite]. **Killed:** a second source on the same noise line gives a certain signal |
| Toy law 2: noise marked as used | (3) | the mark is written in | Survives that attack. **Killed:** B uses a complete pair of its own as a detector of hidden messages; certain signal |
| Toy law 3: messages act only on carriers with the same hidden label, K labels | (3) | labels written in | Signal 1/K per detector pair [finite for K = 1, 2, 4]. With equally likely labels n pairs give 1 − (1 − 1/K)ⁿ. **Finitely many values cannot hide it** |
| Messages guided along a trail laid by the carriers | (3) | not built | Open; this is the case of state-dependent links |
| Pauli questions on stabiliser states | none needed for one pair | – | Silent, but no S > 2 for that pair |

**Toy laws in detail** (`law1d.py`). One dimension, reach 1, deterministic, not reversible. Ordinary carriers move one cell in three ticks, hidden messages and noise one cell per tick. A source copies one hidden digit s into two carriers. A question y gives s + (message)·y and sends y towards the partner.
- *Why one pair is silent:* every single answer contains s once, and s is even and unknown. The carrier is used up by its question, so asking again is impossible. That is a rule put in, not a result.
- *Preparation:* anyone who can write s signals at once.
- *Comparison of pairs:* the law has no such contact. If true comparisons are added, the limit 2 + 2/√N of #2125 applies.
- **Negative control:** with one more hidden digit the same law gives exactly E = 1, 1, 1, 1/2. It is just as silent for one pair, and the quantum test rejects it. So this mechanism does not favour quantum values.

**Detector argument [proof, for this class].** Hidden messages carry one of K contents and act on any carrier of matching type that they meet. Local pairs come from the same kind of source as the distant one. Then a local pair has the matching type with chance at least 1/K, and its two halves disagree if a message arrived. So silence needs messages that cannot meet a foreign carrier at all.

## 4. Strongest objections to the main result

1. **It demands quantum agreement for one special four-qubit table.** A law could fail to show that table in every timing. Then nothing is excluded; it simply is not quantum mechanics. The result limits "quantum-compatible", it does not refute the law.
2. The four-lab state has not been tested in the laboratory to our knowledge. The clean experimental exclusion is the synchronous two-lab test.
3. Free settings and equal starts are assumed.
4. "Visible" means visible to three labs that bring their records together. That it is faster than ordinary carriers depends on the places and speeds.
5. The core idea is published.

## 5. Joined with line B5

Choices made inside, from sources with fixed chances given all other cells, have the same effect as choices imposed from outside on one common start [Lean `inside_is_outside`]. So the theorem holds in a closed finite world in which nothing is written from outside [Lean `closed_must_signal`, `reviews/X4`]. Not included: small dependence of the chances on the rest, and starts that are not independent.

## 6. Recommendation

- **Close** the class "fixed neighbourhood, hidden sector faster than all ordinary matter". Scope: bounded neighbourhoods, free settings, every run counted, silence, quantum tables whenever the labs are connected.
- **Do not** offer "very fast hidden influence" as a way out for OI.
- **One depth question, if any:** *Can a law of finitely many values guide hidden messages along trails laid by the carriers, so that no foreign carrier ever meets them, for all layouts of up to two pairs and three readers?* Smallest example: two pairs on a small 3D grid, S > 2 for each, exact even chances for every other reader. Stop at a silent example, or at a proof that a crossing, a shared cell or a comparison of the pairs always leaks. In either case the reach of a trail must grow without limit, or the theorem above applies.

**Files.** `FiniteReach.lean` (no sorry; axioms propext, Classical.choice, Quot.sound). `check.py` (3 s), using `s4.py`, `rem.py`, `law1d.py`. Checked by one opponent, `reviews/X4`.
