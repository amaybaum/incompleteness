# Can OI derive gravity? Consolidated assessment of the six-stream programme

28 December 2026. Written for the repository's owner ("you"). Baseline: the published repository at release 3.2.3. No premise was adopted, and no manuscript was changed.

**All authors, critics and second readers were AI agents under one coordinator (Claude). No human specialist has examined any of this.** Until one has, treat even the checked proofs as unpublished drafts.

## 1. The answer

**No. OI doesn't derive gravity today, and this programme found no derivation.** Six investigators started independently of each other, though all are the same AI model, so their agreement counts for less. None of them reached the horizon first law, a universal source, curved space, one limiting speed or a universal constant from OI's own rules.

OI's selected **basic rule** adds the six neighbours, subtracts the cell's earlier value and counts modulo q. The **wave rule** (one third of the sum) is only assumed to describe what observers see. The **rounded rule** is a version for simulations. Nearly all our calculations used the last two. Until the link is proved, they say little about OI itself.

We can now say more precisely why:

1. **Under the basic rule, local quantities soon lose all trace of their past.** This holds on an infinite net in two or more dimensions, if all states count equally (4.13). So the waves that observers should see can't come from simple averaging. The SM paper says that this link is unproved. We know no special start that brings light-like waves back, but nobody has proved that none exists.
2. **Neither OI's basic rule nor its rounded version has an exact local energy with ordinary number values.** This holds in two or more dimensions, within stated limits (4.1). This is proved by machine for both. Starting points for gravity that need such an energy don't apply to these rules.
3. **The derivation of general relativity that we examined most closely uses three things OI doesn't supply:** a local energy that drives the motion, a description in which the numbering of places and moments has no physical meaning, and distances that are themselves variable. Other roads start elsewhere. But all must end at one light cone and one shared, conserved energy and momentum. OI has shown neither.
4. **In the worlds where we could derive the horizon first law, the law of gravity for resting matter was already among the assumptions.** So there the first law wasn't an independent starting point.
5. **Nothing here proves that OI can't work.** The theorems are exact statements about stated classes of laws. Approximate gravity for long waves, or another update rule, remains possible.

