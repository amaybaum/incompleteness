# A physical comparison of two pulse signs

**A prepared source, waiting reference, switch and joint record can all run under the same rounded rule.** The two inputs are signs of the same real waveform on two spatial templates. Their relative sign is the discrete choice of equal or opposite phase. There is no need to set the transmitter clock to the receiver clock. There is a need to match the receiver's two references to each other. This device gives no continuous angle, optical identification or rotation rate.

There are two versions. With the first detector alone the outgoing paths depend on phase and two local records persist indefinitely on an infinite axis in the specified preparation. Adding a second detector brings the comparison into one lattice site's two-slice state for **34 consecutive ticks**. Its output subsequently fails. The two persistence claims apply to different arrangements.

## Preparation

Let $C=(1,0,-1,0)$ and $S=(0,1,0,-1)$ repeat every four sites. Use the earlier $U=S_x C_y$ and $V=C_x S_y$. Use either the flat background 3 at $q=8$ or $5+(1,1,-1,-1)_t F$ at $q=20$, with the initial report's period-four handed pattern $F$ or its y mirror. The background neighbour sum is six times its constant part. Throughout the claims below the additive difference stays between $-3$ and $3$, so representatives stay in range. With $R(n)=\lfloor(n+1)/3\rfloor$ the difference satisfies the same rounded recurrence over integers. The two templates have disjoint supports and zero transverse neighbour sum. Before interaction with any downstream device, the first apparatus alone therefore obeys separate copies of

$$
u(z,t+1)=R(u(z-1,t)+u(z+1,t))-u(z,t-1).
$$

For each coefficient choose $p=\pm1$ independently. At $t=-1$ its source is blank. At $t=0$ add $-3p$ on layer 0 and $2p$ on layer 2. In both starting slices also place a unit oscillator on layer $D\ge12$ with values $r(t-h)$ for $r=(-1,-1,1,1)$ repeated. Both coefficients use the same arbitrary offset $h$. Since $R(\pm1)=0$, an isolated unit oscillator remains fixed in space and negates itself every two ticks. These are initial data. No further drive, observation or reset is applied.

## Source and switch

Write $f=(1,0,-2,0,2,0,-1)$ and $g=(1,0,-2,0,2,0,-2,0,1)$ starting at index zero, zero outside. At ticks 6 and 7 the source alone has become

$$
p(-1)^t\left[f(3z-t-2)+g(-3z-t+6)\right].
$$

Direct substitution checks both ticks. For either shape $v$, checking $R(v(n-3)+v(n+3))=-v(n-1)-v(n+1)$ over its support extended by three on each side proves free travel. The pulses separate, leaving the left companion behind. The right pulse encounters the waiting oscillator.

| Condition | Outgoing right-source pulse | Reference after encounter |
|---|---|---|
| $p=r(D-h)$ | Continues unchanged | At $D-4$ on ticks of parity $D$, at $D$ otherwise |
| $p=-r(D-h)$ | Returns as $p(-1)^t f(-3z-t+6D-10)$ | Remains at $D$ |

In both cases the reference value at the listed site is $r(t-h)$. Transmission physically sends a pulse onward. Reflection sends one back. The record is a positional change in one of the two time parities.

**Finite proof of the table.** Put $w=z-D$, $u=t-3D$ and multiply the coefficient by $p(-1)^D$. The incident field becomes $(-1)^u f(3w-u-2)$ and the reference sequence becomes $(k,l,-k,-l)$ with $k=p\,r(D-h)$ and $l=\pm1$. For each of the four choices start at $u=-18,-17$ with their sum, then apply the recurrence through $u=19$. The table at $u=18,19$ follows by exact integer iteration in `finite_proof()` in `phase.py`. For $k=-1$ the outgoing shape in these coordinates is $(-1)^u f(-3w-u-10)$. The calculated peak is two and $w\ge-11$ over the collision. The 101-site simulation has enough width even at speed one.

