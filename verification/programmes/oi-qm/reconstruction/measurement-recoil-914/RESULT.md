# When a useful impulse report reveals interference

**[Goal link (§A.47)](SCOPE.md).** Can the same physical interaction create a usable measurement record, limit a later operation and constrain the interference recoverable from that record? [#914](https://github.com/amaybaum/incompleteness/issues/914) · [#1723](https://github.com/amaybaum/incompleteness/issues/1723) · [#1973](https://github.com/amaybaum/incompleteness/issues/1973)

**Conditional result.** A more accurate report of recoil direction can reveal **more** interference when records are grouped, even though it cannot change a port hit that has already occurred. If all accessible records must also fit the same specified two-mode return, that fit can limit prediction accuracy. The physical model does not enforce the fit. Returning a carrier on time and satisfying this consistency condition are different requirements.

Here the first record $b$ is the side of the probe. The extra bit $z$ is the **direction of the copying impulse**, distinct from path identity. After the port $y$ settles, a fresh request asks the apparatus to act on $by$ or $byz$. Exactly one request runs. Fitting $b$ and the port alone can miss the decisive test.

## What is preserved after acquisition?

Fix a physical update, preparations, clocks, partners, energy, storage and access to the environment. Fix the first service, including its retention deadline. A strategy assigns permitted operations to the information actually delivered by each cut. Keep the complete outcome law, operation executed, continuing state and costs for each request. The set of these vectors over strategies is the repertoire. Two states are equivalent for this observer only when they allow the same continuations and give the same accessible laws for every continuation, including adaptive use. The repertoire can change even when the displayed bit is unchanged. Conversely a different internal state need not remove any service.

For each request take the set of feasible prefix strategies meeting its specification with an allowed continuation. Include in the prefix the installed circuitry, shared randomization and **all** resources committed before an independent choice. Intersect these sets to test preservation of options. For sufficiency the available controller must also receive the choice and select the witnessing continuations within budget. If dispatch or common hardware is in doubt, include a physically implemented contingent controller in the strategy before taking the intersection. A valid strategy then witnesses every requested service, and restricting it to any request proves necessity. A nonempty set for each request with empty intersection would show loss of options. If announcement after the write cannot save an individual service, failure of the common policy does not establish this stronger phenomenon.

This organizational test does not calculate the repertoire. Three narrower tests do quantitative work here.

1. [Transport and actuation](CONTACT.md) count the usable departures, deadlines and traceable acts. A physical distinction can persist in a stop or support after its timely route to a particular reader has closed.
2. [Prediction](BOUND.md) gives the sharp lower envelope with ideal encoding, valid delivery and a screened calibration. It charges the advantage of alternative clues. Physical implementation must meet further conditions.
3. [Histories](HISTORIES.md) give necessary and sufficient conditions for one specified common return and a separate event-by-event comparison with transferable exclusive arms.

## One quantitative connection

Use both full single arms for calibration. Their equal mixture has the same joint law of $b,t,W$ as the balanced input under the specified kernel, with $t$ the impulse variable and $W$ the report. Let $m_r$ be the balanced mass at $r=(b,W)$, $\gamma_r=E[e^{it}\mid r]$, $G_W=\max_{m_r>0}|\gamma_r|$, $C=E\cos t$, $K=E|\sin t|$. The best sign error from the report on that mixture is $E_0$. The two specified port quadratures and single-arm controls in [the history calculation](HISTORIES.md) give a particularly direct statement.

**If the pickup senses only direction**, the record kernel depends on the impulse only through $z$ at fixed $b$. For the two even stocks the conditional magnitude distribution is therefore unchanged at fixed sign. Writing $a_r=E[z\mid r]$ gives
$$
 \gamma_r=C+iK a_r,\qquad
 E_0=\tfrac12(1-\sum_r m_r |a_r|).
$$
Consequently for exchanged return at input phase $\pi/2$,
$$
 2\,\mathrm{TV}_{E}(\pi/2)=K(1-2E_0),\qquad
 G_W^2=C^2+K^2\max_r |a_r|^2 .
$$
Here TV compares the **same** retained $(r,y)$ transcript, including common later processing, with the equal mixture of the full single arms. The first identity follows by summing the absolute imaginary quadratures. The second uses the strongest accessible cell. Even rare perfectly revealing cells can defeat a common fit despite low average visibility. The displayed error is a Bayes risk. Its use for a late request needs the physical screening and attainment checks.

For an arbitrary qualified impulse report the first equality need not hold. Errors can be concentrated on selected magnitudes. At the shared-return cap $L=16/25$ the [two-declaration reduction and clipping argument](BOUND.md) give the exact optimum over unconstrained report kernels. In the mixed stock put
$$
 C=1/16,\quad K=1/\pi+3\sqrt3/16,\quad R=\sqrt{L^2-C^2}.
$$
The minimum worst sign prediction error is $\arcsin(\pi(K-R)/2)/\pi$, strictly between **0.30% and 0.31%**. With only a directional sensor and ideal concealed randomization the minimum becomes $(K-R)/(2K)$. The uniform stock permits zero in both problems. These are nominal probabilities over preparations. The comparison supplies a lower bound on a screened physical service subject to the fit. It gives no measured error rate. A deterministic report of the true sign has zero prediction error even on the mixed stock **when the fit requirement is dropped**. If the actuator has a useful later clue outside the report, its possible gain must be included.

[Recoil.lean](Recoil.lean) checks a reusable weighted inequality and the strict 0.30% certificate for rational cell summaries. The general theorem, continuous optimization, transport schedules and optical interpretation are analytical. The optimal unconstrained report would need to identify and invert signs in a narrow band of impulse magnitudes and keep any identifying residue inaccessible. No such sensor was built or assumed available to the directional stop.

## The three physical comparisons

The same pulse that shifts the probe by $H(X+d\delta)$ changes the returning marker momentum by $-Hp$. Take the probe side and sense its own incident momentum at the stop. The marker is encountered again before the fresh request. The deadline for the second departure is 3.75 and the request arrives only after the port settles. The nominal results below condition on the specified calibrated, isolated contacts, prearranged loads and booking rules. Failure probabilities keep every start of the stated input.

| Full booking | First side and later action | Accessible exchange histories at the final reader | Common return |
|---|---|---|---|
| Mixed, early carrier | Both requests can work with one retained write. | Sign available on request. Exchange discrepancy up to $K/2$. | Fails with sign. Passes the genuinely coarse restriction. |
| Mixed, delayed carrier | First write still works. Acknowledged $by$ works. Required sign delivery fails. | No sign reaches this reader through the booked path. Exchange discrepancy up to $1/32$. | Passes at that coarse resolution only. |
| Uniform, early carrier | Same two services as early mixed. | Sign available. Maximum exchange discrepancy $1/\pi$. Pooling the sign gives zero. | Passes even with sign. |

Discrepancy here is total variation from the *same-policy* equal mixture of full single arms, including the indicated records and their ordinary downstream use. The most discriminating phase can differ between columns. With a sign available, the single event $yz=-1$ at phase $\pi/2$ has probability $(1+K)/2$ in balanced exchange and $1/2$ in the arm mixture. Pooling hides this difference. All three configurations fail full-menu arm addition, with maximum distance $1/(2\sqrt2)$ on bypass. Straight return is additive on the isolated digital interface. The distinction survives a faithful repeated read. It need not survive loss of earlier records or access to additional variables. The [complete table](HISTORIES.md) includes the withheld phase and feedback, exact zeros and the 0.01 design test. No experimental error tolerance has been established.

**Which implication fails?** Changing stock alone preserves the booked services and changes the shared fit for sign-resolved histories. Holding stock fixed and changing carrier availability changes service without changing the optical law at a given resolution. The full accessible menu can itself shrink. Even on early mixed, suppression and requested delivery have the same initial resource debit. Only the latter exposes the finer groups through this gate. Suppressing once does not save a representation required to cover both choices. A still-operable recovery route counts. These comparisons separate proposed explanations in specific directions. They neither populate every combination of outcomes nor establish universal independence.

**Where the service fails.** A timely return recycles one unit while the holder keeps its bit. If the first valid write requires one occupied rail, delaying that unit leaves no second departure. Even granting a free guess, half of the single-arm sign responses must fail under the isolated interface. Requiring the actual sign word gives failure probability one on that request. The separate, powered acknowledgement originates at the receiving gate and can still authorize the other act. The sign solo already fails after the write, even if announced in advance. This is a transport obstruction, with no established incompatibility between individually successful services. A matched earlier copy can provide the same information while a screened dummy transmission continues to consume the unit. This isolates a cost of dispatching the carrier in the stated network. Paying for a sign route or freeing the carrier changes the account. A cooperating support that exposes the impulse would change both prediction and the relevant history test.

**Acquisition and use.** Changing a delivered operand reverses the corresponding live output at fixed other inputs. Erasing only the original holder after handoff need not change that pulse, and it can cost the reread. The record at a named place, ability to recover it and use of its delivered copy are separate. The first write recognizes the probe side. With equally likely single arms, guessing the arm by that side succeeds with probability $(1+D)/2$, where $D^2=369/994$. The side is no proof of a unique path on a balanced input. If the light alone is removed while the receiver remains armed, the probe still writes a side on every nominal start. The final actuator stays silent because there is no port hit. Silence cannot certify acquisition of a light signal. The original vacancy flag is supplied. Blocked halves, ties and failures remain distinct. The early result is a probability-one statement about nominal full inputs, not success for each exact gap or every control.

## What follows physically?

| Link | Status and removal test |
|---|---|
| Probability and preparations | **Additional premises.** Matched sign, support and variance do not fix the conditional phase moments. The generator, occupancy flag, equal-arm comparison and independent uniform gaps are supplied. Fixed gaps fail even on calibration arms. No stationary sampling or Born selection follows. |
| Loaded stop, access and timing | **Unresolved physically.** Capture, buffering, power isolation, restoration and common timing must work under one set of caps. A second formatter or hop can consume the margin. The allowance is not a proof that all hardware fits. Readable residuals, new timing symbols or power converted to carriers change the theorem. |
| Delivery limits and prediction | **Derived conditionally.** Booked occupancy gives the delayed obstruction. The calibrated sign risk gives a separate restriction under a cellwise cap with screening. Markov independence can be weakened to a test on decision advantage. The bound on the score uses only two linear quadrature tests and the stated clipping and advantage allowances. |
| Shared path-preserving quantum return | **Incompatible** with the full mixed-stock sign table under the specified interface. All programs separately fit. Allowing the return to read an orientation tag can invalidate the joint obstruction. **Attainable mathematically** on the calibrated coarse and uniform menus. This criterion is not established for other preparations, analog reads or arbitrary quantum apparatuses. |
| Histories | **Additional premises and unresolved origin.** The field law supplies phases, including $u=e^{it}$ on exchange. The quantum benchmark supplies linear maps, coherent addition at common complete outputs and squared norms. A physical derivation would have to select a composition rule stable under inserting intermediate cuts with all memory, fix the relative action phase, normalization and sampling rule, and justify which records remain distinct. Coarse-graining a positive law alone never supplies these steps. |

No proof uses a finite total universe, fundamental reversibility or generally linear microscopic dynamics. The finite service interface and local optical calibration matter. Merging at the sinks is allowed. The nonlinear calibration controls in [the history argument](HISTORIES.md) change the prediction while preserving selected earlier checks. This separates a premise of the apparatus from a general premise of OI.

### Scope within the foundations programme

Under [#1973](https://github.com/amaybaum/incompleteness/issues/1973) and [#1602](https://github.com/amaybaum/incompleteness/issues/1602), M1 and U1–U2 gain a conditional test linking accessible sign information to a subsequent use. U5 and M2 gain a consistency filter within one calibrated preparation family. The complete operational qubit remains the central open target. Existing conditional consistency results for other menus, including OldA and BLink, neither supply this instrument nor follow from a fit to these profiles. M3 composition, arbitrary dimension, references and entanglement remain open. No geometry or coupling claim is made under U3–U4.

At M4 and U7 take as the *model domain* the stipulated forward bookings with their permitted controls. Within the calibrated, isolated, path-preserving comparison the conditional moment criterion is necessary and sufficient for the specified shared representation. The uniform early setting is an inside example and sign-resolved mixed early an outside example in that mathematical class. They share pulse laws and differ in a supplied preparation selection. Neither has been established as an admissible native OI preparation under one independently justified dynamics. A criterion inferred from the target fit does not establish the physical origin, closure or structural properness of the quantum regime. For M5 there is a restricted domain of classical addition. Distinction from every matched quantum model after uncertainties, as required for an observable departure under U6, is open. A structural difference could have no observable effect.

**Decision consequence.** Improving sign transport alone cannot enforce the required return consistency. The missing physical input is a preparation and loaded access law that fixes which conditional impulse distributions can reach which recipients with what surviving resources. Without it these are conditional measurement and representation results. No adoption, empirical finding, or reconstruction of QM follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.