**The clearest positive partial result:** Waves of the **wave rule** (not of OI's basic rule) carry an energy density, a flow and a stress that balance exactly in every cell (4.10). That is what the equations of weak gravity demand of a source. So if a gravitational field is added by hand on the same net, freely moving waves can feed it exactly. This doesn't derive gravity: the field, its coupling and its starting state are supplied, and the waves don't feel the field. The total energy is never negative, but the density can be negative in places. For the rounded rule the balance fails. For the basic rule it holds modulo q (4.12).

## 2. How to read this report

| Label | Meaning |
|---|---|
| **Machine-checked** | Proved in Lean. A second AI agent, not the author, compared the formal statement with the text |
| **Checked proof** | Proof on paper, examined by an AI critic or second reader who isn't its author |
| **Proof on paper** | Written out, not confirmed by a second reader |
| **Computed** | Found in a simulation with a control. "Repeated" means that a second AI agent confirmed it with its own program |
| **Argued** | Plausible reasoning, not a proof |

**Three rules occur, and results don't carry over from one to another unless we say so:**

| Name here | New value of a cell | Numbers | Role in the SM paper |
|---|---|---|---|
| **Basic rule** | sum of the six neighbours, minus the cell's value one tick before | counted modulo q: after q − 1 comes 0 | OI's selected rule |
| **Wave rule** | one third of that sum, minus the earlier value | real numbers | Assumed to describe what observers see. Its link to the basic rule isn't proved |
| **Rounded rule** | as the wave rule, but the third is rounded | whole numbers, or modulo q | Used in simulations |

**Nearly all our calculations used the wave rule or the rounded rule.** What observers would see under the basic rule itself was examined only at the end (4.12 and 4.13).

*Local energy* means a sum over cells of terms that each read finitely many nearby cells.

*Spinor* means a pair of components that changes sign under a full turn, as for an electron.

*Other terms:*

- **q:** the number of values a cell can take. In the manuscripts, for example 65,536.
- **Tick:** one step of the rule. **Reach:** how many cells away a rule reads in one tick.
- **Light cone:** the set of places that something at the limiting speed can reach. "One light cone" means one limiting speed for all matter, the same in every direction.
- **Tensor field, spin-2 waves:** the field and the wave type that weak gravity has in general relativity.
- **Surface gravity:** how strongly a horizon pulls. **Unruh temperature:** the temperature that an accelerated observer sees.
- **Hidden noise:** random cell contents that observers don't see.
- **Numbers with #** are issues in your repository.

## 3. The six streams

### A. Where does the horizon first law come from? (#1068)

*The first law says: when a horizon takes up energy, its area grows in proportion, with one factor for all horizons.*

**No world gave it without supplied input.**

- **It follows from three things, by a known argument** *(checked proof; textbook method)*: a local energy that drives the motion and vanishes in total at every place; a settled horizon; and curvature entering that energy linearly, with one constant coefficient. The factor in the first law *is* that coefficient.
- **But this already contains the law of gravity for resting matter.** There the first law is derived from gravity, not the other way round. It also holds in laws other than general relativity, so it doesn't single that theory out.
- **Counting can't give it through changes of bounded size** *(machine-checked, 4.4)*. General relativity avoids this because its energy is read far away *(argued)*.

### B. Is there one energy, and does it act as its own source? (#873)

- **Neither the basic rule nor the rounded rule has an exact local energy with ordinary number values** *(4.1)*. The basic rule keeps one modulo q (4.12).
- **Under the rounded rule, the ordinary energy heats up** *(computed, repeated)*. Take the energy of the wave rule. Rounding acts like random kicks: every active cell gains about 2/27 of an energy unit per tick. For a wave of height A and length λ, the created heat equals the wave's energy after about 178·A²/λ² ticks.
- **A better approximate energy exists** *(checked proof for noisy starts; computed, repeated)*. It smooths over several cells and leaves out each cell's effect on itself. In surroundings that are warm everywhere it has no steady drift, only random scatter. In simulations it stayed within about 2% while the ordinary energy grew up to 25-fold. In cold regions it can fail completely.
- **But it can't be a universal source.** Among energies that are quadratic for strong waves, any that counts almost all waves must heat at nearly the full rate *(checked proof for noisy starts)*. The better energy stays steady only because it ignores heat and short waves. Approximate energies of the basic rule weren't examined.
- **Other rules on whole numbers do keep an exact energy, together with waves** *(existence for strong waves; checked proof, resting on a published spreading theorem quoted second-hand)*. Give each cell six numbers, one per neighbour. In each cell, reshuffle them without changing the sum of their squares, then let each cross its link to the neighbour. The energy is exact and never negative. The stronger the waves, the closer they can follow the wave rule. In a simulation they kept the wave rule's speed, but faded: strength 5 lasted about 45 ticks, strength 40 about 1,000 *(computed, once)*. Those runs used a reshuffling that isn't one-to-one. An explicit one-to-one version faded much sooner, after 17 and 25 ticks at strengths 5 and 10. The price is therefore high, and nothing in OI's premises selects such a rule. It gives no gravity.
- **Laws in which total energy is its own source exist** *(checked proof)*. A test world in continuous space does this exactly. Its condition is that each place's clock can be moved separately.
- **Curved space isn't needed for attraction as such** *(checked proof, computed)*. In that world the self-sourced force repels, but one added field makes it attract, with positive energy and without responding space. The strength of the attraction is put in by hand, and stability is shown only within a limited range.
- **Lensing stayed blocked** and wasn't investigated.

### C. One limiting speed for all kinds of matter (#2030)

**Not derived.** In every positive result the common speed is supplied, in one form or another. What we found is what can *protect* it.

- **Gravity-like laws** *(checked proof, after a repair)*. If all matter shares one energy condition at each place, reads the responding field directly, and can't tell how a moment in time is tilted, then all kinds share one speed. Those conditions amount to a relativity principle.
- **Counting** *(checked proof; core machine-checked)*. Take a kind with real-number contents, two components that turn like a spinor, a phase symmetry and finite reach. In three dimensions its long-wave speed along each axis is a whole number of cells per tick, possibly zero. This covers neither the basic nor the rounded rule.
- **Symmetry alone isn't enough** *(checked proof; core machine-checked)*. If one hidden partner of the same type is allowed, a small change that keeps all symmetries inside a cell and of the net lowers the speed.
- **Hidden noise can shift it** *(computed, repeated)*. In one test world, weak interactions within a cell lowered the speed in every time window computed. The long-time value is open.
- **Rules that protect it from noise exist.** In one dimension it is enough that contents move one cell per tick and interact only head-on *(exact for a test wave in simple noise; otherwise within about half a per cent in simulations)*. In any dimension it is enough that interactions don't notice a uniform content or slope *(checked proof)*. The second rule looks hard to combine with a long-range force *(argued)*.
- **Consistent gravity could itself force one speed** *(checked proof, for wave packets in continuous space)*. Suppose all kinds of matter share one source, which is exactly conserved together with its flow. Suppose all of it travels with the matter, no background medium takes part, and all kinds deflect each other slightly in every possible way. Then, for matter that can have any wavelength, only two worlds remain. Either the source is mass and matter moves as in Newton's world, or the source is energy and all kinds share one limiting speed. If one of these kinds moves like light, only the second is left. This is close to known results. It comes from gravity, not from OI, which has shown neither the shared source nor the attraction. Relativity is partly hidden in the demand on the source and its flow. OI's net could act as just such a medium, and then two speeds may stay possible *(argued)*.

### D. Is horizon entropy per area the same in every direction? (#1309)

- **Finite-range counts can't do it** *(machine-checked, 4.5)*. Longer correlations don't help if they fade quickly, nor do copies in small clusters *(checked proofs)*.
- **Static shared information was the wrong quantity** *(checked proof)*. Rates of exchange reveal only how entropy *changes* with energy. A constant part stays invisible.
- **For settled horizons the question becomes part of the first-law question, but isn't solved by it.** If the first law is supplied, "one entropy per area" and "temperature depends only on surface gravity" say the same thing. Assuming one gives the other.
- **For small local patches the question stays open.** Jacobson's argument needs it there.
- **The separately gated lattice count was run.** It passed its controls, but gives a flattened horizon a different entropy per area in different orientations: 1.448 against 1.537 *(computed)*.

### E. Smallest length and universal action (#1993)

- **No law selected a universal action.** Equal action in all waves is stable once present, and mixing rules drive waves towards it *(checked proof, computed)*. But it rests on equal charges, which are supplied.
- **Reach theorem** *(4.7)*. A wave with the same speed in every direction is slower than the rule's reach in almost all directions. So part of the maximal reach is always unused.
- **Whole numbers can't carry linear waves with the same speed in every direction** without growing waves or growing memory *(4.3)*. Counting modulo q, as the basic rule does, isn't covered.
- **Long waves can survive in hidden noise, also with mass** *(checked proof, computed)*, if interactions act only on differences between neighbours. The price: such matter is blind to uniform fields. Ordinary gravity and electric potentials aren't of this kind.

### N. Does locality forbid gravity? (cross-cutting)

**We found no such prohibition.** In two space dimensions we have an example that shows it can be done. In three we know neither a general prohibition nor an example. Escaping an obstacle isn't the same as deriving gravity.

- **The published theorem doesn't apply to OI as it stands** *(checked argument)*. Marolf's result says: if a quantum theory's local operators act independently at a distance, and its energy is a pure boundary term, as in gravity, then nothing can happen inside. None of the three rules has such an energy, and no such quantum description of them has been given.
- **We found our own obstacles** *(checked proofs)*. If every combination of cell contents is allowed, a positive energy can't be read from outside in all states. If empty places can only be exchanged as wholes, shifting the moment in time at two places in either order gives the same result, and nothing propagates *(core machine-checked)*. That second result holds for real-valued time, not for whole ticks.
- **We know four escapes:** cells whose contents are tied to each other; places that slide, or connections that change; an outside reading that shows the inside energy without steering the motion; and approximation for long waves.
- **The example in two dimensions** *(computed exactly, partly repeated)*. A deterministic law with exact fractions carries general relativity with moving bodies. The energy read at the outer edge includes their motion. But general relativity was put in, as the rule for joining the pieces. Nothing waves, and the fractions can grow without bound.
- **It doesn't extend to isolated bodies in three dimensions in this form** *(checked proof)*. There, any bounded system whose outside is exactly flat has zero energy. Gravity needs curvature between bodies, and we have no exact finite law with that.
- **Weak gravitational waves on a fixed net are possible, if their structure is supplied** *(checked proof, repeated; constraints machine-checked)*. An explicit one-to-one rule with finite reach carries exactly the two wave types of general relativity in its simplest approximation. It keeps all four of gravity's linear constraints exactly, even when it rounds. It is a known kind of scheme: Einstein's linear theory written on a net. Twelve numbers per cell, their directions and the constraints are put in. OI's rules have one number per cell and none of this. When rounded, a slowed version heats about 600 times faster than the rounded rule, and at the wave rule's speed the heating even accelerates. Starts that break the constraints can grow without limit.
- **Waves of the wave rule can feed that field exactly** *(4.10)*. **Once matter also feels the field, exactness is hard to keep.** For rules on a fixed net that follow from an action and can be expanded in the wave strength, exact constraints conflict with general attraction between wave packets. This assumes that broad packets move as bodies *(checked derivation, not a full theorem)*. It doesn't cover rounded or whole-number rules.
- **For long waves the conflict should fade, one order further** *(paper proof, corrected twice; nobody but its authors has read the final version as a whole)*. If general relativity's own interaction is put in by hand, the constraints fail in each tick only by a share that shrinks with the square of the wavelength. How the errors add up over long times is unknown. The rule hasn't been written out in full or run. It would be a calculation scheme for general relativity, not a derivation from OI. Matter's speed and the speed of gravitational waves must then be equal, and that too is supplied.
- **Gravity from hidden heat noise fails in its simplest form** *(checked proof)*. In Sakharov's idea, matter in space gives space its own field energy. We tried the simplest classical version: free massless waves, in continuous time and at one temperature, on a fixed set of places whose links can vary. The noise then resists every change of shape directly, like a stiff solid. At long waves that outweighs anything of gravity's form. The cause is that the set of places doesn't adapt to the geometry. Quantum fields, changing nets and interacting matter are not covered.

## 4. The main theorems

### 4.1 No exact local energy with ordinary number values

**Theorem (machine-checked).** Take the rounded rule: add up the neighbours, take a third, round to the nearest whole number, and subtract the value one tick before. In three dimensions (and in any number from two up), no quantity that is a sum of finite-range terms is exactly conserved, unless its total can't change at all. This holds for whole-number cells and for cells with q values, if q is at least 5. The same is true of OI's basic rule.

| Case | Status |
|---|---|
| Cells with q ≥ 5 values, terms of **any** finite range, two or more dimensions. Also on closed boxes whose sides are at least twice the term's width along that axis plus three | **Machine-checked**; the paper proof was also read by two critics |
| Whole-number cells without an upper limit, terms of any finite range, any number of dimensions | **Machine-checked.** Also covers quantities that depend on time, change sign each tick, or return after several ticks |
| One dimension, cells with 65,536 values | **Machine-checked** for terms up to 19 cells wide |

**Basic rule:** **Machine-checked** for every q and terms of any finite range, in two or more dimensions, also on large enough closed boxes. In one dimension the basic rule does keep such a quantity: a count of moving marks.

On the manuscripts' box of side 20, terms up to 8 cells wide are covered. *Not covered:* quantities that only take values like odd and even, that aren't sums of local terms, or are only approximately kept, or are kept only from special starts.

**It isn't only rounding** *(checked proof, read by two critics)*. Take any rule in which the new value is some function of the neighbours' sum, minus the old value. On whole numbers in two or more dimensions, an exact quantity of this kind exists only in three cases:

1. The function is a straight line, as in the wave rule.
2. All its values agree up to multiples of some whole number of at least 2. Quantities are then conserved, but in the examples we know nothing travels from cell to cell.
3. It is constant except at one special place. The conserved quantity then isn't positive, so it isn't an energy.

*Meaning:* within rules of this form, the only exact energies we know that can travel belong to straight lines. On whole numbers, a straight line gives no waves with one speed in all directions unless some of them grow (4.3). Without "modulo q", the basic rule is such a line, but its energy takes both signs and some waves grow. In one dimension there are real exceptions, for example clipping instead of rounding.

### 4.2 The wave rule isn't a snapshot of a smooth motion

**Theorem (machine-checked).** One tick of the wave rule isn't two half-steps of any continuous map, on boxes with even sides or for bounded states on the infinite net. So on such boxes it isn't one unit of time of any continuous motion of the same field.

*Meaning:* the wave rule has a local energy, but that energy doesn't drive a continuous motion whose snapshots are the ticks. With a second copy of the field, or two ticks per step, such a motion exists on finite boxes, but it isn't local *(checked proof)*.

### 4.3 Whole numbers only shift

**Theorem (checked proof; special case machine-checked).** Take a linear whole-number law with a fixed finite memory per cell, finite reach and no exponentially growing waves. After a fixed number of ticks, every lasting wave has only been moved by whole cells. So such a law can't have waves with one non-zero speed in all directions of two or more dimensions. Nor can it have massive waves that travel.

*Meaning:* within linear laws, one speed in all directions requires fractions, growing waves or growing memory. The wave rule uses the fraction one third, and rounding that fraction destroys the exact energy (4.1). The basic rule has no fraction. It counts modulo q, which this theorem doesn't cover. The theorem follows from known results on whole-number polynomials.

### 4.4 The price of area can't become arbitrarily small

**Theorem (machine-checked).** Suppose cells have finitely many states, and energy and area are finite-range counts. Look at changes of bounded size that change the area and nothing else. The energy per unit of area then can't be made arbitrarily small without being zero. The first law needs it to shrink towards zero for ever larger horizons. So for large horizons no such change can obey it.

*Not covered:* changes of unlimited extent. There a counterexample exists.

### 4.5 Finite-range counts can't treat all directions alike

**Theorem (machine-checked).** Take entropy counts on flat boundaries that read cells at most W apart, with positive density. The density can't be the same in all directions: (largest − smallest)/(largest + smallest) is at least 1/(16W²+10).

### 4.6 Exact boosts exclude fading noise

**Theorem (machine-checked).** Take a classical random field on a net, in continuous time, stationary and with finite variance at each point. If its correlations depend only on x² − c²t², as they must to look the same to every moving observer, then they can't fade with distance, unless the field never varies.

*Meaning:* classical hidden noise can't look exactly the same to all moving observers. This isn't an effect of the net: it holds in continuous space too *(short proof, checked only by the coordinator)*. The quantum vacuum escapes because its fluctuations aren't finite at a point.

### 4.7 Reach

**Theorem (checked proof; simplest case machine-checked).** No wave of a stable linear law travels faster than the law's reach per tick. In two or more dimensions, waves with one speed in all directions stay below the reach in almost every direction.

### 4.8 What exactness can look like: a positive result

**Theorem (machine-checked).** A certain one-to-one, local, whole-number rule on a line keeps an energy exactly, and that energy really moves between places. So whole numbers and exact energy don't exclude each other. It is the basic and the rounded rule that lack one with ordinary number values, in two or more dimensions.

### 4.9 Rounding acts like exact noise, for a while

**Theorem (machine-checked).** Take the rounded rule on whole numbers, on an infinite net. If the starting values contain even, independent noise of width 3^T, then all rounding errors of the first T ticks are exactly independent of each other and evenly spread.

*Meaning:* this turns the heating rate of 2/27 from a measurement into a theorem, but only for a few ticks from such starts *(last step: checked proof)*. For weak noise over long times it remains a simulation result. The basic rule doesn't round, so this doesn't concern it.

### 4.10 Waves of the wave rule are an exact source for linear gravity

**Theorem (machine-checked).** Waves of the wave rule carry a local energy density, a local flow and a local symmetric stress that balance exactly in every cell, tick by tick. For the rounded rule this balance fails by an amount that is known exactly. That the density adds up to the rule's exact energy is a paper proof.

*Meaning:* these are the balance laws that gravity's equations demand of a source. If a gravitational field of the kind described under N is added on the same net, freely moving waves can feed it with all four linear constraints exact *(checked proof)*. The field, its coupling and its starting state are supplied, and the waves don't feel it. The density can be negative in places.

### 4.11 Exact energy with the wave rule's law

**Theorem (machine-checked).** Give each cell six numbers, one per link to a neighbour. Each tick, replace every number by a third of the cell's sum minus itself. Then let it cross its link, where it becomes the neighbour's number for that same link. Then the sum of the six, taken cell by cell, obeys the wave rule exactly. The sum of all squares is exactly conserved. The same holds for the energy if the first step is replaced by any other reshuffling that keeps each cell's sum of squares, also on whole numbers.

*Meaning:* exact, never negative energy and whole numbers fit together with a wave picture close to the wave rule. The construction doesn't give the basic rule. How close whole-number waves come to the law is a separate, paper-only result for strong waves (section 3, B). On finite boxes the average of the wave stays constant, so not every solution of the wave rule occurs. As a calculation method for waves, this form is long known (transmission-line matrix method).

### 4.12 The basic rule balances exactly, but only modulo q

**Theorem (machine-checked).** For OI's basic rule, with any number of values per cell and in any dimension, there are a local density, a local flow and a local symmetric stress that balance exactly in every cell and tick. All these numbers are counted modulo q. If the tensor field described under N is added modulo q, the four linear constraints stay exact with this source once they hold. Such starts exist on the infinite net *(one reviewer's paper check, for a tensor field without the usual symmetry)*. If q is even, as for 65,536, the fourth constraint fixes the density only modulo q/2. On closed boxes the total density is kept.

