# BFS (written before any computation)
World: cell part Λ, configuration (λ1..λn), distributions μ; V = one-cell effects (helpers allowed), S = span of one-cell preparations, W = pair effects.
| Route | Expectation | Cheapest refutation / check |
|---|---|---|
| B1. "LT passes from the list to the visible states" | False. A part that is never prepared nor read alone (value hidden, but equal/unequal between two cells visible by a contact) | smallest cell: 2 configurations force LT; try 3 with a one-to-one contact |
| B2. "It passes if single readings reveal the whole part" | True but then the cell is classical | one-line linear algebra |
| B3. "It passes if every configuration of a part can be prepared alone" | True (other cell = helper), but then every state is a mixture of products, so no links, so no quantum bits | look for a hidden step using readings; test on route B1's world |
| B4. "Exact condition: visible products span" | Equivalent to LT: reformulation | direct proof both ways |
| B5. World T as a list world without signals | Possible? correlations of T factorise, so no Bell obstacle; needs shared memory | Exact comparison of all joint probabilities in random circuits; each cell must use only its own record |
| B6. Real quantum bits as a list world without signals | Impossible, also approximately (CHSH 2.8 with rational settings) | exact number |
| B7. With signals between the parts | Everything can be imitated, so the list says nothing | trivial construction |
Order: B1, B3, B5 deep; B6, B7 short.
