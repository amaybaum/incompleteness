# V3. Opponent of U5: closed world, own history, final escape

O = observer (finite region, both slices), V = outside, J bits read, N = number of ones among them, 2q = ticks between two bits, 2p = first arrival, E = p + qJ + N (bit J is read at tick 2E). Ticks are slices of the raw rule.

## 1. Answer
1. U5's Lean files are correct. The central sentence joins three facts of different weight: *counting* (a finite observer cannot hold a long history), *reversibility* (what it lacks is outside), and *definition* ("own history" = everything that came in). "Which it no longer has" is only true at one moment. It is not permanent by law.
2. **Permanent loss is now a theorem for one explicit device** [Lean, new]. The endless reader, left alone: from tick 2E+3R on, a window of any size R shows, for ever, nothing about the bits read except the number E.
3. **It is not permanent against every action.** One cell changed near the device 60 ticks later brings a past bit back [finite, two programs]. Reason: the echo of a bit runs down against the incoming stream and is slowed. If the stream ends, no action at all can fetch the past [Lean].
4. **The delay is a real summary of the past.** The outside tells it again with every new bit. Together with a count of the bits read, it gives the number of ones, for ever.
5. The word "permanent" belongs to device, preparation and behaviour. Nothing here is a law about observers.

## 2. Lean statements against wording
| Statement | Verdict |
|---|---|
| `candidates`, `known_now` | Correct. Restate that a map is one-to-one. Empty if O is infinite (the count is 0 there) |
| `own_history_leaves` | Correct, any laws. **"No return" is built into its type:** `stream` gives every departure a place of its own and never lets it in again. So it cannot be used to argue for permanence. *It does not fit a region of the rounded rule:* the neighbour cells read O at every tick, are read by it at every tick, and stay |
| `past_is_outside` | The usable form, no such assumption. Exact instance: O × V = whole finite world. On the infinite lattice the start is only injected into (O now, V now); I proved that case (section 3). The table's weak point "each arrival meets O once" can be struck |
| `outside_total` | Correct, elementary. "For ever" is honest since Φ is any power. Applies to the whole outside only |
| `order_account`, `harmless_iff` | Correct, one tick. Fresh independence is needed again at each tick. In a closed world this fails as soon as something returns |
| `surface` | Correct, fits the rounded rule exactly, real reacting outside included |
| `no_vault` | Correct, not empty. Excludes only quantities that are conserved *exactly*, against *all* neighbour values. See section 6 |
| `train_iff`, `spaced_free` | Correct; the train is endless in both directions |
| `never_returns` | Correct. "Whatever happens below" is conditional: the plane must show a free record at all later ticks. An observer that emits otherwise is not covered. For the reader the condition holds (`record_free`) |
| `E_returns`, `lone_law` | Correct. A trace returns; whether it can be read is section 5 |
Hypotheses are satisfiable everywhere. W4 [proof] and the random-density fit were not checked by me.

## 3. The central claim taken apart
**Reversibility** [Lean] `Share.exact_share`. If (O now, V now) fixes the start, then for ANY quantity m of the start: what V adds to O about m = what O lacks about m. "Own" plays no part: the same holds for a stone and for other people's history.
**Counting** [Lean] `Share.counting`. O lacks at least H(m) − ln|O|. True in every world, reversible or not. The two together give T2.
**Irreversible world:** the lack is the same, but the outside may tell nothing. So reversibility does not make the observer incomplete; it only says where the missing part is.

| one-bit observer, 6 ticks [finite] | own history | whole outside tells | outside without one part |
|---|---|---|---|
| new bits, reversible | 6 bit | 5 | 5 |
| new bits, overwriting | 6 | **0** | 0 |
| periodic input (unknown phase) | 1 | 1 | 1 |
| known input | 0 | 0 | 0 |
| new bits, outside holds an old random pad | 6 | 5 | **0** without the pad |

