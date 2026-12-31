# #868 / #2045 · What reaches the origin and what the receiver does

Bounded physical audit, 26 December 2026. This uses the approved plan, the Option B physical report, checks and history, and the physical critic's report. All statements concern binary N1 under the specified independent fair starts unless a control is named. No change of premises or status is proposed.

**Earliest obstruction.** On the one-sided geometry, even a reader of the entire apparatus history up to tick 1 cannot select either exact preparation. At least 7/32 of the selected trials have the wrong parity. This covers arbitrary joint decisions from those data. The same claim fails for the enclosing geometry. In that geometry some early histories suffice to predict the two values together. Sorting those histories would still require a physical process. Neither argument decides all possible preparations.

## One trial and its incoming past

Write I, J, K for the positive coordinate unit vectors, O for the origin, R = I+J, and P[t] for the bit at site P at tick t. Write F(s) = floor((s+1)/3) modulo two. It is one precisely at 2, 3 and 4 in a sum of six bits. Each update takes the exclusive or of the previous centre and F of the current neighbour sum. Each of these seven inputs has the output's coordinate sum plus tick modulo two, called its colour. All scalars, including those of the apparatus and exterior, obey that rule. Disjoint initial colours are independent here.

The one-sided box has first coordinate 1 to 4 and other coordinates −1 to 2. The enclosing box has coordinates −1 to 2, omits O and includes 3I. Each has 64 sites and 128 entries per state. No boundary value is set. For any output at t ≥ 1 trace the sites at Manhattan distances t, t−2, … on slice 0 and t−1, t−3, … on slice −1, stopping at the last non-negative distance. This follows by a unit step to a neighbour or a two-tick step at the centre. Take the union for all observations and triggers. For the pair R[6], R[7] alone the union on slice 0 is the whole ball of radius 7, and on −1 the ball of radius 6. These have 575 and 377 entries, using 4d²+2 sites at distance d > 0. The corresponding balls on slices 2 and 3 have radii 3 and 4 and contain 63 and 129 entries respectively. For a complete apparatus history through tick 12, a sufficient margin on both starting slices is 12 in all directions around the apparatus and O. The margin describes incoming data, never extra apparatus.

Any consecutive pair of slices has independent fair bits before a filter. Given a current slice the next adds a fixed field to a fresh independent fair previous slice, so induction preserves that law on all finite sets. This also gives full support for alternative finite assignments on a single cut. It gives neither a physical inverse nor permission to rewrite entries.

## The first arriving carrier

I is the only one-sided neighbour of O. At tick 0 its current value already enters O[1]. Tick 1 is the first arrival from the specified initial current slice. O[1] later enters O[3] directly as the previous centre. There are also paths through the intervening neighbours, so that direct occurrence alone gives no net transfer guarantee. I[−1] enters I[1] as its previous centre. R[0] can enter I[1] and J[1], with J outside the one-sided apparatus. The two target entries are

    A = O[2] = O[0] XOR F(I[1] + sum of the other five neighbours at 1)
    B = O[3] = O[1] XOR F(I[2] + sum of the other five neighbours at 2).

The input I[2] for the second target itself uses I[0] and its six neighbours at 1, including O[1] and R[1]. Enclosing O brings all six incoming positions into the apparatus. It leaves the actual influences unchanged.

Take the high input I[1] as the candidate trigger by tick 1. No mark of trial eligibility is assumed. Its effect on A is real when the other five sum to 1 or 4. In that case changing the input with all other immediate arguments fixed changes A. Both alternatives have support. The sensitivity frequency is 10/32, independent of the input. The high input is present on 1/2 of attempts, effective on 5/32 of all attempts and ineffective on 11/32. The low input occurs on the remaining 1/2. The absence, effective high and ineffective high groups give each target word unconditional masses 1/8, 5/128 and 11/128 respectively. Indeed O[0] still masks A on the independent cut 0,1, and B is fair in the other colour. The same local sensitivity applies to the other arrivals on their respective cuts. This is a naturally occurring interaction. No trial clock, success flag or choice between U and V follows from it.

## One-sided exclusion even with joint early data

Allow **any** positive event decided by the complete one-sided apparatus through tick 1, including −1 and 0. Even giving it the entire colour of B does not change the bound. Hold fixed all initial bits except the five previous entries q[−1] for q in {−I, J, −J, K, −K}. A previous entry at that cut enters only its own next centre by tick 1. These five cannot affect the available early data. They also cannot affect B at any stage, by colour. In particular O[0], I[1], B and the early decision are fixed.

