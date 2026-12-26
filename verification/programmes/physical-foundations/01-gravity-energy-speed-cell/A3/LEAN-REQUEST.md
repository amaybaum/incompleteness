# Lean request (A3)
Done already: Graph.lean (3.6 s so far): papers_no_loop, sizes_loop, sizes_cut, suspected, combined_cut, combined_needs_two. Axioms propext, Quot.sound only. The statements concern the table in graph.csv.
Useful independent checks, in order:
1. T2 over the rationals: for G, e, s > 0 put h = e²/(4 G s); then e²/(4 s h) = G; and G h s·4 = e². Two different G give the same output map (identity), so the loop selects nothing.
2. T6 kernel: c1² P1 + c2² P2 = c1² Q1 + c2² Q2 and P1 + P2 = Q1 + Q2, P1 ≠ Q1 ⇒ c1² = c2² (integers suffice: (c1²-c2²)(P1-Q1)=0).
3. T5 kernel: if for all x in a set with both signs |x|·r = u - q·r … needs analyticity; not worth core Lean.
4. An independent re-entry of graph.csv by a reader who has not seen graph.py, then the same six theorems.
