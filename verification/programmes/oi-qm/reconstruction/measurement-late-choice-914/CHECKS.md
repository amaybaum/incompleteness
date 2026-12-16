# What is read, and which inputs actually act?

**Goal link (§A.47).** For [#914 row 20][issue] and [#1723][use], does the [specified apparatus](CIRCUIT.md) acquire new information, keep it at the original holder and use it? The checks below are paper deductions from the gates. Every test retains all acts through cut 128.

## Acquisition and handoffs

Use the [record tests M1–M3 and NoPrior][record]. On live trials take the target to be the source positions and their label to be $x$. Fix the program and tape. H is blank at 0. At **every** initial state of the complement of S there are starts of both labels. The whole history in R through 16 is identical under a change of $x$ at fixed other inputs. After the first contact, $L$ at 18 and $W$ at 19 already hold $x$. By 20 H contains $[x]$. This proves acquisition from the declared preparation, with both labels present. One decoder, the index of the occupied rail, works at H at **every** cut 20 through 128, including on wrong late responses. A holds the polarity separately from 24. G reads H again at 127.

In the paid arms $P$ determines $x$ at 0. H still starts blank, receives the value and retains it. The complement test for fresh acquisition fails. At fixed $x$ the entire paid source, its travelling copy and the choice of which transducer is used are constant across all four source pairs. No information about $u_0,u_1$ is supplied with the paid bit.

Apply [AccessEvent][access] to each local transfer on its valid booked starts with the indicated quantity varying. At the left cut the receiving port is blank, has a fixed seed or, for the second steering step, holds a pulse that leaves both parities possible. At the right cut it decodes the quantity. The listed inputs together with that port and the constant preparation determine its whole new state. Thus the delay is positive, the receiving port gains a record and the screening condition holds. This tests the named port. [Earlier copies and timing][timing] can already predict some transfers.

| Input at left cut | Receiving port and cuts | Quantity and screening map |
|---|---|---|
| Early wire in live operation | E at R, 16 to 17, then L, 17 to 18 | E copies $e$. Exchange the seed $[o]$ under $e$ to recover $x$. |
| Paid $P$, then arriving T | T, 0 to 17, then V, 17 to 18 | Copy $x$ by exchanges on fresh zero pairs. Live inert input has no variable paid label. |
| Selected L or V, then W | W, 18 to 19, then H, 19 to 20 | Route the selected pair, then steer the appointment unit by its 1 rail. |
| H | A, 20 to 24, and G, 124 to 127 | The two separate reserves each go to rail $x$. Neither reader needs the other. |
| S bins, then R bins | Raw inputs, 64 to 65, then U, 65 to 68 | Transfer the word, then toggle each fixed seed by its bin and by $c$. The record is $\widehat u$, subject to the [accuracy test](RESULT.md). |
| First control, then pulse and second control | Pulse, 72 to 73, then 73 to 74 | First $\alpha$, then its parity with $\beta$. At the second input the pulse alone still admits either parity. |
| Addressed pulse | Each cell inlet, 74 to 80 | Inlet $j$ receives the indicator of $q=j$ when one request is sent. |
| On $q=j$, cell $j$ and its incoming unit | Its two outgoing rails, 80 to 81, then K, 81 to 96 | The occupied rail identifies $v_j$. Its individual route to R supplies address and value. |
| K, then the four stages and U | Y, 97 to 101, then D, 101 to 103 | Transfer $(q,v_q)$ to one stage. Exchange on the selected bit and sort by second index to get $d$. |
| D, then J and A | J, 104 to 106, then O, 107 to 112 | Copy $d$, then route by the latched polarity, using N for neutral service. |

The fixed masks and orientation are available to their local contacts. The raw ports use those settings in interpretation. The paired outputs need no time-dependent decoder. On each full first-service test $x$ varies. In the slow live program, at either fixed early symbol, both values of each $u_j$ and each decoded $\widehat u_j$ occur before conditioning on the late bins. The occupied early branch has only three decoded pairs. In the anticipatory test only the announced component earns a variable source-bit record. A constant arm or a fixed address supplies no new record of that constant.

Before 96 even the whole R history leaves all four cell pairs possible. At the contacted cell the value influences the outgoing path earlier, at 81. R has no tap along that path. Varying just the selected value reverses $d$ and the final output at fixed earlier R records. At 96 R already has enough inputs to predict both. The later transfers implement the comparison and action physically. Internal staging times, including which of four exchanges fills Y, depend only on information already at those contacts.

## Valid changes, suppression and bypasses

A [valid change][swap] keeps time, total load, booking and other drives fixed. For a paired input, exchange the two rails. For a four-rail return, exchange the two values within one address. Each control is a separate start with the indicated switch setting in the table. Preselect a site $j$ and check both $q=j$ and $q\ne j$. No override needs the address in advance. Use the identity permutation on the same ports as the connected sham. It preserves all stages and times. For removal, exchange a pair or quartet with an equal number of blank trap rails and hold the displaced load there. Suppression leaves the named contacts idle. These options use the existing layer, at most four empty local slots at a time and no extra mobile unit. They are fixed before starting. There is no external edit of a running trial.

| Test on booked service | Consequence |
|---|---|
| Reverse just the L leads in the permutation at 18, then separately just the V leads | H follows only L on live and only V on paid trials. The other reversed pair enters the dummy. W and M still get one unit each. |
| Swap H at 20 before its first reader | A, O and G reverse. W, M, the return and the late data are unchanged. Swapping W after it has driven H instead leaves all three outputs unchanged. |
| Remove H at 20 | A and G stay blank. The second contact can still write D and J. With no polarity, J stays occupied and O cannot fire. |
| Suppress only the first reader in 21–22 | The reserve stays in $a$. Even with H, W and the dummy present there is no A or O. G succeeds. N has no connection in this arm. |
| Exchange H with a blank pair at 30 and exchange back at 33 | H is blank on cuts 31–33 for both labels. A, O and G are correct whenever they were correct before. [Restoration][restore] does not rescue continuous access at the [original holder][holder]. |
| Exchange H at 123 or suppress only 124–125 | The late act stays fixed. G reverses or is absent respectively. Neither the paid nor the actuator copy can fill it. |
| Change either valid steering pair alone | The selected cell changes and K changes address. O reverses whenever $\widehat u_0\oplus v_0$ differs from $\widehat u_1\oplus v_1$. Both cases occur by changing the cell inputs. Changing both controls preserves the address and all R data while changing the intermediate pulse. |
| Suppress the second steering exchange | The pulse follows $\alpha$ even for $\beta=1$. A correct output by coincidence does not repair wrong delivery. |
| Exchange the selected cell's two control rails at 79 | Its occupied return path changes value at the same time and address. K, D, J and O reverse in value, including when $U_q$ is wrong. Changing only the unselected cell leaves every received rail unchanged. |
| Suppress the selected cell contact | The wire continues on the zero path irrespective of $v_j$. This can imitate a valid zero. The input no longer controls the return. |
| Swap the returned value at K in 96 | D and O reverse despite unchanged cells. Remove K instead and $B_2$ remains ready, Y and D stay blank and O is silent. |
| Exchange the selected U pair at 100 | D and O reverse while the raw bins and K agree. The other U pair has no effect because its Y lanes are empty. |
| Swap D at 103 or swap J alone at 106 | O reverses in each case. Removing either before use leaves O blank. Suppressing the D reader leaves the final reserve unused even when D is present. |
| Exchange the two polarity leads at the reader in 107–110 | O reverses at fixed J while the latched A record stays intact. Suppression here leaves J in place. Changing D after it drove J cannot redirect O. |

These checks trace the [remaining paths at the last act][paths]. In particular $P,T,W,M$ have no edge to either actuator after H is loaded. Swapping the paid copy $P$ after launch at fixed T or changing the unselected delivery at fixed W leaves the acts unchanged. Changing K after Y is filled leaves the comparison unchanged. Only the two inputs J and the enabled polarity can fill the final stages. For the broader claim allowing redesigned controllers, the [bound](BOUND.md) already grants access to all earlier copies and arbitrary processing of the full word.

## No request, delay and armed vacancy

* Park both booking units and the request. No H, A, K, D, O or G is written. Even delivering traffic with both local bookings off cannot activate an actuator. With just the request omitted and both appointments on, A and G work, $B_2$ stays ready and O stays blank.
* For a late command, hold the same request load in the delayed chooser store one further tick. It reaches the first site at 73 after the 72 contact and its link have closed. It stays there. Neither cell receives a unit, no K arrives and O is absent. This is a failed booked attempt. A parked request and a late one have different chooser states.
* For **armed vacancy**, keep both bookings, the actual request, auxiliary signal, tape, cell values, timing and recovery fixed. In layer 15 route only the incident load E to an empty trap at S. Leave the spare and all other routes alone. The slow return is empty and the original late bins are unchanged. Taking $y=00$ even fixes both bins across the two valid labels and vacancy. For a nominal empty signal this intervention already gives the identical input to R. On every such vacancy H becomes $[o]$, A fires on $o$ at 24, O fires on $o\oplus\widehat u_q\oplus v_q$ at 112 and G shows $o$ at 127. There are no other activations. **Both actuations are false on vacancy.** If the late request is also omitted, the first false act still occurs.
* The same ambiguity affects a missing source word where $00$ is legal. Holding the incident late loads in S instead of launching them makes both decoded bits equal to their masks in the two-bin arm. A valid cell pulse can still cause a wrong action. In contrast, removal of the entire addressed return leaves all four K rails empty, distinguishable from either valid return.

At a fixed tape perfect live first service requires using both early symbols. If the absent input and one valid input are the same empty slot, their entire R histories through 24 coincide. Every such perfect first program must fire on that vacancy. Silence would require changing the early distinguishability or the service requirement. No third symbol, external validity check or retry is used.

## Which histories remain distinguishable?

Use [the continuation question][relative] with the [common-menu restriction][future]. Fix the slow live program with both bookings, the resource budget and the tape. Compare histories under the same continuation inputs, matching any control settings on both sides. Count the entire local R history, including readiness, transients, observed failures, stored copies, timing and future options. This grants at least as much information as H alone. An analyst's external score is never delivered to R.

1. **After the first act.** At 24 change $u_0$ at fixed $e=0$ and all other inputs. The complete R prefix agrees. The late bins and $U_0$ differ and requesting cell 0 reverses O. Even a complete first record cannot predict these continuations.
2. **After recovery.** At 71 keep the same transmitted word and vary just one hidden cell. The entire R prefix agrees. Either address is available via its own physical input pair. Requesting the changed cell distinguishes the histories at K and O. The off and delayed requests cannot expose the change. With both cells fixed, equal R prefixes at 71 have identical R continuations for the same menu inputs. There is no later S exit. In the other direction any different cell pair admits the distinguishing request. Thus every matching prefix needs the two cell values to predict this full menu. R has no operation for reading both.
3. **After actual contact.** At 96 only the selected value has arrived. The other cell retains its value, but the unique pulse is in R and the launch and cell windows are closed. At equal R prefixes changing only that unused value gives identical complete accessible futures. No second address is callable. Conversely equal final acts can hide different K records, for example with both decoded bits and both cell bits zero and opposite requests.
4. **A hidden error.** On the slow live arm with $e=1$, the word for $y=11$ coincides with the word having only bit $k$ set. Each occupied position enters the same bin and the spare is absent. By 57 even the S stores agree. For equal exterior inputs all future records, option changes and visible faults agree. On request $r$ one external score is wrong. If a correctness flag were delivered, these histories would separate. This particular merging of histories is stronger than the general upper bound requires.

For the agreements, follow each available continuation in time. Equal inputs give the same control and the same next stores, including any clocked reads, failed enables and loads left for further use. This repeats for a conditional controller observing that history. From 71 the only possible new input to R is a return determined by the chosen path and cell, or no return. After 96 there is none. This covers the available shams, omissions, delays, reads and acts with their settings matched. Preloaded changes of program are comparison arms. R cannot choose an override retrospectively, read another site privately, or command the chooser on the basis of U.

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[use]: https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361
[relative]: https://github.com/amaybaum/incompleteness/issues/1558#issuecomment-7710097350
[record]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[access]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[swap]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/bias-read-914/RESULT-REVIEW.md#L44-L50
[holder]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/forward-receiver-914/RESULT-REVIEW.md#L43-L51
[restore]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/recovery-options-914/CHECKS.md#L74-L76
[timing]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/report-timing-914/RESULT-REVIEW.md#L19-L21
[paths]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/bell/switch-delivery-914/RESULT.md#L38-L56
[future]: https://github.com/amaybaum/incompleteness/blob/92bb089052d213da0dcb48759971311f811058d5/verification/programmes/oi-qm/reconstruction/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md#L7-L36