The five q[1] values are independent fair bits under these variations, since each adds a fixed shift to its own hidden previous value. For I[1]=0, F vanishes at remaining sums 0, 1, 5 with multiplicities 1, 5, 1. For I[1]=1 it vanishes at 0, 4, 5 with multiplicities 1, 5, 1. The other 25 assignments give one. Thus either proposed parity has at least 7 wrong assignments in every group of 32. Averaging gives

    (7/32) Pr(E) ≤ Pr(E and A XOR B = p) ≤ (25/32) Pr(E)

for either p and every such event E. This also holds for an early prediction p depending on the available data. The rates for a specified parity cannot reach one on any positive early branch. Failed or absent triggers do not change that conclusion.

This is a bound on the fixed O[2], O[3] under the unmodified law. A later physical routing decision that depends on new data, a condition on exterior arrivals or a choice of a different target is outside this argument. A pre-existing cue that only starts a process is covered as a selector only when the entire decision which attempts count for which class is already fixed by the indicated data.

## Equal-size challenge to that exclusion

Here is a diagnostic cylinder of early **enclosing** data, a set of histories defined by finitely many entries. It tests the same arrivals and targets, with no change of budget or dynamics. The two bits a,b below label four disjoint sets for the analyst. The values listed below are conditions on actual histories. No entry is written and no other condition is imposed.

* At tick 0 set (−I,−J,−K) to (1,1,1) and (I,J,K) to (a,1,0). Set 2I to 1 and I±J, I±K to 0.
* At tick 1 set the six neighbours of O to 0 and (2I,2J,2K) to (1,0,0). Of the twelve sites ±e±e′ for distinct positive axes e,e′, set the three with both signs negative to 1 and the rest to 0.
* Require I[−1] = b.

The update at I gives 0 = b XOR F(1+O[0]), hence O[0] = b and A = b. Write v = O[1]. Each negative neighbour at tick 2 sees sum 2+u+v, where u is the corresponding unknown exterior bit at −2e on tick 1. F is one throughout that range. Its previous centre was 1, so its output is 0 whatever u and v. At I,J,K the sums are 1+v,v,v. The three outputs are a XOR v, 1, 0. Thus B = v XOR F(1+(a XOR v)) = a. No observation or fixation of v is needed.

There are 11 specified entries at tick 0 and 21 at tick 1. On this cut the last requirement is equivalent to the extra bit O[0] = b. Each word (A,B) = (b,a) therefore has an indicated cylinder of weight 2⁻³³. The union has weight 2⁻³¹. An analyst pooling by parity would get the exact tables at 2⁻³² per class and discard 1−2⁻³¹ of all attempts. These classes require a union across two different assignments each. No device for such pooling, retained label, common unconditioned response or source-independent surroundings is obtained. In particular I[1] is low throughout. This control cannot be substituted for a successful high-trigger trial or joined to the unfiltered receiver odds.

The calculation at I also clarifies sharpness of the earlier bound. Retain only the five tick-0 restrictions at 2I and I±J, I±K. These lie in the one-sided box and have probability 1/32. Then O[0] = I[−1] XOR I[1]. If given B's whole colour as well, an analyst could predict 1 XOR O[0] XOR B, wrong on exactly the seven assignments with F = 0 out of 32. This attains the bound with the enlarged information. Sharpness for the unaided box has not been inferred.

Any positive finite cylinder occurs spontaneously somewhere almost surely under independent disjoint translates. At the specified apparatus the quoted small probability still applies. Neither existence nor rarity establishes an ability to identify, repeat or exploit the cylinder. The example defeats a claim of insufficient early information for **every** geometry. It does not defeat the obstruction to a single-colour selector or an intersection of two separate colour filters. At fixed target each such intersection has rectangular support because its histories factor by initial colour. Neither of the two required supports is rectangular. Shared timing or routing entirely within either colour remains subject to this factorisation when conditioning on one fixed pair of separate successes. Pooling several pairs of successes by their relation needs its own physical account.

## The same receiver after the source has moved on

First retain **all** attempts. Option B's four-tick channel applies on the uniform cut 2,3, before conditioning. The two entries A,B each occur with either value equally often, and each pair with probability 1/4. Put Y = R[6], Z = R[7]. For either input value the corresponding output disagrees with it with probability c = 33011/65536 and agrees with probability w = 32525/65536. These are physically occurring signals. Some supported changes of just a target bit on the pair cut change the corresponding receiver entry, since otherwise independence of the cut would make the correlation zero. Such a change is a comparison of possible histories, with no means to impose it assumed.

The two channels separate by colour. Each row below gives the probability of the indicated receiver value being 1. The complete row before any further selection is their product law, meaning two independent Bernoulli variables with those probabilities.