*Meaning:* this is the only result here that gives OI's selected rule something gravity needs: exact balance laws for a source. The gravitational field is still added by hand. But a number counted modulo q has no size and no sign, so it isn't an energy that could attract anything in the ordinary sense. Whether observers could see it as one is open. In three dimensions, the added field's own waves can't obey the basic rule, unless q divides 4 *(proof on paper)*.

### 4.13 The basic rule forgets every local quantity

**Theorem (core machine-checked; the short last step on paper, checked by two critics).** Take the basic rule in two or more dimensions on the infinite net, and count all states evenly. Take any quantities that are sums over cells of terms reading only nearby cells, with a window W cells wide. Then such a quantity now and any such quantity one and a half times W or more ticks later are exactly uncorrelated. For quantities that read only the present values of the cells, one tick is enough *(checked proof)*. All this compares two moments at a time.

*What was known:* the SM paper (section 4.1) already proves that the same bounded region is independent of its own distant past. The step added here covers any two regions, however far apart. Only this gives a statement about waves.

*Meaning:* in evenly distributed states, no local density of the basic rule has waves, sound or slow spreading, at any wavelength. So the wave rule can't arise by averaging such quantities over evenly distributed hidden contents, not even approximately. This doesn't contradict 4.12: the total is kept modulo q, but its parts spread out, so no limited region shows it.

