# What the first actuator output forces at the holder

**Conditional paper result.** In the full positive example, every bridge current giving the specified actuator pair at 11 makes both original holders look vacant. In the other signed examples two levels avoid loss and a third causes it. All three give the same first actuator output. They differ in their dependence on the actuator clock.

## Admission and comparison

The [common release test](../forward-receiver-914/RESULT.md#L7-L25) and [independent review](../forward-receiver-914/RESULT-REVIEW.md#L19-L51) stop physical attribution. The apparatus should be identical outside the incident half-space at release. All four complete signed histories already distinguish the label at the holders and have occupied readers at release. Initial ignorance and NoPrior fail. The full specified window also has a forward contradiction with its exterior free. The smaller window and the behavioural task remain open. There is no qualified live acquisition to compare against disabled contact or paid information at matched disturbance.

Use just the supplied [small](../quiet-receiver-914/RESULT.md#L78-L100) and [full](../quiet-receiver-914/CURRENTS.md#L7-L57) triplets, including the same [running vacancy](../quiet-receiver-914/VACANCY.md#L15-L52). A **remainder** is the cut-9 field outside both holder pairs. There are five, counting vacancy once. On each keep the original prefix until the edit, apply [all three donors](../quiet-receiver-914/RESULT.md#L114-L138) to both holder pairs at 9, and use only those donated pairs as the decision view. In channel $j=\pm1$ the donated holder is $(0,h_j)$ with $h_j=j$ for the selected sign and zero otherwise. Both vanish on the empty donor. No preparation flag. Test retention of the original label only with its own donor.

Both bridges and both actuators are blank over 7–9. A start is a change from a blank pair to a nonblank one. Here “first” refers to this interval onward. Require the bridge in the donated channel at 10, followed at 11 by exactly $(0,j)$ at that actuator and a blank opposite actuator. Require no start on empty delivery. At 10 replace only the active bridge current $b_j$ when testing a different level. Keep its lag, both slots of the other bridge and all other fields fixed. The binary menu is $j,2j$. Independently invert the entire actuator row on the centred 16-bit alphabet. This inversion does not extend the binary decision theorem to a larger menu.

## The two simultaneous rows

Each site has slots (lag, current). [Rounded Q](../propagation-gain-1913-20261213/RESULT.md#L11-L20) takes the ordinary six-face sum $n$, computes $G(n)=\lfloor(n+1)/3\rfloor$, subtracts the lag and reduces by $\rho$ modulo 65536 into $[-32768,32767]$. In the positive channel $H=(2,0,1)$ with coordinate axes $u,v,z$. Exchange the first two axes and coordinates in the negative channel. Put $D=H+u$, $B=H+z$, $A=B+v$, $R=H+2z$, $S=R+v$, $X=H+v$.

The following are the six face currents and the subtracted lag, in either channel. Omit the channel index on $h,b$. Every row uses the **same** two-channel field.

| Output | Face order | Inputs | Lag |
|---|---|---|---:|
| B at 10 before editing | $H,R,A,B+u,B-u,B-v$ | $(h,j,0,0,0,0)$ | 0 |
| A at 11 | $B,S,X,A+u,A-u,A+v$ | $(b,j,0,0,0,0)$ | 0 |
| H at 11 | $B,D,X,H-u,H-v,H-z$ | $(b,d_j,0,0,0,0)$ | $h$ |

Here is the side-input check.

* At 9, $R$ and $S+z$ carry $j$. The input to B yields $G(h+j)=h$. At 10, $S$ gets $G(2j)=j$. The alternative shortest route from H via X gives $G(h)=0$. The last three A inputs have zero drives and lags, including the shared sites $(1,1,2)$ and $(2,2,2)$. The four zero H inputs also see at most the unit $h$ against zero lag. The small extra sites $B-2v,B-3v$ at 8 and 9 respectively do not change these rows.
* At D the only possible nonzero face input at 9 is $h$, again with zero drive. Thus $d_j$ is the reduced negative of the detector current at 8. On vacancy and both small remainders this gives $(d_+,d_-)=(-1,1)$. The first two entries of the [full lag table](../quiet-receiver-914/CURRENTS.md#L19-L57) give $(1,1)$ on full positive and $(-1,1)$ on full negative **after exchanging axes**. In particular full negative is not obtained by negating the full positive field. Large lags elsewhere do not enter these sums.
* $H_{10}=A_{10}=0$ for the currents, from blank lags and blank face inputs at 9. The bridge lag at 10 is zero. The bridge current at 11 is zero by parity. Nonzero entries have even coordinate sum plus time, preserved by the update and by the edits at B. Thus the later H and A pairs have zero first slot. Changing $b$ at 10 cannot change another current already at 10.

On a vacancy donor $b=h=0$ in both channels and both rows give zero. The inactive channel of a signed donor does likewise. For the active channel the currents satisfy

$$
 A_{11}=\rho(G(b+j)),\qquad H_{11}=\rho(G(b+d_j)-j).
$$

The control inputs $b=j$ and $b=0$ reproduce the [original and erased observations](../forward-receiver-914/RESULT.md#L41-L56) for both signs.

## Invert before comparing

For any centred $b$, both sums are between $-32769$ and $32768$. Their drives have magnitude at most 10923. Even the subtracted lag leaves magnitude at most 10924. No other representative can give the required output. To give $j$, the integer sum at A must be one of $3j-1,3j,3j+1$. Subtracting its side input $j$ leaves precisely $b=j,2j,3j$ in signed magnitude order.

When $d_j=j$ the same drive occurs at H. Demanding $A_{11}=j$ forces $H_{11}=0$. When $d_j=-j$ the three sums at H are $0,j,2j$, with drives $0,0,j$. The sum must be taken before rounding. Doubling one contribution need not double the output.

The table gives **both** holder currents in channel order $+,-$ at 11. Insert a zero lag before each. A signed column names the donor and the magnitude multiplying its sign. The empty donor has no level.

| Remainder | Empty | +1 | +2 | +3 | −1 | −2 | −3 |
|---|---|---|---|---|---|---|---|
| Vacancy | (0,0) | (−1,0) | (−1,0) | (0,0) | (0,1) | (0,1) | (0,0) |
| Small positive | (0,0) | (−1,0) | (−1,0) | (0,0) | (0,1) | (0,1) | (0,0) |
| Small negative | (0,0) | (−1,0) | (−1,0) | (0,0) | (0,1) | (0,1) | (0,0) |
| Full positive | (0,0) | (0,0) | (0,0) | (0,0) | (0,1) | (0,1) | (0,0) |
| Full negative | (0,0) | (−1,0) | (−1,0) | (0,0) | (0,1) | (0,1) | (0,0) |

**First use and the common rule.** Every signed column starts only the intended B at 10 and A at 11 within the scored interval, with actuator currents $(1,0)$ on positive and $(0,-1)$ on negative. The empty column starts neither. A single fixed magnitude on both signs suffices. At each magnitude, swapping signs holds timing, magnitude and all other A inputs fixed and redirects the act, even on the vacancy remainder. The two routes via X stay silent. The diagonal donor with unchanged unit bridge is an exact sham. Changing the bridge level on that diagonal is a real edit. Only the unit level follows here from the unaltered bridge equation. Rules using different magnitudes on the signs satisfy the same timing and output equations, but their sign swaps alone do not match magnitude. Even equal magnitude supplies no physical energy or disposal comparison.

**Original retention.** Across 7–10 the active H pairs in order are $(0,-j),(-j,0),(0,j),(j,0)$. The opposite channel stays blank. Hence pooled reading works even without a clock. At 11, restricting each remainder to its own donor, both binary commands preserve the small triplet and the full negative distinction. Full positive collides with vacancy for **every** admissible level. This single pair blocks common retention in the pooled comparison even if the preparation were revealed to the controller. Magnitude three on both signs merges all three labels at H in both triplets. A and the union of H and A at 11 still distinguish all three labels. The complete cut contains A. This information has no demonstrated return route to a later physical reader of H.

## Distinguish the causes

| Active $b$ | A current with $S$ | A current with $S$ removed from that row only | H effect of removing $S$ |
|---|---:|---:|---|
| $j$ | $j$ | 0 | None |
| $2j$ | $j$ | $j$ | None |
| $3j$ | $j$ | $j$ | None |

Without $S$ the drive at A is $G(b)$. **The doubled command changes the need for this clock input despite leaving both observed outputs unchanged.** A test requiring that input to be indispensable admits only unit magnitude. H does not receive $S$. Full positive still loses the distinction when the unit act is suppressed this way. Replacing B by vacancy at fixed clock gives $G(j)=0$ at A and $G(d_j)-j=-j$ at H. Restoring X to vacancy alone changes nothing. Restoring both B and X does exactly what restoring B does. The erased bridge entry is displaced at 10. No actuator starts by 11 after erasure.

The two rows share a controlling input. A change at A at 11 cannot cause the simultaneous change at H. Even dropping the action demand within the fixed binary menu gives no new choice. Erasing the bridge also removes delivery. These checks isolate a consequence of input sharing under an exact response constraint, without establishing that action alone costs the record.

**Transfer.** For fixed side inputs let $F(b)$ be the exact recipient output and $J(b)$ the whole local reading. If $F^{-1}(a)$ is nonempty and contained in $J^{-1}(w)$, requiring response $a$ forces reading $w$. Conversely any member of the first set outside the second refutes that implication for freely selectable inputs. With several indistinguishable remainders, first intersect the acceptable input sets for that view. A local escape still needs compatibility with all other obligations. Here that intersection is already known for each sign. To preserve full positive at the exact act would require changing some other input or the permitted observation. Raising the level alone cannot suffice.

## Endpoint and cost

For the unmodified unit histories the [checked continuation](../quiet-receiver-914/RESULT-REVIEW.md#L27-L38) has active A currents $j,0,-2j$ over 11–13, no intervening blank pair and no new start. The [full example](../quiet-receiver-914/CURRENTS.md#L108-L127) uses cancellation of large side currents. Those cancellations have not been assumed for changed levels. All new rows stop at 11. No clearance, later silence, reset or recovery inference follows from them.

Keep [both slots at every site](../forward-receiver-914/RESULT.md#L27-L40), the prepared exterior and clock alignment. The occupied 16-bit slots at 9 number 6 for vacancy, 9 for either small sign, 22 for full positive and 28 for full negative. A two-holder replacement handles four slots. The new bridge command would have to supply a chosen current and handle the displaced original even though only one slot changes. Erasing both bridge pairs handles four slots. Clock removal here is a single-row diagnostic. A whole-clock modification could also change the incoming field. No such operation, power budget, earlier source or re-use of waste has been physically supplied.
