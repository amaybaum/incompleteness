# D: light and what can be read
Proofs and runs: PROOFS.md. Own work, unreviewed.

## Answer
**Sources: no, if curl fields are taken as plain single-valued numbers. Yes, if w has finitely many values and flow is counted in whole numbers: net charge then exists in steps of q, without a new variable.** The recorded "no net electric charge exists" is too broad.
**Reason: none of the listed principles forces "only curls".** **Preservation: closed under composition; ordinary contacts can break it.**

## 3a. Sources
**1. No-go** *(proved; core in Lean)* [P viii; X]. Suppose:
- field and matter states are independent;
- flow through a surface S depends on field cells and on matter near S, which is calm;
- without matter this flow is zero for *every* field state.

Then no body inside S has net flow, whatever the rule or current. So "div E = 0 in vacuum for every start" and net charge exclude each other. This covers every single-valued curl. Dipoles remain possible.

*Escapes, one per hypothesis:* states tied by Gauss's law (special start); E as a long-range sum over matter (not local); charge as the field's own outflow (2–4).

**2. E = −change of w** *(proved)*. Any charge occurs, but curl-only contacts never notice it.

**3. Whole-number reading** *(existence proved; motion computed)* [P values mod q; X whole-number flow]. Replace each curl value mod q by the representative nearest zero. This still reads only the curl. Net outflow is always a multiple of q; ±q occurs (q ≥ 3).
- Selected rule: such charges occur. Lasting bodies are not shown.
- Rounded curl rule [A, breaks additivity]: a charge pair rested 60 ticks. One brief push moved one charge a step or two; it then stayed to tick 300.
- *Price:* for all starts the vacuum equations hold only mod q. Most starts are full of charges. Here E = curl w; its partner, the change of w, is readable only through its curl.

**4. Smallest changes**

| Change | All starts? | Bounded? |
|---|---|---|
| None; whole-number reading | yes | yes |
| Also read the change of w; rule uses curl of curl | yes | charge mod q; not nearest-neighbour |
| Fourth number *(argued)* | no, or an extra wave | charge mod q |
| Links, charge = outflow (law P) | yes | **yes** |

*Bounded law P* *(proved; hop in Lean; 906 hops, 0 errors)* [A]: |E| ≤ K, hops exceeding K are skipped. One-to-one, exact whole charge. Price: the wave equation fails at the limit.

## 3b. Reason
| Candidate | Forces curl-only? | Prior to the result? |
|---|---|---|
| w may shift by any gradient, matter unchanged | yes, **equivalent** | no: same demand |
| Joint local symmetry (A6) [P] | no: charged matter may read w itself, jointly | yes, but (A6) treats links as data |
| Observer can't access the hidden part [F] | no: doesn't say which part | yes |
| Equal response | no: V = m·w² | yes |
| No preferred background | no: constant shifts allow div w | yes |

Also, a part that never affects anything visible isn't hidden in the sense of (C1) (Main.md:74). *Other principles: open.*

## 3c. Preservation
Safe means: states differing by a gradient go to such states. **Composition keeps this** *(Lean)*.
- *Safe:* collisions within matter, recording a curl, pushes on w that read curls.
- *Unsafe:* exchanging two w cells (10 of 10), recording w₁.
- Converse fails *(Lean)*: two unsafe steps can compose to a safe one.

## Weakest point
Finding 3: motion only under a strong push. Opposite charges two cells apart didn't move, so ordinary attraction isn't shown.

**Failure level:** 1 class; 2–4 model; 3b listed principles.