| A B | Y | Z | Probability of Y = Z |
|---|---:|---:|---:|
| 0 0 | c | c | c²+w² |
| 0 1 | c | w | 2cw |
| 1 0 | w | c | 2cw |
| 1 1 | w | w | c²+w² |

Supplying the analyst's U and V on the same cut with the same independent background gives an equality gap (c−w)² = 59049/1073741824. The two groups each occur with weight 1/2 if sorted externally. A one-colour transcript has the same law in both groups, including timings, failures, notes and choices made entirely within that colour. Indeed the complete input sector has the same distribution in each. A calculation that first selects a trigger, setting or special start must justify its own response law. The table above is not a conditional channel for the enclosing cylinder or for an effective high trigger.

### Actual consumption and the distributed challenge

Y is current at 6 and previous at 7. Z is current at 7 and previous at 8. Both are physically in R at 7, after A and B have left the centre pair at O. The two values enter later updates without any chosen reset, inversion, external timing signal or overwrite. In particular, with N(t) the sum of R's six neighbours at t,

    R[8] = Y XOR F(N(7))
    R[9] = Z XOR F(N(8)).

Each previous entry necessarily switches its output when varied with the other immediate arguments fixed. The alternative cuts 6,7 and 7,8 respectively have full support. Each tap in the unfiltered law disagrees with its immediate record on 50/64 = 25/32 of attempts given either record value, since 50 six-bit words have weights 2, 3 or 4. Agreement occurs on 7/32 and no entry is missing. The pairs (Y,R[8]) and (Z,R[9]) are independent across colours. These are local physical uses, even when no one recognises a code. Neighbour fields conditional on earlier targets can be correlated with them. Multiplying the tap and receiver odds to predict the target at 8 or 9 would assume an unwarranted independence.

Take the later action to be the update at R and that at its neighbour I at tick 10. R[8] enters R[10] as previous centre, while R[9] enters I[10] as a neighbour with sensitivity 5/16 at that individual cut. This challenge allows the two parts to act at once with no combined bit. A genuine joint effect could, for instance, determine which receiving paths are effective. Here **every argument** of the R update, including what makes a particular route effective, belongs to A's colour. Every argument at I belongs to B's. Fix the complete background on 2,3. For the four supported target words the labelled pairs of local transitions must have the form

    00  (L₀,M₀)       01  (L₀,M₁)
    10  (L₁,M₀)       11  (L₁,M₁).

The same statement applies if each entry includes the whole corresponding colour's paths, actual uses, delays and failed relays. No route in one part is changed by varying the other input. A joint pattern can still have unequal U and V rates. Merely counting simultaneous local changes or comparing their spatial or temporal coincidence would confer that recognition on the analyst. A later process that exploits such a relation without a scalar readout would have to be identified and tested in its own right. Calling two parallel transfers a joint action gives no such process. Choosing a location from one colour and reporting the other there would also require a physical implementation of that choice.

The target can feed neighbouring arguments by paths bypassing R[6] or R[7]. For instance on the even route, paths from O[2] to an R-neighbour at 7 can approach via other sites at tick 6. The odd route has the translated possibility a tick later. The stated single-cut variations do not fix the entire earlier source and all bypasses. They are not matched physical path removals. No intervention selectively disabling either record while preserving the rest of that population has been supplied. There is no attribution of a joint response to both records.

### What survives to tick 12

The previous-centre links continue from R[8] to R[10] to R[12], and from R[9] to R[11]. These are actual successive uses of entries. The immediate sensitivity at each link does not imply an end-to-end probability for a sequence. Other paths can reconverge. At 12 the current pair is R[11], R[12], with no automatic readout of Y,Z or A,B.

For each of A and B separately, the externally calibrated inverted signal on arrival gives, for **each** true value, correct c, wrong w and missing 0 after four ticks. The unconditional correct yield is c for that task if every attempt counts, or c/2 contributed by each value. At 7 the stored Y gives the same figures after five ticks for A and Z after four ticks for B. This calibration is an analyst's convention. It has no additional physical clock, guarantee of a selectable answer or demonstrated delayed recovery. Above-chance correlation at arrival alone gives no deadline-12 guarantee.

