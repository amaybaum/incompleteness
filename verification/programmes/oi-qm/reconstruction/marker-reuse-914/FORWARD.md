# From the copying impulse to a usable record

**[Goal link (§A.47)](SCOPE.md).** For [#914 row 20](https://github.com/amaybaum/incompleteness/issues/914) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), can an embedded observer keep and use a path record when a later measurement sends the signal back to the marker?

This is a conditional paper calculation. It combines [reciprocal marking][tag] with a [position transfer][shear]. The earlier [return pulse][pulse] was already in flight at release. Here the decision to return can first be made after the copy has settled. A reader can subsequently request another bit. This separates a mechanical effect, an optical measurement and the act that uses their records.

## 1. Inputs fixed before the comparison

**Premise check.** Use the [amended guide](https://github.com/amaybaum/incompleteness/issues/1958) and [Main §4.5][main]. The apparatus has finitely many commands and record symbols. The hidden variables can range continuously. No recurrence is needed. The equations run forward, including into absorbers where different histories can merge. Local Hamiltonian evolution in two windows and calibrated linear propagation of the modes are model assumptions. A separate test concerns linearity of the quantum description. None requires a generally linear or reversible microscopic rule.

**Source.** Send two modes of equal frequency $\omega$ with actions $I_L,I_R$. Use positive rotating phases $\theta_i$ and amplitudes $\sqrt{I_i}\exp(i\theta_i)$ in a common calibrated frame. A full packet has action $J>0$ and energy $\omega J$. Send it through L alone, R alone, or both equally with $\phi=\theta_R-\theta_L$ at $0,\pi/2,\pi,3\pi/2$. Reserve $\pi/4$ for prediction. A balanced input has two fields. The arm labels of the single-arm tests do not assign a path to that input. Use the same ready law independent of these preparations.

In separate controls send vacancy, or physically block either or both arms of a balanced packet before marking. Each closed arm transfers $\omega J/2$ into a matched dump. A separate occupancy flag from the source and gates specifies whether any packet should reach the marker. It is identical on the whole full-packet menu. Isolate the preparation labels and the dump records.

**Ready apparatus.** Prepare a marker and probe with positions $X,x$ and conjugate momenta $P,p$. Hold residual drift at zero. Use independent centered uniform positions of half-widths $A,a>0$ and independent momenta with

$$
h=GP=\pm\pi/4\ \text{equally},\qquad T=GHp\sim {\rm Unif}[-\beta,\beta],
\qquad 0<\beta\le\pi .
$$

Here $G>0$ has dimensions length per action and $H>0$ is dimensionless. Set

$$
d=GJ/2,\qquad D=d/A,\qquad a+Hd<HA .
$$

At preparation keep $z=\operatorname{sgn}p$ on a separate isolated latch. All sign tests assign zero to $+1$. For the single alternative impulse law, half the time draw $T/\beta$ uniformly on $[-1,1]$. Otherwise use an independent fair sign and magnitude $1$ with probability $1/4$ or $1/3$ with probability $3/4$. Keep all other inputs fixed. Both laws have full interval support, fair signs and variance $\beta^2/3$ since $1/4+(3/4)/9=1/3$.

**Other controls.** Use all pulses off, mark without copying, copy without using the readout, supplied information with the same single-arm discrimination and independent matched impulse, sham information with that impulse, and paid replacement of the returning momentum by independent stock of the same marginal. Also test a phase leak, an extra return label, fixed gaps and access to crossing time. These are changes of interface. None can be selected on the basis of a detected outcome.

**Errors.** The nominal mechanical, optical and sign laws are exact. For a separate robustness test allow total variation at most $10^{-5}$ per input and program from its nominal raw probability law. Count all faults in the envelope, including any assignments made to ambiguous responses. Keep the specified input states, isolation and shared maps exact in that test. A strict exclusion must hold throughout the envelope. No data or electronics specification here establishes such accuracy.

## 2. Access, timing and costs

Use ten successive slots of duration $\tau>0$. Times below are in units of $\tau$. Every signal route has speed $v_s$, length $v_s\tau$ per whole transit slot and proportional lengths for fractions of slots. Matched storage gives the same delay and free phase. Each digital hop has length $v\tau/8$ at speed $v$, delay error at most $\tau/64$, and at most $\tau/16$ for each station to form or decode a word.

| Time | Operation and deadline |
|---|---|
| 0–1 | Prepare source, arms, switches, sign latch and detector stock. Clear both action outputs. |
| 1–2 | Mark by a rectangular pulse. |
| 2–3 | Copy by a second rectangular pulse. Decouple the probe. |
| 3–4 | Read the probe once, store its qualified sign $b$ by 3.75. Keep the signal and marker. |
| 4–5 | Choose at 4.125, send the switch command and complete an exchange or matched delay in the last quarter. |
| 5–6 | Bypass (0), return straight (S), or return on exchanged paths (E). |
| 6–7 | Restore path order and recombine by 6.25. Expose from 6.25 to 6.75. Settle the raw port word by 7. |
| 7–8 | Request the sign or suppression at 7.125. Deliver $b$, the port and the reply by 7.75. |
| 8–9 | Route one powered pulse between 8.25 and 8.75 when enabled. Hold the records through this slot. |
| 9–10 | Isolate and drain spent elements. Clear holders and outputs. Replenish by 10 or inhibit reuse and record failure. |

**Routes.** A fresh selection is independent of all previous variables. An external selector can also apply the reserved rule S for $b=+1$ and E for $b=-1$ (bypass on blank). The selector gets a separate buffered copy. A controlled path crossing before and after the same interaction exchanges the two fields for E. S uses matched straight paths. The same pulse, references and marker are present in both. The bypass uses a matched delay with dummy loading. Route codes terminate at the switches. Neither the return device nor its ancillary input receives a command distinguishing S from E. In particular the switches must leave no usable pulse shape, timing, polarization, driver state or return field that identifies the route. The actual path at the contact can of course differ.

**Read and act.** Capture the decoupled probe on the two sides of a split receiver at a common time. The indicated side sets a latch. The stop takes the incident momentum, with its return load held away from the marker. On an empty booking the probe still undergoes its pulse and is dumped. The reader receives a blank. The sign store sends $z$ only on request, otherwise a positive acknowledgement of suppression. The request is logged at the actuator. Powered buffers send fixed-energy words on dedicated rails with a separate valid signal. Use levels 0 and 1, threshold $1/2$ and error at most $1/4$ per level. Terminate the leads at their receivers. A request and response over two hops and three stations need at most $2(1/8+1/64)+3/16=15/32$ slots. This fits the delivery interval. A single hop with two stations fits the choice interval.

Let $y=\pm1$ denote the settled port. An enabled actuator switches two output paths at each negative input, starting with the positive path. It includes the sign input only on request. One release then produces the physical action

$$
B_{\rm act}=by\quad\text{or}\quad byz .
$$

Interchange the valid rails of one input downstream of storage at fixed timing, load and other inputs. The pulse changes sides for each included input. Divert any required word, validity signal or acknowledgement to a matched load and the gate stays shut. A connected sham or matched delivery of the same value preserves the act. These tests matter even with a correct table. A [second copy in a heat signal][heat] could permit a gate that uses a lead for validity alone. Earlier copies on the selector, the probe stop, the controller and the sign source, the marker itself, gap stock, clocks, supplies, waste and any cooperating readers are isolated from the actuator except on the specified routes. This is required of the interface and has no physical validation here.

**Faults.** Accept one framed word per required channel with its enable in its assigned interval. Reject early, duplicate, missing, inconsistent or malformed words detected before release. Inhibit action on vacancy or an invalid port. Keep all raw indications, late arrivals, spurious outputs, multiple actions and failed clearances. An arrival after the release cannot recall an act. Isolate that arrival and flag the failure. A false valid substitution can change the act and counts against the original target. Silence on vacancy is required throughout. Failure flags are distinct from that silence.

**Budget per booking.** Reserve the same signal, marker, probe, spares for substitution, rejected-energy stores, reference, two switches, delay, timed pulse drivers, two powered gap detectors and actuator. Allow 32 directed single-use digital leads, 128 stored words and 256 powered modules, with matched terminations. The service needs a source flag, a gated copy, a selection and two switch settings, two port flags, a request, three final deliveries, the act and their acknowledgements. Even separate leads for those messages and their acknowledgements fit 32. Four words per lead suffice for a value, timing class, validity and an overflow or fault summary. Spare capacity goes unused or into matched loads. Exact analog trajectories are mathematical variables. The service stores finite symbols.

Reserve travel and momentum ranges

$$
|X|\le A+2d,\quad |P|\le P_*={5\pi\over4G},\quad
|x|\le a+H(A+d),\quad |p|\le p_*={\pi\over GH}.
$$

The controls require fresh stock, a delay or a dump in place of an omitted operation. Include disposal of old stock. Bound the interaction energy in either marking window by $W_M=dP_*/\tau$ and in the copying window by $W_C=H(A+d)p_*/\tau$. Let $e$ exceed $\omega J+2W_M+W_C$ plus the stipulated maximum stored energy of one complete ready set, including the supports and spares. Require each powered module to use at most $e$ per slot, including loading, timing, waste removal and restoration. Budget $4096e$ each for supply and sinks, covering $2560e$ of module use, the packet and both switching edges of the pulses. Include the loads of every latch, absorber and substitute in this accounting. This is a finite service allowance. The assumption that bounded devices can deliver the ideal transfers, fresh independent analog samples and isolation at that cost is unresolved.

## 3. What the contacts do

Write $\delta=(I_R-I_L)/J$. For marking, the interaction Hamiltonian is $(G/\tau)(I_R-I_L)P/2$. Both actions and $P$ are constant. Hamilton's equations advance $(\theta_L,\theta_R)$ by $(-h/2,h/2)$ and take $X$ to $X_1=X+d\delta$. The rotations extend to zero modes without assigning a phase there.

For copying use $(H/\tau)X p$. The velocities of $(X,P,x,p)$ are $(0,-Hp/\tau,HX/\tau,0)$. Thus

$$
x_1=x+HX_1,\qquad P_1=P-Hp,\qquad GP_1=h-T .
$$

The reaction occurs before any read. A reference support with position $Q=0$ and negligible drift could carry the compensating $+Hp$ by replacing $X$ with $X-Q$ in the copy Hamiltonian. That support would retain a further physical copy of the impulse. The fields keep their free energy. Each pulse has constant interaction energy while engaged, so its ideal on and off works cancel with nonzero transient capacity in general. Transport, suppressed drift, supports, probe capture and replenishment still need their own sources.

The second marking pulse uses $P_1$. After restoring path order, the added relative phases over both encounters and the final marker positions are

| Program | Relative phase added | Final position |
|---|---|---|
| 0 | $h$ | $X+d\delta$ |
| S | $2h-T$ | $X+2d\delta$ |
| E | $T$ | $X$ |

For E the right input receives the left shift in the second pulse and the left receives the right shift. The second displacement changes sign as well. Reversing the order of the paths is a forward operation. The marker still carries $P_1$.

**What is acquired.** On a nonempty booking the sign is $b=\operatorname{sgn}x_1$. At each $x$, the threshold for $X$ is $-x/H-d\delta$ inside $(-A,A)$. Integration first over uniform $X$ and then over centered $x$ gives

$$
\Pr(b\mid\delta)=(1+bD\delta)/2 .
$$

The difference of positive rates between R and L is $D$ with $0<D<1$. Equal-prior success in guessing the arm is $(1+D)/2$. Both signs occur on both arms. At fixed $X=x=0$ changing the arm changes $b$. Disabling the mark at those same inputs removes this distinction. Neither the ready holder nor the newly written sign gives an exact arm decoder.

The sign of the outgoing probe itself is a different target. At separation the blank latch lacks that sign. At fixed other inputs with $X_1=0$, either sign of $x$ is possible. The latch therefore acquires a nonconstant probe label. It and the isolated sign store each keep a clock-independent code through the act. The port latch holds its label from settlement. If the original $b$ holder is lost after handoff, the actuator can still have a copy, as in the [holder diagnostic][holder]. This distinction follows the [record and retention tests][record]. It gives no exact measurement of an arm on balanced starts.

For the [single binary decision][service], use the final held words and flags as a finite view. A start includes the program, deliveries and interventions. A command selects an output side with the fixed enable logic above. Its trace includes the pulse, silence, costs and clearance. Require the specified act on valid deliveries, suppression on detected invalids, all stated swaps and diversions, and common decoding of the retained words at the designated cuts. The code of a stored word is unchanged over those cuts. The label alphabet is nonempty. The displayed product gives one rule for all nominal valid starts. Thus there is no mutual forcing of opposite commands on that service by [necessity][nec]. [Sufficiency][suf] assumes a finite cover and unrestricted command tables. It supplies no physical switch. Actual faults that defeat service remain failures. Neither the selection of a return nor the later request is inferred from the binary criterion.

## 4. From energy to events

Use a balanced sum and difference recombiner. For relative shift $\Delta$ above, the two energies in units of $\omega J$ are

$$
d_y={I_L+I_R+2y\sqrt{I_L I_R}\cos(\phi+\Delta)\over2J}.
$$

Isolated detectors receive cumulative drives $t d_y$ at exposure fraction $0\le t\le1$. Extend the [finite opposed-gap calibration][gap] by supplying uniform $U\in(0,1)$ independent of all other inputs, with gaps $U,1-U$. A crossing at equality counts. The positive port crosses for $U\le d_+$, the negative for $U\ge1-d_-$. Since $d_++d_-\le1$, both can cross only in a final tie. Record that tie as a failed double. Otherwise take the first crossing. The conditional masses of plus, minus, neither and both are

$$
d_+,\qquad d_-,\qquad 1-d_+-d_-,\qquad 0 .
$$

No crossing on a nonempty booking is a miss. A null tie is still a failed start. With fixed gaps $1/2,1/2$, every full single arm gives a double and a blocked half packet gives no crossing. Thus the supplied gap law matters even for calibration.

A positive hit occurs at fraction $U/d_+$ and a negative one at $(1-U)/d_-$ when the relevant drive is nonzero. The probability of a hit at port $y$ by fraction $t$ is $t d_y$. Even a clock reporting the first three quarters gives simply $3d_y/4$. For this stock and ramp, the full crossing time conditional on port is uniform and independent of the preceding optical variables. A reader of the gap as well can recover the dose from the time. Exact times and analog energies remain separate from the digital service.

For either blocked half packet the raw sign law uses $\delta=\pm1/2$. Each port has mass $1/4$ and the miss has mass $1/2$, independently of the sign. Retain the unused or rejected energy, the miss, the sign and the resulting silence. On vacancy or complete blocking the drive vanishes, the copy is blank and the action silent. The sign source and any requested reply can still exist. No normalization here conditions on a count.

## 5. The full-packet table

Let $r=b$ with mass factor $m=1/2$, or $r=(b,z)$ with $m=1/4$. The second table resolves a sign already stored at preparation. Actual delivery can occur only after port settlement. The single-arm masses are

$$
q_{Lr}=m(1-bD),\qquad q_{Rr}=m(1+bD).
$$

Each single arm splits each mass equally between the two ports. In a balanced packet the record mass is $m$. The sign $b$ depends on positions alone. Averaging $\exp(i\Delta)$ at the stated resolution gives

$$
C_0=1/\sqrt2,\qquad C_S=0,\qquad
C_E=\mathbb E[e^{iT}]\ \text{or}\ \mathbb E[e^{iT}\mid z].
$$

Indeed $\mathbb E[e^{2ih}]=0$ independently of the impulse. For uniform impulses $C_E=\sin\beta/\beta$ or $e^{iz\beta/2}\sin(\beta/2)/(\beta/2)$. The raw balanced probabilities for each program $s$ are

$$
p(r,y\mid\phi,s)=\frac m2\left[1+y\,\operatorname{Re}(e^{i\phi}C_s)\right].
$$

These formulas include the whole occupied mass. They also give the sign and port words that drive the actuator. Failures with zero nominal mass still have their own entries. Testing whether these tables admit the same physical interpretation across programs requires the shared interaction comparison.

[tag]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md#L5-L25
[shear]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/autonomous-extension-914-20261202/3-DIRECTIONAL-CONTACT-RESULT.md#L23-L38
[pulse]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/measurement-return-paths-914/RESULT-REVIEW.md#L38-L40
[main]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/papers/Main.md#L740-L750
[heat]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/bias-read-914/RESULT-REVIEW.md#L38-L50
[holder]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/forward-receiver-914/RESULT.md#L41-L54
[record]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[service]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/record-use-914/RecordUse.lean#L37-L75
[nec]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/record-use-914/RecordUse.lean#L173-L185
[suf]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/record-use-914/RecordUse.lean#L270-L273
[gap]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/beam-splitter-914/MODEL.md#L44-L58