*What stays open:*

- **Special starts.** Knowing the past of a bounded visible region doesn't help for long. Two critics also examined one large family: closed groups of states that the rule and shifts of the net leave unchanged. There, local quantities either forget their past or slide along like a fixed pattern *(checked proof)*. For each window size, exact light-like behaviour is then possible only along finitely many directions. The critics left three things open: starts outside this family, quantities such as squares of the contents in starts that never wrap round, and approximate light cones for large windows. By hand one can prepare patterns that all move at one chosen speed in many directions. But then the start supplies the speed, not the rule.
- **Quantities that aren't local sums**, such as products of distant cells or over growing regions, and comparisons of more than two moments. Information isn't lost under the rule; it moves into such combinations.
- **Finite boxes,** where correlations can return after about half the box length in ticks.

## 5. How the pieces fit together

**There isn't one missing piece; there is one missing destination.** The derivation of general relativity that we examined most closely uses a local energy that drives the motion, a description in which the numbering of places and moments has no physical meaning, and variable distances. Other known roads start elsewhere, for example from entropy or from waves on a fixed background. What every road to general relativity must reach, at least for long waves, is this *(argued)*:

> one light cone for all kinds of matter, and one shared, locally conserved energy and momentum, to which the geometry behind that light cone responds.

This is necessary, not sufficient. OI has shown neither. Our theorems exclude only exact versions for stated rules, so they don't close this.

