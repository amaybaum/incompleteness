# A common final instrument and a common live return give different tests

**Paper result under #1723 and #914.** The blocked and record-independent returns have common modeled implementations in the three comparisons. The live return has a common final instrument in the classical simplex model. The qubit and affine square instruments are incompatible on the shared output flag. All three fail the common live implementation with one actual return, even when both probes and flexible enable coupling are allowed. The common live failure follows from the calibrated report laws and the requirement that both reports supply the same applied control bit. The final-instrument failures use the respective effect spaces. [Accepted plan](SELF-INCLUSIVE-FEEDBACK-COMPATIBILITY-NEXT-PLAN.md) · [Independent plan review](SELF-INCLUSIVE-FEEDBACK-COMPATIBILITY-NEXT-PLAN-REVIEW.md)

**Scope.** This is the one paper result under the 2026-12-09 execution decision for accepted plan SHA-256 `e9db04daf96a0b8ada036615b485b05e1053cbdbd544f523b3f976d92c25ec8f`. It uses the supplied preparation laws, the declared contact menu and the two ideal probe arms. The report, actuation and returned flag are recorded at their stated cuts. Every ideal qualified attempt returns its fields. Failure statuses in the full attempt alphabet have zero mass in this calculation. The fallback sign at $m=0$ is a real retained sign. Physical failure rates and actual realization of these routes require separate evidence.

## Exact live law and matched controls

Write $E_A^r(\omega)$ for the probability of the requested probe $A\in\{X,Z\}$ giving $r\in\{-1,+1\}$ on preparation $\omega$. This is an effect of the relevant comparison theory. The preflag $q$ is fair. The single-arm enable $m$ is fair through the designated wire from the common tape seed $v$. The spare control sign $u$ is fair. The source bits are mutually independent and independent of preparation and setting. Retain the displayed $m$, the sign $r$, the applied bit $c$ and the output flag $f$. At $m=0$ the sign comes from $q$. At $m=1$ it comes from the probe.

For either live arm the full ideal probabilities for these fields are

$$
\begin{aligned}
 \Pr(m=0,r,c,f\mid A,\omega) &= \tfrac14\,\mathbf 1_{c=r}\,\mathbf 1_{f=+1},\\
 \Pr(m=1,r,c,f\mid A,\omega) &= \tfrac14 E_A^r(\omega)\,\mathbf 1_{c=r} .
\end{aligned}
$$

The second line holds for each value of $f$, with original flag $q=fr$ on the corresponding complete record. The first line follows from $r=q$ and $f=rq=+1$. The label and status fields are those of the selected attempt. The reconstructed preflag and seed are arm-labelled at the endpoint. An additional observation of a raw source register would belong to the record of that changed interface.

Summing the two lines gives $\Pr(f=-1)=1/4$ and $\Pr(f=+1)=3/4$, independent of input and setting. The record-independent return gives the same aggregate channel. Its $q=+1$ half has $f=+1$, and its $q=-1$ half has $f=-u$, which is fair. The blocked return has $f=q$. The comparison between the live arm and the record-independent return matches the aggregate final flag channel. The retained sign, enable and control records distinguish their actions. The first-record laws are the same for the three later returns.

**Shared blocked and record-independent implementation.** Draw the one common $q,v,u$. Use $m_X=v$ and $m_Z=1-v$. Probe the enabled setting once, give its report the actual probe outcome, and give the other report $q$. The blocked return has $c_X=c_Z=+1$ and $f=q$. For the record-independent return, compute a single $c$ from $q,u$ by the prescribed gate and flip the flag once. Each marginal has the correct enable law, first sign, actuation and output, including the derived source values. This gives the passive parent on the shared prefix in each comparison. It uses a sharp probe of at most one setting per attempt, one shared tape, and one return. It is a modeled implementation with supplied inputs and contacts.

## Common final instruments

### Qubit

Suppose there is a common live final instrument with one output flag. Its complete outcomes include both sign records. Restrict its subnormalized effects to $f=-1$ and sum the records other than the two signs, giving positive operators $G_{rs}$ on the input qubit. The required single-arm marginals are $\sum_s G_{rs}=P_X^r/4$ and $\sum_r G_{rs}=P_Z^s/4$, where $P_A^r$ is the sharp Pauli projection. These equalities come from the stated live law on the full qubit input. The fixed axial calibrations also determine these marginals. A positive effect with zero on the opposite axial eigenvector has range in the intended one-dimensional eigenspace, and its value on that eigenspace fixes its coefficient.

Each $4G_{rs}$ would have range in both the range of $P_X^r$ and the range of $P_Z^s$. Those two rays are distinct for every pair of signs. Thus all $G_{rs}$ would vanish, whereas their sum must be $I/4$. This excludes a common final instrument. The argument uses a subnormalized component of the full law. A common instrument would have to supply that component together with all other flag and record values.

### Classical simplex

Use the one internal sign-pair read on $\lambda=(w_X,w_Z)$. The four axial preparations fix the named sign and choose the other fairly, so both balanced mixtures are uniform on the four sign pairs. For a common final device, use two independent fair tape bits to choose one of the following equally likely categories. Write one final flag and the two indicated sets of record labels.

| Category | Shared final flag $f$ | Enables and signs in the two endpoint records |
| --- | --- | --- |
| 1 | $-1$ | $m_X=m_Z=1$ and $r_A=w_A$ in each arm |
| 2 | $+1$ | $m_X=m_Z=1$ and $r_A=w_A$ in each arm |
| 3 | $+1$ | $m_X=m_Z=0$ and $r_X=r_Z=+1$ |
| 4 | $+1$ | $m_X=m_Z=0$ and $r_X=r_Z=-1$ |

