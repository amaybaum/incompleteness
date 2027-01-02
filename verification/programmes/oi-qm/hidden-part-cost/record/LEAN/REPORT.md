# LEAN, N12: what hidden digits cost
**All three items of the card are proved.** `HiddenCost.lean` (only Mathlib, nothing copied), output `HiddenCost.out`: rc 0, no `sorry`, no `native_decide`, standard axioms only. About 31 of 190 s. Expectations first (`SHEET.md`, `SHEET.sha`): all held.
## 1. Knowledge against signals (LEAN)
Any finite set of hidden values with any chances; results yes/no; S = value of the standard Bell test.
- `linked_share`: the hidden values at which some result depends on the FAR setting have together at least the chance (|S|-2)/2.
- `one_direction`: in the better of the two directions alone at least (|S|-2)/4.
- `sends_a_bit`, `sends_a_bit_right`: for such a hidden value one bit goes across without error: one side sets it, the other reads it off its result.
- `quantum_value`: at S = 2.83 (2 times root 2) the share is at least root 2 - 1, about .414. It is the same number as Pironio's average of bits (quoted in COMMON.md); here it is a share of hidden values, not a count of bits.
- Controls, `control_reached`: for EVERY value from 2 to 4 there is an example that reaches the bound exactly and gives no signal when the hidden value isn't known (fair digit, pair linked with chance (S-2)/2). `control_four`: S = 4, share 1, no signal.
## 2. Supply (LEAN)
Deterministic world, any state space, any effect of a question on the state, each question chosen from all earlier results.
- `supply`: if after K questions no course of results has a chance above 2^-k, there are at least 2^k hidden starts. Any chances of the starts, fair or not. (`enough_starts`: the same for any function of the start.)
- `supply_runs_out`: with m hidden starts some course has at least the chance 1/m, however many questions are asked.
- Control, `control_supply`: k digits read one by one: every course has exactly the chance 2^-k, with exactly 2^k starts.
## 3. Linked pairs and deciding observers (LEAN)
n pairs, one fair hidden digit each; left result = digit, right result = digit, reversed if both settings are 1. The settings of each pair follow ANY rules from all visible results of the earlier pairs, of both sides.
- `always_four`: the results differ exactly if both settings were 1, at every pair: S = 4.
- `no_signal_with_decisions`: for all rules each side's list of n results has exactly the chance 2^-n. So neither side's own list says anything about the other side's rule.
- Control, `control_known_digit`: digit known, right setting 1: the right result IS the left setting.
## Premises, by hand
- 1: the chances of the hidden value don't depend on the settings. Without this the bound isn't claimed.
- 1: "can send" means: both sides know the hidden value and agreed beforehand; the setting they use differs from value to value. How anybody could learn it is not discussed.
- 2: everything about the start except the hidden part is fixed and known; the questions follow a fixed rule. Outside dice would count as hidden starts too.
- 3: the digits are fair, independent and touched by nothing else; the link itself (how the far setting gets there) is written in. Rules are functions of results; the number of the pair may enter.
## Not covered
- What travels along the link, how fast, and whether a local reversible world can lay it (tasks 1 and 3).
- 1 is a bound on a share of hidden values, not on memory or on the number of bits sent.
- 2 counts starts; it says nothing about supply that is renewed from outside, nor about memory for chances that aren't unpredictable.
- 3 is the case S = 4; no quantum value with deciding observers. Neither list alone signals; both lists together show the settings (their product), as they should.
Nothing here says that OI or quantum mechanics is derived or refuted.
