# B. What experiments does a duality preserve?

**Assessment.** A reversible dictionary can explain agreement on corresponding experiments. Matching observations alone need not give that dictionary. A many-to-one map that forgets inaccessible variables can suffice for prediction.

## Literature

- [De Haro and Butterfield, §3.2.1](https://arxiv.org/pdf/1707.06681) describe duality using states, quantities and dynamics with compatible evaluation. For OI the initial law, accessible readouts and compositions of physically allowed controls must travel with the map. [Pollock et al., Eqs. 5–6](https://arxiv.org/pdf/1512.00589) give a formalism for probabilities under sequences of interventions.
- [Kapustin and Witten, §§6.4 and 8–11](https://arxiv.org/pdf/hep-th/0604151) use physical S-duality in twisted four-dimensional N=4 super Yang–Mills theory. Wilson lines on the dual side correspond to ’t Hooft lines acting through Hecke modifications. Their physics argument uses specific gauge theories and probe operators. The OI observer partition and update have no identified map to those objects.
- [Aharony, Seiberg and Tachikawa, §1](https://arxiv.org/pdf/1305.0318) illustrate why the probe class matters. Theories with identical local correlations on flat four-space can differ in the allowed magnetic or dyonic line operators. This is a precedent for checking the dictionary, not a proof about OI.

## A separating example from this review

Let x be visible and h hidden, with independent fair starts. Write + for addition modulo two. Define

- A(x,h) = (h,x)
- B(x,h) = (x+h,h)
- D(x,h) = (x,x+h).

D is its own inverse, preserves the starting distribution and visible readout, and satisfies DA = BD. Thus all passive visible histories agree, at every horizon. Consider a lab with just one nontrivial control F(x,h) = (x+1,h). Take a visible record at time zero, update once, apply F, update once more and compare the final bit with the record.

| Experiment | A | B |
|---|---|---|
| No flip | x returns | x returns |
| One visible flip | x returns | x reverses |
| Final marginal with a fair start | Fair | Fair |

Indeed AFA(x,h) = (x,h+1), whereas BFB(x,h) = (x+1,h). The joint initial and final observations have disjoint supports with the flip. DFD flips both bits, which restores agreement if that extra control is supplied in B. Every composition of B and F leaves h fixed, so the stipulated controls cannot implement it. This is an abstract comparison with a retained initial record and a stipulated intervention. It does not establish physical implementation by an embedded device.

**Proposed test for Main §§3.2–3.4.** Fix the admissible operations and record capacities before fitting a dictionary. Require each control and its inverse translation to be implementable with the same resources, including delay and unused records. If they are, equality of adaptive histories follows by induction over the matching outcome branches. A single mismatched joint distribution rejects that claim of operational equivalence.