Set the two endpoint control labels to $c_A=r_A$. Each marginal is exactly the live law above, with its recovered $q_A=f c_A$ and its own inferred enable seed when a wire is specified. The unused third tape resource can remain reserved. The response law is affine in preparations on the sign simplex and agrees for the declared axial mixtures. The reported fields of this final device are the enabled/sign/control labels and one flag. The object makes a common fit to the endpoint records. Its two control labels need not coincide.

### Affine square state space

On the square the live marginal on $f=-1$ is again $E_A^r/4$ for the sharp coordinate effects. Normalizing a proposed parent's subeffects by the known weight $1/4$ gives affine nonnegative joint effects with the two sharp coordinate marginals. Equalities on the four axial calibration points already fix these affine marginals on the entire square. At each vertex $(s_X,s_Z)=(r,s)$, positivity and the deterministic marginals force the joint pair to be exactly $(r,s)$. The $(+,+)$ joint effect would then have value $1/2$ at the center when computed as the midpoint of $(+,+)$ and $(-,-)$, and value zero when computed as the midpoint of $(+,-)$ and $(-,+)$. This violates affineness. Thus there is no common live final instrument in this local square sector. The sector belongs to the declared box-world comparison. The test uses its local effects. [Square-state comparison](https://arxiv.org/abs/quant-ph/0508211)

## One original flag and one actual live return

Test the same physical requirements on the prefix used by the blocked control. For a common live implementation, both reports must enter the same applied bit $c$, with $c_X=c_Z=c$ and $c_A=r_A$ on successful returns. A single applied bit therefore requires $r_X=r_Z$ on the shared completion. Every declared marginal succeeds on the ideal support, so a common completion of those marginals would have both successes with probability one.

Use the same $X+$ preparation in both arms. With $r=-1$ and $f=-1$, the $X$ arm has probability zero and the $Z$ arm has probability $1/8$. These are all-attempt event probabilities from the live law. On a shared successful history the two events would coincide because $f$ is shared and $r_X=r_Z$. The unequal probabilities exclude the common live implementation in each of the three comparisons, including the classical model with a common final instrument. The common source and flag, the single return and the actual control equalities are the assumptions used in this step.

The contradiction survives even granting the flexible enable coupling and two probe reads of the sensitivity check. It also survives arbitrary finite additional storage when the same single applied bit, physical flag, complete-record calibration and success requirements hold. The same applied bit controls the flag even with added storage for separate sign records. Separate returned flags or separate actuation stages change the task. The blocked and record-independent controls give common returns in the stipulated model, so the failure begins when the two actual reports are each required to supply the one return. The pathwise argument uses an ordinary causal constraint. It applies with an external controller subject to the same contact. The qubit and square endpoint failures additionally use positive quantum effects and affine square effects respectively.

## Relation to physical inference

Wolpert's weak inference, in Definition 3, concerns a device with a setup function and a conclusion function on the same history space. For each binary probe of a target function it requires a setup value whose entire fiber gives the correct answer to that probe. Proposition 1(ii) shows that for any device there is a binary-valued function it fails to infer. That universal inference limit supplies the background to the physical question here. [Wolpert, Definition 3 and Proposition 1](https://arxiv.org/pdf/0708.1362#page=10)

In the present test the preparation and commanded setting specify the attempted history, the retained sign is an actual observation, and the return uses that sign later in the same history. The comparison asks for a common device for two fixed instruments and their calibrated laws. The pathwise exclusion uses an equality of two control requirements on one successful history and the unequal probabilities those requirements would equate. The quantum and square endpoint arguments use their own effect-space constraints. Each single arm has a consistent forward history. The construction is a finite compatibility result under specified contacts and calibrations. Deriving those operational conditions from physical inference limits is a separate mathematical task. The square result also places the same endpoint activation in a nonquantum effect space. [Earlier diagonal comparison](https://github.com/amaybaum/incompleteness/blob/eaac62352200ec907c0ec18f656f173897d3527d/verification/programmes/oi-qm/reconstruction/hobs-readiness-self-reference-914-20261202/2-H-SR-RESULT.md#L1)

## Native gate

Common native loading on the 32-site ring remains the first source requirement, with $Hz=-Hd$ and the incident fields on the common support. The lag $r$ contributes to the existing acquisition. A later return needs a physically acquired and retained report itself as the control of a distinct write. The reviewed 16-site delayed-spare model transports a supplied paired trit pulse. It suggests nominating a local release component $(\Delta u_5,\Delta u_6)=(\ell e_{-4},\ell e_{-5})$ and a later receiver at site $-6$ and cut 7. This is a candidate for a future source test. A native writer must create the paired fields after cut-4 retention, with $\ell$ determined by the actual report. The timed read and write, receiver, matched block, genuine zero release, differences in other fields and preservation of all six target cuts require a physical witness. **Physical measurement sourcing remains NOT PASSED.** [Native launch gate](NATIVE-COMMON-LOADING-NEXT-RESULT.md#physical-sourcing-decision) · [Delayed-spare transport](PHYSICAL-MEASUREMENT-NEXT-RESULT.md#stock-constraint-and-witness) · [Shared-ring interface](SELF-INCLUSIVE-FEEDBACK-COMPATIBILITY-NEXT-PLAN.md#native-dependency-and-bound)