- "Noticing new things" means: unpredictable, given the assumed law of the start. Few kinds of event suffice, if their order is unpredictable. Repetition or a known input leaves no growing record.
- The record is a property of the *complete* outside. Parts may show nothing, and nobody need be able to read it.
- Own history = first state + what came in (U5's own formula). So "it leaves a record of its past" says: what came in went out again.
- If the observer carries its waste along, it is not bounded. If it follows the waste at full speed, its state in its own frame never changes: it is frozen [Lean] `frozen`.

## 4. The explicit device: theorem and limits
World(p, a) = endless reader of U2, exact raw rule, word a, any q ≥ 2, p ≥ 1. All in Amnesia.lean, core Lean.
- **`fresh`.** For R ≥ 1, n ≥ 2E+3R−1, |z| ≤ R, all columns: World(p, a) = World(E, rest of a from bit J on). *Proof:* U2's explicit field; an echo of an old bit meets at most R later signals inside the window and is delayed two ticks by each; so nothing older than bit J is left.
- **`amnesia`.** Two pasts, even of different length, with the same E and the same rest: the same window for ever, contact cell included. So 01 and 10, or 000 and 11 (q = 2), are never distinguished again.
- **`archive`.** For every z ≥ 1 the world is a record that moves up unchanged. Bit j stands at height n − 2E(j). The upper half alone holds all bits read, in readable form. `record_free`: U5's `never_returns` applies.
- *Amount* [proof]. Of J fair bits, known J, later bits independent: the window tells for ever at most H(N) ≈ ½·log2(πeJ/2) bits. For J = 64 that is 4 of 64.

**Does the clock shift give lasting access?** Yes, to one number. Each new signal crosses all old echoes, which still run down in the lane, and is delayed by two ticks each. The count is thus kept *outside* and shown again each time. Known to the observer:
- arrival tick only: E = p+qJ+N, which mixes length and ones;
- arrival tick and J: N exactly. This needs a counter without bound, which a bounded observer does not have;
- without any counter: for even q, the arrival against the phase of the device's own source shows whether N is even or odd [finite, check 3]. It shows nothing more, since the source repeats after four ticks [Lean `Eternal.periodic`].
So "it keeps nothing" would be false. "It never again has the order of the bits" is right.

**Fetching the past back** [finite]. Pasts 01 and 10, then only ones, q = 2. The two worlds agree in |z| ≤ 2 from slice 13 on. Change one cell there at slice 75, the same in both. From slice 155 on the window differs again. Of 360 single cells 22, 16 and 9 do this (action 0, 60, 140 ticks after the first slice tried; watched for 220). Without action: never. Stream silent afterwards: none of 360, nor of 1,500 random actions. With random later bits: 18 at once, none after 60 or 140 ticks in the 220 ticks watched.

**Light cone** [Lean] `out_of_reach`. Take two worlds that differ, if left alone, only at |z| > L+(t−T)+2. Whatever acts in |z| ≤ L from T on, errors and new machines included, never meets a difference, provided it acts alike as long as it has met the same. `reader_out_of_reach`: holds for the reader when no further ones follow. *Assumed:* whatever stands far out is part of the free worlds; a mirror waiting there breaks the hypothesis. For an endless stream the upper copy is out of reach, the lower one is not.

## 5. Permanence and preparation
Signal passes a region of 144 possible wrong cells (3×3 columns, heights 1 to 8, two slices). Exact law of the window's whole later history, ticks 12 to 120 [finite, first line also by a second program]:

| Outside | returned, wrong cells known | unknown |
|---|---|---|
| clean | 0 | 0 |
| one wrong cell | 0.104 bit | 0.041 |
| two | 0.212 | 0.081 |
| density 1 % (at most two) | 0.107 | 0.040 |

For known surroundings the returned information *equals* the chance of a visible change. So U5's "return is a trace, not a copy" is too weak there: it is the full bit, with that chance. With unknown surroundings about 40 % of it remains. Whether all of it returns in the limit at positive density is open.

## 6. no_vault and real surroundings
- No contradiction to U4's phase bit: there the neighbours carry the bit too. Whole-class flips change cells of O itself, which free *neighbours* cannot do.
- **Counterexample to forgetting with a real outside** [Lean, S1 `source_untouched`]: the source of the reader keeps its presence and its phase (period 4) for ever, under arbitrary unknown signals in its lane. The outside sees both all the time.
- **"Free neighbours" is more than any real outside can do** [proof]. A neighbour cell in the middle of a face of O has one outer neighbour. If its other five neighbours are 0, their sum is 0 or 1 and it cannot change. So some prescribed neighbour histories never occur. no_vault stays true as stated, but does not show that a real outside can empty every region. The sentence "it forgets everything … in the rounded rule this holds for *every* finite region" must carry the words "if its neighbours were free". U5 says so himself, but only in his section 3.

## 7. What may be said about OI now
> **Strongest defensible wording.** In a world with a one-to-one law, a finite observer whose history is unpredictable by more than ln|O| lacks part of that history at that moment, and exactly this part can be determined from the observer and its complete surroundings together. In the rounded rule there is an exact device that reads an endless unknown message and, left to itself in clean prepared surroundings, never again contains anything about what it has read except one number (length and count of ones combined). All of it moves away above, in readable form.

Conditions: exact cells, no errors; stripes in an endless rod; clean surroundings; spaced signals; left alone, or no further ones.
**Avoid:** (1) "Observers are permanently incomplete by law": a finite closed world returns, a cell beside the exit returns the bit, one action fetches it. (2) "Reversibility makes the observer incomplete": counting does. (3) "The environment knows": only the complete outside, for someone who knows the law of the start. (4) "Own" as if self-reference were used. (5) "It keeps nothing." (6) Any limit on *which* fact can be known: another device could have kept any single bit [reading]. (7) "Every region forgets." (8) A device with errors: nothing in U5 or here covers it. (9) Novelty of section 3: elementary, not searched.

## 8. Controls, files, next step
Controls: unequal E gives different windows; no action, silent stream; overwriting world; all pairs still differ outside. Weakest points: the fetching is shown for chosen dense pasts and small windows; section 4 is one device. Next: a reader whose used bits leave in lanes without counter-traffic. Then `out_of_reach` would give endless reading *and* loss against every action.
Files: Amnesia.lean (new; needs lean.sh and unchanged copies from U2, Waste.lean from U5), m/Share.lean (new, Mathlib, lm.sh; Forget, Export, Stream copied), lean.log (standard axioms only), check.py + check.log (2 s), catch.cpp + catch.log, info.cpp + info.log, RULES.txt.