**For linear laws, three wishes compete** *(4.3)*: whole numbers, no growing waves, and one wave speed in all directions. The wave rule keeps the last by using a fraction, and rounding that fraction then destroys the exact energy *(4.1)*. The basic rule counts modulo q instead. It has no energy with ordinary number values, and its link to waves of one speed isn't proved. Whole-number rules that keep an exact energy exist, but they aren't linear. In gases of energy packets the waves are sound, not light. A six-number rule can follow the wave rule when its waves are strong. In none of them does the energy drive the motion.

**Protection and long-range force pull in opposite directions** *(argued)*. The only protection of one speed that we found for interacting matter in three dimensions, apart from relativity-like conditions, makes matter blind to uniform surroundings. A long-range force acts through surroundings that are almost uniform. General relativity resolves this with a further principle: free fall can't be told from rest. OI doesn't supply that principle yet.

**What this means for OI** *(argued)*. Hidden information, finite capacity and a reversible law don't single out a world with gravity. What would have to be added is comparable in weight to the principles from which physicists already know how to derive general relativity.

### The known roads

*Our own map, from memory of the literature, read by one AI critic. "Undone" means that nobody in this programme tried it.*

| Road | What it needs that OI lacks | State for OI |
|---|---|---|
| Closed algebra of energy densities | A local energy that drives every time slice, with the metric as the only variable | Exact additive finite-range energy excluded for the basic and the rounded rule. Approximate version open |
| Heat of local horizons (Jacobson) | Geometry, Unruh temperature, conserved stress, entropy per area equal in all directions | Finite-range counts excluded. Response-based version open |
| Balance of quantum entanglement | Geometry, a quantum vacuum, the same entropy per area everywhere | Undone |
| Entropic force (Verlinde) | Bits proportional to area, Unruh temperature, equal response to all energy | Not tried here. The GR paper takes parts over from it (sections 7.3 and 8.7), under named conditions. Its inputs aren't derived |
| Gravity induced by matter (Sakharov) | One variable geometry felt by all kinds, and a cut-off that doesn't mark the net | Tested in one simple form, which fails: heat noise of free waves on a fixed set of places. Quantum versions and changing nets are undone |
| Spin-2 waves with consistent coupling | A constrained tensor field, conserved stress, one light cone from the start | Works at first order if the tensor field is supplied. Waves of the wave rule are then an exact source. The next order, where matter feels the field, exists on paper only, with general relativity's interaction put in |
| Uniqueness theorems (Lovelock) | Geometry, independence of labels | Undone |
| Holography | A complete boundary theory with very many components | Undone. Reading the inside from outside is excluded only for freely chosen cells |
| Discrete geometry (causal sets, triangulations, spin foams) | Connections or lengths that change, and a law that weights them | Undone in three dimensions. Smooth space-time at large scale isn't established there either |
| Strings and matrix models | Quantum strings or large matrices | Undone; another foundation |
| Sound-like geometry in a medium | One geometry for all kinds, then Einstein's dynamics | Gives motion in a geometry, not its dynamics |