At the start of this check the pulse is at least three sites from the reference and was farther away previously. The left companion is at $z\le -4$ throughout the check while $z\ge D-11$ for the collision. At the end, each outgoing pulse is separated from the remaining oscillator sites by more than two and recedes. The reflected pulse and the left companion have the same speed and retain a separation of more than two by the displayed formulas. Thus no stencil mixes those parts. Two consecutive slices and the free identities prove continuation for arbitrary distance and time without returning disturbances.

Let $m$ mark transmission. In the first arrangement, well after passage, compare the raw values at $D-4$ and $D+4$ at the transverse sample $(1,0)$ for U or $(0,1)$ for V. The sum of absolute differences over any two successive ticks equals $m$ since the backgrounds agree. This formula diagnoses the record. The routing itself requires no such calculation. For signs $p_1,p_2$,

$$
m_1\mathbin{\mathrm{xor}}m_2=[p_1\ne p_2].
$$

Varying distance by two can exchange both individual outputs. A common clock shift does not change their agreement. Inverting only the second reference by a two-tick offset reverses the verdict at every distance, a controlled endpoint artefact. Without a reference both pulses continue. Without a launch both oscillators stay put. Hence a silent record alone cannot certify that a source fired.

## Physical combination at one site

For the second arrangement, add two oscillators on layer $E=D+16$ in both initial slices. At transverse coordinates $(0,2)$ and $(2,0)$ modulo four use $r(t-j)$ and $-r(t-j)$ respectively. The new offset $j$ is arbitrary and independent of $h$. The oscillators are isolated until arrival. With $X$ the **raw** lattice value at $(0,0,E)$, the physical two-slice state encodes

$$
(X_t-X_{t-1})\bmod 2=[p_1\ne p_2],
\qquad -7\le t-3E\le26.
$$

The two inputs interact in the evolution before this single-site readout. The background at a given site always has the same parity on consecutive ticks. Its removal requires no stored baseline. The parity interpretation is ours. No downstream agent executing the arithmetic is assumed.

**Proof and countercontrol.** In coordinates $w=z-E$, $u=t-3E$ the arriving field is $(aU+bV)(-1)^u f(3w-u-2)$, with the common sign $(-1)^E$ absorbed into $a,b$. The two nonzero transmitted signs must agree if both pulses pass. The complete input set is therefore $(0,0)$, $(1,1)$, $(-1,-1)$, or either single filled component of either sign. Exactly one filled component means unequal source signs. For these seven cases and four oscillator offsets, `junction()` iterates the full three-dimensional difference recurrence from $u=-18,-17$ through $27$. The starting fields have disjoint stencils. This check starts at $t-3D=30$, after the first collision. The new interaction stays at $w\ge-12$, at least four layers beyond the first reference, with peak at most three. The 113 axial sites contain the entire finite disturbance even using a speed-one bound. All 28 cases satisfy the displayed identity over the window. At $u=27$ all 16 single-component cases give the wrong bit. No indefinite joint memory follows. Scattered fields may later disturb the first detector.

## Replay and scope

Run `python3 -I -B phase.py` with NumPy. The collision rows give $k,l$, lowest occupied coordinate and peak. For a separate direct test, `raw_trials` updates the actual six-neighbour representatives modulo $q$. It exchanges the endpoints by reversing the device in the fixed laboratory background, keeping the U and V conventions. Distances 12 through 15, all four offsets $h$, four sign pairs, both directions and both handed backgrounds at $q=20$ give 256 configurations. The flat $q=8$ test gives 128. For each first-detector control the replay checks every cell on ticks 64 through 70 on a $4\times4\times80$ torus, then the two records. Blank controls repeat inputs. The combined $q=20$ device with $j=0$ on a $4\times4\times112$ torus gives 8,704 correct two-slice checks across 256 configurations and 128 errors on the following tick. These counts describe deterministic checks, without a statistical independence claim.

The construction was found by exploring small integer seeds and detector placements. It requires precise initial preparation, a repeated transverse pattern and a known valid input family. The source launches once, producing a companion pulse as well. Creation of matched references from generic states, autonomous selection of later messages, repeated operation, tolerance to disturbances and a self-timed decision about when the joint record is valid remain open. The mirrored backgrounds give identical difference dynamics within the representative margins. No distance-dependent relative phase is generated here.