| Requirement at matched cost | What the same history establishes |
|---|---|
| Either individual reading, with no comparison | Both raw inputs are present at 7. A physical option to make either delayed calibrated reading on demand remains unverified. |
| Both reading orders | The two previous-centre uses have fixed order, Y then Z. Z can affect a neighbour before it reaches its own previous-centre use. Neither observation gives two selectable orders of calibrated readings on the original specimen. An external observer of the pair could inspect either first. |
| Compare, act, then offer either reading | No usable comparison and action branch with controls has been identified. There is no common post-action population on which to test the two alternatives. |
| Equal delay, unrelated interaction, spare memory and recovery | The passive dynamics already move the records with time. Both arms would need the same 64 sites, horizon 12, background law and access to extra notes, copies, reversals and feedback. No independently triggered matched idle, unrelated or recovery branch has been justified. Every spare site's scalar inputs still obey the colour rule. |

The loss of the literal pair after tick 7 occurs even in passive evolution. Reversibility on complete slices does not deliver a local reversal, and the absence of the old pair at R gives no proof of lost information. No error rates for an unavailable operation are assigned. In particular two successful branches on disjoint selected populations, an extra specimen or a free read of all earlier states would not establish preservation. A causal cost would require both baselines at the same deadline, checking individual disturbance first, a balanced physical comparison alternative, and a common population after each allowed recovery before choosing either reading.

| Capability | A via Y | B via Z | Relation between records |
|---|---|---|---|
| Presence | O[2], R[6] | O[3], R[7] | Both entries at R at 7 |
| Causal influence | Supported changes of A can reach Y | Supported changes of B can reach Z | Separate sector paths |
| Acquisition | Four-tick signal | Four-tick signal | Joint law differs for supplied mixtures |
| Accessible retention | Previous input at 7 | Previous input at 8 | Coexistence at 7, no demonstrated joint retrieval |
| Affordable decoding | External inversion | External inversion | External equality |
| Physical action | Enters R[8] | Enters R[9] | No identified interaction using the relation |
| Use with other options preserved | Unresolved | Unresolved | Unresolved |

The external calculations cost one elementary operation each given the indicated values. Internal acquisition of the required arguments for a selectable decoder, physical execution and resource costs remain open.

## Nine-step account

The status in each row applies to the physical item named. The externally supplied diagnostic at step 3 is kept separate from a native source claim.

| Step | Status | Scope |
|---|---|---|
| 1 · Incoming carrier and candidate trigger | law-generated | I[0], I[1] and the stated sensitivity. No herald. |
| 2 · Production of target entries | law-generated | O at 2,3. All four words occur on all-attempt sampling. |
| 3 · Matched U,V for the channel test | externally supplied | Analyst's two parity groups. Exact one-sided selection from data through 1 is excluded. General native production is unresolved. |
| 4 · Individual signals | law-generated | R at 6,7. Unfiltered channel and physical sensitivity. |
| 5 · Brief physical retention | law-generated | Two slots at 7, each used again. Accessible longer storage is unresolved. |
| 6 · Comparison at 7–9 | unresolved | A fixed scalar comparison is excluded. The two previous-centre updates are separate. |
| 7 · Action on the relationship by 10 | unresolved | Two named local actions and their inputs are present. No demonstrated use of the relation or matched path-removal controls. |
| 8 · Preservation through 12 | unresolved | No common prepared and compared population with matched baselines. |
| 9 · A second calibrated use | unresolved | Continued local updates, with no verified reset, fresh trial or second reading of an original value. |

## Controls and verdict

Option B's archived controls remain separate. At the original biased cut, sorting by even parity weights 00 by 4/5, already spoiling marginal matching. Under the archived shared cause the single marginals are fair but equality with a spectator has rates 3/5 and 1/2, or 17/25 and 1/2 for the sorted shared reference. These are tuple diagnostics, with no translation of the biased figures to a later cut. An independent uniform masking companion cancels the specified sum gap. A fixed independent even companion leaves a conditional gap (c−w)⁴ with joint readout. Neither is furnished here. A retained source tag could separate classes by itself. The planted cross-colour copy can supply a missing bit, while a free previous entry masks it. The archived binary matched-arm event costs 16/2³⁸⁹ with external selection and unfiltered mismatch 1/2. None of these controls enters the trial above.

* **A.** Exact early one-sided selection is excluded on the stated information. The enclosing example blocks the same inference from mere lack of early data there. General native matched preparation remains unresolved.
* **B.** Even with the supplied mixtures, fixed one-colour outputs and internally controlled one-colour histories cannot separate them. The named distributed test has two separate physical uses. A general claim about every distributed recipient would require a justified account of what the recipient can do with the joint pattern.
* **C.** The prerequisites for testing necessary loss are missing. No favourable inference follows from the absence of a comparison, the expiry of the literal records or the lack of a calibrated delayed baseline.

No chain retaining both capabilities after comparison, benchmark score or conclusion about quantum selection follows. This audit used structural reasoning and archived counts only. No simulation or new executable check was run.
