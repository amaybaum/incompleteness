# Final review by reader V, word for word

Reviewed commit: `29ea3c0b08f6e76a803e8c9ab44236a5c5f0909f`. Numbers refer to the draft report of that commit.

**REQUIRED**

1. **Section 11, no. 9 is more than a clarification.** Line 102 says the two descriptions use *different* weights. Saying they use the same ones adds a premise.
   - **Proposal:** "state as a condition: the identified transitions, computed with the hidden weights that define the emergent description, have the energy slope β_E; whether this holds is open"
   - **Kind:** "new explicit premise; needed by the rate route, not shown"
   - **Section 12:** "They need no new physics" → "They need no new calculation; no. 9 adds an explicit, unproved premise."

2. **Section 1, the 1/4 without a count.** Every 1/4 set in section 5 and `graph.out` contains the counted entropy change, so the summary uses a route the table lacks (`C/ON-P.md`, C5 alternative; GR 338).
   - **Replace** "Given the first law … count of modes." with: "If entropy is defined by heat divided by temperature, the first law and the horizon temperature (with the measured ħ) give the 1/4 without any count of modes. That this entropy is the counted one is a further premise."
   - **Add under the section 5 table:** "The thermodynamic route to the 1/4 (dS = dE/T) isn't encoded here."

3. **Section 10, "without loss".** This drops the symmetric rate ratio, which isn't a mere reason for H-slope. The rate route needs it, or a weight with the right odds.
   - **Replace the bullet with:** "**Could be simplified:** the lists reduce to H-count, H-slope, one scale for all matter, and the condition in A. That condition replaces the symmetric rate ratio. H-frame, H-Hawking and local boosts move to the reasons."

4. **Section 11, no. 2, second option.** An exactly linear entropy contradicts GR's second-order clause (69).
   - **Replace with:** "limit E = ħω + const to first order; the exact line would need an exactly linear hidden entropy, which the second-order clause (69) excludes (R1, no. 3)"

5. **Wrong line.** Line 158 is only the dimensional formula. The common constants are named at 156.
   - **Section 6:** "42 and 158" → "42 and 156"
   - **`TABLES.md`, `etaAcross`:** "42, 158" → "42, 156"

6. **A list was missed.** Line 636 also puts H-count, H-slope, the horizon and frame conditions, boosts and symmetric rates together.
   - **Add 636** to the lists in section 6 row 1, section 11 no. 11, and `TABLES.md` section 2 ("Text only").

7. **Section 4A omits part of GR.** P's note says both readers missed 206 and 218. I missed them too.
   - **Add:** "Section 3.3 names a consistency condition for shell representations (206) and an identification of transitions (218). It doesn't connect them to the lists for ħ."

**OPTIONAL**

1. Summary: "ħ isn't put in anywhere" → "The value of ħ isn't put in anywhere", to agree with section 6 (universality enters at 94).
2. Section 4A: "unless the temperature is infinite" → "unless both visible states have equally many hidden partners (infinite temperature)".
3. Section 4D: "Part (b) isn't affected, because H-count refers to the first law (58)."
4. Section 11, no. 6: add "whether the error vanishes at zero frequency is open (F)".
5. Section 9: say that reader V also did this review, after seeing the report, so it isn't a second blind check.
6. Sentences unclear to a non-specialist:
   - "*GR* counts transitions on an energy shell …"
   - "The emergent description uses one fixed weight …"
   - "History readback (C4) stands in the class …"
   - "an exactly linear entropy for the exact line E = ħω"

   Suggested opening for the bridge paragraph: "*GR* describes the same jump twice: once by counting hidden states, once as a quantum transition. The two descriptions average over the hidden states differently."

**Answers to the five questions**

- **Lines:** apart from items 5 and 6, I found no wrong citation in sections 4, 6 and 11. I can't check 488, §6.3, §7.2 or Prerequisites (ii).
- **Readings:** mine is represented correctly, and the archived copy of my `RETURN.md` is identical. P's and Q's main classifications match their returns, including P's withdrawal and Q's limit on D.
- **Classification:** "necessary mathematical correction" is right for no. 1, since a theorem lacks a hypothesis. It is right for no. 2 with the wording above. No. 9 is the only mislabelled proposal. I found no misclassified row in section 3. Section 5 is right for the encoded routes.
- **First attack:** A, "one transition can't carry both weights". It survives as a conditional statement: equal counts, uniform fixed weight, unequal numbers of hidden partners. It doesn't show that GR's own channel uses a uniform weight, and the report rightly says "not a contradiction". The summary's claim about the 1/4 doesn't survive unqualified (item 2).
- **Not checked:** I ran neither Lean nor `graph.py`, read record 05 only up to part of its section 3, and didn't recheck the name matching or the controls.

**Verdict:** sound in its main findings, and fit to publish once the seven required corrections are made.