Asymptotic safety quantises a metric that is already there. Unimodular gravity and shape dynamics reformulate general relativity and also start from a variable geometry. None of them supplies what OI lacks.

For spin-2 waves, the Weinberg–Witten theorem is a known obstacle in exactly relativistic theories. A net escapes its assumptions, but that isn't a derivation.

## 6. What was corrected along the way

Critics examined every direction, and second readers examined the critics. Some of these statements had already been reported to you:

| First statement | What remains |
|---|---|
| Whole numbers, a linear rule, one speed in all directions and an exact energy can't go together | False as stated. A counterexample exists, but its short waves grow. It holds with "no growing waves" added |
| Every route to gravity needs the same missing piece | Not shown. It fits one road best |
| The one-third rule is OI's selected rule | Wrong, and my mistake throughout the programme. The selected rule has factor 1 and counts modulo q. The final reader found this |
| The direction question (#1309) might merge into the first-law question (#1068) | Only for settled horizons, and only if the first law is supplied. It stays open for small patches |
| The space-responding world gives one light cone | The first proof was too short. A repaired proof holds, under more conditions |
| Protected matter is "free" | It is blind to uniform fields, but can still interact |
| The momentum condition "can't hold on a fixed net" | Only if places can merely be exchanged. Sliding places escape |
| Two kinds of matter differ in speed by 0.2 in one simulation | Withdrawn: the measurement misread the waves |
| The approximate-energy route "fails" | It fails as a universal source, but works for long waves in evenly warm surroundings |
| Full cubic symmetry forbids the simplest carriers to move | Only for carriers whose size is kept. The wave rule is a counterexample |
| The energy-packet gas has one speed in all directions | Only if three hidden conserved numbers are zero on average |
| Every wave loses strength under the rounded rule | Not shown. Part of every such wave signal leaves its original form; it may move elsewhere |
| The two-dimensional example is one-to-one | Only up to the choice of diagonals |
| "Not additive" is a sign of gravity | Withdrawn in that form. It already holds for moving bodies without gravity |
| A tensor field with exact constraints can't have ordinary waves as its source | Wrong. Waves of the wave rule are an exact source; those of the rounded rule aren't |
| Exact constraints and attraction "exclude each other" on a net | A derivation under stated conditions. Rounded and whole-number rules aren't covered |
| Hidden heat noise gives Newton's potential no field energy at all | True only for continuous time and one choice of variables. What stays is the direct resistance to changes of shape |
| A rule in which long waves feed and feel gravity, with small errors (first two proofs) | Each proof missed a term. The corrected version hasn't been read as a whole by an outsider, written out in full or run |
| The energy theorem is limited to 19 cells | The limit is gone in two or more dimensions |
| A published theorem on linear cellular automata narrows the choice of special starts | Dropped. One critic remembers it as not covering the basic rule, and we didn't read it in full |
| The forgetting theorem (4.13) was entirely new | The SM paper already contains it for one fixed region. New is the extension to any two regions, and so to waves |

## 7. What this means for your papers

Nothing was changed in them. These points deserve attention:

- **GR, section 8.7** obtains Newton's law, with the strength of gravity and the energy per surface element supplied. The section says so itself. Our results don't replace these inputs.
- **GR, sections 3.1 and 3.2** already say that their count per crossing link depends on direction and works for spheres. Stream D adds that a supplied first law can't repair this: for flattened horizons a smooth-area first law and a fixed entropy per link can't both hold there *(computed, and checked by a critic)*.
- **SM, section 4.1:** the link between the basic rule and the observers' waves isn't proved, as the paper says. Theorem 4.13 excludes its simplest version: an even average over hidden contents, for local sums or for the present field alone. If the rounded rule is to carry waves, they last about 0.25·q² ticks *(computed, extrapolated)*. For q = 65,536 and ticks near the Planck time, that is about 10⁻³⁴ seconds.
- **Theorems 4.1, 4.12 and 4.13** are exact statements about the rules in the SM paper and could be cited there, if you decide so.

## 8. What is still missing

1. **The link from the basic rule to observers' waves.** The SM paper names it as unproved. Theorem 4.13 shows that a simple average can't supply it.
2. **One shared limiting speed**, with a reason for its protection that still allows long-range forces.
3. **A source that counts all energy.** Exact local energies with ordinary number values are excluded for the basic and the rounded rule (4.1). An approximate source that also counts heat and short waves is missing too.
4. **A reason for variable distances.** OI's rules keep the net fixed. The SM paper names a principle of changing nets, but gives no rule for it. We didn't test one. No stream found a mechanism that turns hidden information into geometry.
5. **A reason why places and ticks are mere labels**, at least for long waves.
6. **One universal action for all kinds of matter.** It is stable where present, but not selected.
7. **Entropy per area for small local patches**, equal in all directions. Finite counts can't give it, and the exchange-rate argument covers only settled horizons.
8. **A finite law in three dimensions with curvature between bodies.** We know neither an example nor a proof that none exists.
9. **Proof of the long-time behaviour of the rounded rule in weak noise.** The heating rate is proved only for a few ticks from specially noisy starts. The rest is simulation.

## 9. Recommended next steps

Ranked by my judgement of expected value. None of it is authorised.

1. **From the basic rule to what observers see.** The wave rule is only assumed at the observers' level, and theorem 4.13 closes the simplest route to it. Is there a special start that isn't built from a closed group of states, or a kind of quantity that isn't a local sum (for example a product of distant cells), that shows lasting waves of one speed under the basic rule? Without this link, results about the wave rule say little about OI itself. This comes before every question about gravity.
2. **Decide which rule stands for OI, and whether it may change.** This is your decision, not a calculation. With the basic or the rounded rule, any gravity that rests on an exact, additive local energy with ordinary number values is excluded, within the limits of 4.1. If the rule may change, the best start we found is a rule with six numbers per cell and an exact energy (section 3, B). The first tables we tried let waves fade fairly soon. So the first task would be to find out how long waves can last at best.
3. **Gravity from spin-2 waves, one order further.** Write out the rule sketched under N, in which matter also feels the field, and run it in three dimensions. How long do the constraints stay good for long waves? This tests only whether gravity can live on OI's net. Why OI's cells would carry a tensor is a separate question.
4. **Protection that allows long-range force.** Is there a law in three dimensions in which matter really scatters, one limiting speed survives in every surrounding, and a force still reaches far? This is the sharpest open form of #2030.
5. **Changing connections.** In our test, gravity from hidden noise failed because the set of places stays fixed. Can a rule that adds, removes or reconnects places make their number follow the geometry? This joins the questions of variable distances and of labels for places.
6. **Three dimensions, exact constraints, curvature between bodies.** Can a finite law on changing connections do this? A proof that it can't would be as important as an example.
7. **Local patches (#1309).** Can exchange rates define entropy per area for a small patch, without a settled horizon?
8. **Universal action (#1993).** Search for a mechanism that makes charges equal. Without one, equal action remains an input.

**I judge these unpromising:** more simulations of the rounded rule as a source of gravity, further finite-range counts for entropy, and first-law derivations in worlds where the area is put in by hand. Theorems 4.1, 4.4 and 4.5 exclude only the exact versions.

**Before any publication:** a human specialist should read at least 4.1, 4.3, 4.5, 4.12 and 4.13 with their Lean files.

**Possible separate use.** See section 7. Any use in the manuscripts needs your decision.

## 10. Record

**Limits you set, and what was used**

| | Limit | Used |
|---|---|---|
| Elapsed time | 180 minutes | about 115 (from 15:34 UTC) |
| Processor time | 2,700 s | 2,660 s |
| Participants | 12 | 12: coordinator, six investigators, two critics, two Lean authors, one final reader |
| At the same time | 6 | 6 |
| Ordinary CI starts | 8 | 1 (opening the draft pull request) |

- **Lean work used more time than planned**, because later theorems were formalised too. I charged it to unused parts of the budget, not to the total. All finished Lean files were compiled again from scratch at the end.
- **One near miss:** I tried to start a seventh participant at the same time. A permission check stopped it, and I waited for a free place.
- **Predictions were sealed before the decisive simulations.** Some failed and are reported as such. Two rules in the search for whole-number laws (4.3) missed their limits. One heating test failed for flat waves in cold space. A predicted range in the study of waves in noise (section 3, E) had to be corrected after the first run. The lifetime of waves in the six-number rule grew more slowly than two agents had predicted.
- **The last follow-up, on special starts, was done on paper only,** because the processor budget was closed by then.
- **One small algebra check by a critic ran outside the time meter.**
- **Critics' own proofs were read by others** wherever a conclusion rests on them, with the exceptions marked in the text.

**Independence.** The six first reports were written separately and sealed before anyone saw another's. I didn't open Codex's unpublished work. The restricted material under #2061, #2064 and #2067 stayed untouched.

**Literature.** I ran only general searches, and read mostly abstracts and search results. So "we found nothing" doesn't mean "new". The closest known work:

- frozen interior: [Marolf 2014](https://arxiv.org/abs/1409.2509)
- general relativity from closed algebras of energy densities, for example [Barbour, Foster and Ó Murchadha](https://arxiv.org/abs/gr-qc/0012089)
- gravitational waves on lattices: [Gu and Wen](https://arxiv.org/abs/gr-qc/0606100)
- one speed from soft gravitational waves: ["Special Relativity from Soft Gravitons"](https://arxiv.org/abs/1704.05071)
- whole-number polynomials: Kronecker, Boyd and Smyth, restated [here](https://arxiv.org/abs/2611.07181)
- six-number form of wave laws: the [transmission-line matrix method](https://en.wikipedia.org/wiki/Transmission-line_matrix_method)
- even spreading of whole-number vectors on large spheres: Pommerenke 1959, seen only as cited in later work
- missing local conserved quantities in quantum chains: [Shiraishi](https://arxiv.org/abs/1803.02637)

**Files.** `EVIDENCE.md` lists the source and the outside check for each claim. `evidence/` holds the reports, critiques, proofs and programs. `lean/` holds the Lean files and the logs of the clean run. `evidence/ledger.txt` lists each metered run.
