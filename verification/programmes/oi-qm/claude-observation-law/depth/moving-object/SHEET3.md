# DEPTH SHEET 3 - tie rules that keep A=sum a_c and sum a_c^2 (d=2)
Class T: d|A: reflect as in the node rule (fixed). A odd: any map of the four incoming numbers to four outgoing whole numbers with the same A and same sum of squares, commuting with the
 8 lattice symmetries and with the global sign, injective (so reversible); may depend on all four values. No extra state.
Hand result to be used: if the lone +-1 passes, a lone 1, 2 (->1), 4 (->2->1) at the front edge always runs on; so any mover with every |a|<=2 needs "lone 1 returns".
S1 complete lazy search: every start with total energy E<=5 (then 6 as far as the budget goes) in the even cells and, separately, the odd cells of a 3x3 box; at each undecided odd class branch over ALL
 allowed maps; follow 48 ticks; stop at recurrence, at width > 9. HIT = recurrence with non-zero shift slower than 1.
S2 sampled: starts with E 7..16, random, same branching (random branch choice), as many as the budget allows.
CONTROLS: the same program with W's tie rule must find the known glider (E=16 in this count) and must not call light-speed units hits. Every hit is re-run by the independent Python program.
S3 any hit: sound test in the warm state of the same rule with "pass" for all classes the hit does not need; compare axis/diagonal.
PREDICTION: hits exist (40 %); if they do, sound survives with small damping because only cold cells return. FAILURE as in SHEET.md.
