# A tight cost of the second write, and how to remove it

**F1-G · WP-2 · #914 · Author result for independent review**

**Goal link (§A.47).** For #1973 M1, determine which physical interactions can prevent an embedded apparatus from retaining a first observation while receiving a second one. For #1723, identify what the apparatus would have to be able to do to avoid the restriction.

**Main finding.** In a family of scheduled reversible contacts, the old value needed by the archive also shifts the incoming signal. The receiving port must interpret that signal before learning anything else. Only shifts that can be undone with one correction fixed before the new input can freely share a decoder. This gives a sharp storage threshold. It also allows a sharp example of an error floor. In the example with **nine labels per signal**, both tasks are separately perfect. With no helpers at most **54 of 81** occupied pairs can succeed together. One program attains 54 while keeping the archive readable at every cut. Giving either side the right three-state helper restores perfection. A different order can do so even without a helper.

These results concern local records with supplied late inputs, wiring and programs. The models have ordinary classical descriptions. The physical origin of the access boundary is unresolved.

| Question | Answer and evidence |
|---|---|
| G1 · When can both records coexist? | A general necessary capacity test and a converse for a specified common loading library. Both directions for the installed contacts, including surplus side keys. See [forward model and exact reasoning](CONTACTS.md) and §1 below. |
| G2 · How far from perfect? | Two bounds for general separated responses, an improved single-key estimate, a sharp ternary-coordinate example and an exact conflict with arbitrarily small achievable error. §§2–4. |
| G3 · What enforces it? | The order and direction of transmission, absence of timely independent storage, and variation of the response under old shifts work together. Reciprocity alone is insufficient. §§4–5. |

[Scope](SCOPE.md) · [Lean source](RegisterIncompatibility.lean) · [verification, named theorems and axiom reports](VERIFY.md). Names are relative to namespace `Register`. Mathematical results and analytical controls below are conditional. No scientific adoption or preservation is implied.

## 1. The physical restriction

After first acquisition H and R hold $i(x)$, an injection of $N$ old labels into a finite abelian group of $q$ symbols. A paid controller may load **any** residual $k$, old-dependent offset $u$ and two helpers $b,e$ as functions of the old label, with the same table across all attempts. Helper alphabet sizes are $B,E$. A new independent $y$ arrives after commitment. The carrier meets R, undergoes a fixed permutation $f$, then receives the offset. Two exchanges give the local observations

$$
 H=(b,k),\qquad R=(e,z),\qquad z=f(y+k)+u .
$$

This conclusion comes from [the forward steps](CONTACTS.md#2-forward-contacts-and-prices). R briefly has the displaced original copy. At the deadline that copy is on the inaccessible carrier. The law has no previous-value port at R. The whole exposed prefix of H and R, including the transfer, is independent of the new input. H remains readable before exchange. This is a full-load state test with the same interventions for each program, without a freely readable transcript.

Measure the isolated gate's translations,

$$
 D_f=\{d:f(t+d)-f(t)\text{ is constant in }t\}.
$$

The exact threshold is $N\le BE|D_f|$ (`Contact.pack_needs` for necessity, `Contact.pack_from` for sufficiency). The local alphabets alone would give the weaker requirements $N\le Bq$ and $q\le Eq$. For a common visible key, any two perfectly readable second responses must agree everywhere, since either permutation uses every received symbol. Consequently their residuals differ by a member of $D_f$. H needs distinct visible pairs even when it does not see the key. The exact construction packs distinct archive words across cosets and corrects each response before delivery. Separate modes exist for every permutation (`Contact.possible_H` and `possible_U`). When the threshold fails, no common preparation from this family works (`Contact.conflict`).

No assumption of exact intermediate clearing enters. The physical distinction is between the old value needed in the exchange and the same value's effect on a signal unknown at commitment. The general test in [CONTACTS §1](CONTACTS.md#1-outer-test-before-choosing-a-program) also applies to nonpermutations and to history-dependent contacts with a proven envelope. Sufficient raw capacity without joint programmability leaves the converse open.

## 2. General error bounds

### One attempt table

Fix a program and any actual pair of local readouts. Take the $Nq$ occupied pairs $(x,y)$ with equal weights. On an independent tape use the same entire tape on all counterfactual inputs. Require exact preparation, absence of earlier clues, first acquisitions and commitment. For H charge any failed read from the first acquisition through the deadline. For U charge any incorrect deadline read. Missing, uncommanded, ambiguous, extra or late reports fail their affected duty. A local response can be invalid. If a downstream fault spoils an otherwise correct answer, counting the successful local read only enlarges the bound on usable success. Any clue that could improve it has to be included first. For a randomized device, equality of the joint pre-acquisition distributions at fixed other label is required. Here the ready prefix equality holds for each independent tape, a stronger property. If hidden variation is not an independent tape, use all reachable samples for exact acquisition and give no numerical bound until its law has been justified.

For every pair, the contact table in CONTACTS specifies all exposed views. Record each cut's H indicator, their conjunction $h$, the U indicator $u_*$ and the joint indicator $h u_*$. The four weights are sums of $h u_*,h(1-u_*),(1-h)u_*,(1-h)(1-u_*)$ divided by $Nq$. This gives the complete law by pushing the uniform pair through the fixed histories, without multiplying marginal rates. Summing over $y$ at each fixed old label gives the same prefixes through commitment and, at H and R, until the deadline. Summing all continuations to any prefix keeps all its weight. Additional instruments would have to respect this same accounting.

Let $s_J$ be joint success, and $\epsilon_H,\epsilon_U$ the marginal failure rates. The following comparison works beyond the group gates.

* At the same visible key $e$, classify the old residuals *before* evaluating success. Suppose every permissible response on a fixed old start is a permutation and responses from distinct classes at a common key agree on at most $r<q$ new inputs. The partition comes from the contact law. We do not need a common response within a class. It suffices that the bound hold on the actual permitted comparisons. If the classes are chosen too finely, attainable identical responses can force $r=q$ and the test is vacuous. A relaxation including all maps may lose the separation.
* At a mandatory archive cut, allow the entire visible archive set for each residual, including all dependence on later inputs. Let $C_0$ bound the number of distinct visible states in a union formed by choosing at most one class per key. Identical views across keys count once. A row is live when H can succeed for at least one new input under these readouts. In any such selection, choose one successful sample per live row. Their archive views must distinguish the old labels. Thus there are at most $C_0$ selected live rows. This is the `Trial.cap` hypothesis. It still holds if other samples on those rows fail.
* Put $c=\min(1,C_0/N)$ and $\Delta=1-r/q$. Reindex each row by delivered symbol $z$. Each column now contains exactly one attempt per old label. The target is the inverse response at $z$. The number of equal inverse answers for two rows equals the number of forward agreements, by the common input-output pairs. No inverse operation is granted to the apparatus.

### Joint and marginal guarantees

$$
 \boxed{s_J^2\le 1-\Delta(1-c)},\qquad
 \boxed{\epsilon_H+\frac{2}{\Delta}\epsilon_U\ge 1-c}.
$$

**Joint proof** (`Trial.joint`). Within one key, take $n$ rows. Let $m$ be the largest number of live rows in one class at this key. Write $a_z$ for the number of joint successes in column $z$. Count ordered pairs of successful rows in each column. For a fixed first row, at most $m$ live partners can be in its class. Each such partner can share at most $q$ successful columns. Every other partner shares at most $r$, even if it sacrificed some archive reads. Hence

$$
 \sum_z a_z^2\le n[rn+(q-r)m].
$$

Cauchy gives at most $qn[rn+(q-r)m]$ for the square of the block total. Combine the blocks using $(\sum_e\sqrt{n_e v_e})^2\le N\sum_e v_e$ with $v_e=q[rn_e+(q-r)m_e]$. Choosing the largest live class independently at each key gives $\sum_e m_e\le Nc$. Divide by $(Nq)^2$. The formal proof combines integer bounds without division. If $r=0$, each column alone has at most one successful class per key, hence $s_J\le c$ (`Trial.joint_zero`).

**Marginal proof** (`Trial.two_rows` and `Trial.marginal`). Mark live rows with strictly fewer than $(q-r)/2$ receiving errors. Two marked rows of different classes at one key would have fewer combined errors than the required number of disagreements. Thus at most $Nc$ rows are marked. Every unmarked row loses all archive attempts or at least $(q-r)/2$ receiving attempts. Counting these charges proves the second bound, including ties. In particular perfect retention requires $\epsilon_U\ge\Delta(1-c)/2$.

On each attempt at least one failure costs joint success. Thus $\epsilon_H+\epsilon_U\ge 1-s_J$ and the sum of marginal successes is at most $1+\sqrt{1-\Delta(1-c)}$. A peak conditional loss over old labels or over new labels is at least the corresponding mean. The estimates do not promise the same loss on every label. Compare the requested floor and both tolerances to these limits *after* verifying both individual services. A permitted point needs a construction.

**Physical bridge.** A response class here is a coset of $D_f$, represented by $t\mapsto f(t+k)-f(k)$ (`Law.diff_of_shape` and `Law.shape_of_diff`). The worst agreement across different classes is bounded by the largest multiplicity of any value of $f(t+d)-f(t)$ for $d\notin D_f$. For unrestricted offsets and reachable shifts attaining that multiplicity the bound is attained as a response comparison. If there is one class, no such test is needed. `Law.spread` proves the bound in delivered coordinates. `Contact.archive_bound` gives $C_0\le BE|D_f|$ by charging every selected live row to its helper, key and increment from a representative. The proof grants a different successful attempt to each live row. `Contact.performance` applies both bounds to the complete contact program. `same_attempts`, `real_receipt` and `same_scores` in Contact check the reindexing and original labels.

### Stress tests for the bounds

* **Zero agreement.** With $N=q$ cyclic symbols, no key, late archive $k$ and a single uncorrected response $y+k$ per residual, use singleton classes. Then $r=0$, $C_0=1$. With $k=x$ the archive is perfect and reading $z$ succeeds on exactly $1/q$ of pairs. A constant $k=0$ permits U alone. This checks the stronger bound in an offset-restricted interface.
* **Near equality in the general trade.** Let $N=m\ge2$, $q=2m$, one key and $m$ different residuals. Each carries one permutation transposing its own disjoint pair. H receives the residual. In this interface choose an injective old loading, keep the initial archive code through loading and then display the residual. H is perfect. The identity read loses $1/m$ on each row, $r=q-4$, $c=1/m$ and $\Delta=2/m$. A constant residual with its inverse permits U alone. Replacing 2 in the marginal bound by any universal coefficient $a$ requires $a\ge 2(1-1/m)$ for every $m$. Also the gap between the joint square bound and this achieved square is $1/m^2$. This is an analytical control on the abstract interface, without a claim to the scheduled gate library.
* **Uncertainty.** If every occupied pair has mass at least $\lambda/(Nq)$, each nonnegative error cost is at least $\lambda$ times its uniform lower bound. In particular joint failure is at least $\lambda(1-\sqrt{1-\Delta(1-c)})$. At full support exact compatibility is unchanged. If the entire law of labelled attempts and fixed responses instead changes by total variation at most $\eta$, any one event rate changes by at most $\eta$. The weighted marginal lower bound can lose at most $(1+2/\Delta)\eta$. These are comparisons on the same space, including failed records. Vanishing minimum mass allows almost all weight on successful pairs. Correlated labels can remove some comparisons entirely. Independent tapes mix the bounds when they hold on every tape, using a common bound or explicitly averaging tape-specific bounds. A signal-dependent policy cannot be replaced by such a tape.

## 3. A tight case with ample alphabet size

Use pairs of elements of an odd prime field. Both signals range over all $p^2$ symbols. Write $x=(a,b)$, $y=(s,t)$ and let

$$
 f(s,t)=(s,t+s^2).
$$

The increment for shift $(d,h)$ is $(d,h+2ds+d^2)$. It is constant for the $p$ vertical shifts. For $d\ne0$, fixing an increment fixes $s$ and leaves $p$ choices of $t$. Thus $|D_f|=p$, $r=p$. See `Shear.square` for the algebraic hypothesis, `vertical` and `only_vertical` for the two directions, `sparse` for the multiplicity bound. The construction extends to shears whose nonzero horizontal differences are injective. Characteristic two does not satisfy the injective doubling test. The square has additive increments there.

The exact helper threshold is $BE\ge p$ by `Contact.pack_needs` and `Contact.pack_from` with $N=q=p^2$. With $B=E=1$ both local alphabets have $p^2$ states. Nevertheless $s_J^2\le 2/p-1/p^2$. Perfect service separately is possible for every member. For this family even the numerical loss is uniform, since $p\ge3$. This conclusion does not transfer to all permutations.

**A stronger count.** For a single key, let $C$ here bound the live rows of one class and $L$ the number of live rows outside any given class. Write $J_n$ for the number of joint hits. In the ordered-pair proof charge a first row's same-class partners only on that row's hits. Other partners contribute at most $r$ each. Cauchy gives

$$
 J_n^2\le q(C J_n+N r L).
$$

See `Trial.refined`. In the unassisted shear, live rows must have distinct residuals. This gives $C=p$ and $L=p(p-1)$ even if some archive reads fail (`Shear.other_rows`). Consequently

$$
 s_J^2\le s_J/p+(p-1)/p^2.
$$

At $p=3$ this requires $s_J\le 2/3$. The count is over the original 81 inputs (`Nine.original_bound`). It covers any program and any pair of time-tagged local readouts of the stated views, including invalid responses. The alphabet construction, coverage and distinctness, derivative property and individual feasibility are in `Nine.letters`, `covers`, `distinct`, `size`, `shifts` and `separate`. The ternary square has value zero at zero and one elsewhere. Arithmetic on residues suffices, without an input sweep.

**Attainment.** Keep $k=x$, choose $u=-x$ and use the visible archive symbol at every cut. Then $z=(s,t+(s+a)^2)$. Answer $(z_1,z_2-1)$ at R. Exactly the two values $s+a=\pm1$ work, for any odd prime. This gives $2/p$ joint success for that program. At $p=3$ the only failing pairs have $s=-a$. Each old label and each new label suffers exactly three failures among its nine attempts. Thus the same program also minimizes worst conditional failure over old labels and over new labels separately, each at $1/3$, since no worst rate can beat the mean. This is distinct from a worst deterministic single input. `Nine.original_witness` certifies the 54 joint successes and uninterrupted readability on the original inputs. No optimum for larger primes is asserted.

| Nine-symbol programs on the same 81 attempts | Both | Only H | Only U | Neither |
|---|---:|---:|---:|---:|
| $k=x,u=-x$, subtract one at R | 54 | 27 | 0 | 0 |
| $k=0,u=0$, invert at R, H returns the visible symbol | 9 | 0 | 72 | 0 |
| Either timely helper below, sized 3 | 81 | 0 | 0 | 0 |

In row one only the deadline R answer fails. In row two the archive is correct through the offset, then wrong at transfer and the deadline unless $x=0$. No input is discarded. The first two rows are modes of one apparatus, with the first reads and the physical loading held fixed except for the preselected tables. Row three enlarges one bank.

## 4. Which contacts matter?

**The next independent symbol.** Below the threshold H cannot keep enough distinctions using just the residuals with the same correctable response. For two live old rows with the same key but different classes, some equal delivered symbol demands different new answers. Measuring only instantaneous entropy or counting the original slots misses this conflict. The old source remains present outside the boundary. If $y$ is known to the offset controller it can set $u=y-f(y+k)$, destroying the shift restriction while leaving the archive intact. This changes the controller input and its cost. If only a single $y$ is tested per old row, the same common-word test is unavailable. The isolated initial delayed-source alternative would support a causal no-prior test only after checking prefixes for every $y$. It supplies no proof of a free late choice.

**Same hardware sizes, different laws.** For an affine permutation every shift produces a constant increment. Choose $k=i(x)$ and cancel that increment, so both services work. `Change.affine` checks identity transport. Both carrier directions can still operate. For a stronger control take $X=A$ cyclic of odd prime size $q\ge5$ and swap just two symbols in the identity gate. For any shift, at most four starting symbols touch the exceptional pair at either end. An untouched pair forces a constant increment, if present, to equal the shift. Translation would then have to preserve the two exchanged points as a set. A nonzero such shift would exchange them, giving order two, impossible here. Thus $|D_f|=1$ and unassisted J is impossible. Yet $k=x,u=-x$ and reading $z$ succeed except on the two changed inputs of each row. Error $2/q$ tends to zero (`Change.rare`, `rarely_wrong` and `away_read` for the structural and pointwise claims). This is an achievable error, with no claim of optimality. It refutes a uniform gap from exact failure alone.

**Memory at the deadline.** For the shear, one $p$-state helper at R suffices. Use the attaining program and supply $e=a$. R subtracts $(z_1+a)^2$ from the second coordinate. Or give H a $p$-state store of $a$, use $k=(0,b)$, $u=(0,-b)$ and invert $f$ at R. H uses its original symbol before transfer and $(a,b)$ from helper and residual afterwards. Both first-coordinate loads use the same initial copy and require a ready destination, control entry and timely read port. An invisible, late or stranded helper has one effective value at the critical read. A duplicate of the already visible symbol adds no independent distinctions. More generally a deterministic recoding with no added timely input can be composed into the decoder. An extra helper that is physically present but not jointly addressable may make a product estimate loose. The threshold excludes every $BE<p$ in the family and the constructive direction covers every $BE\ge p$. Each new helper may be read again immediately if held unchanged and a passive read is permitted. The old value is still in it. Restoring the blank by reversing the controlled transposition needs its address again. No such clearance or next free use is credited.

**A previous slot.** Keep the value of R at transfer in an extra $q$-state store with one timely copy contact. In the H program $k=i(x),u=0$, take the inverse carrier response at the deadline and subtract that slot (`Contact.lag_bypass`). The register now works for every permutation. Allowing an accessible lag of the displaced carrier or a controller that can remember its old input through the exchange can have the same effect. A wire reaching the port one phase late cannot change any of the 81 deadline outcomes. A retained decoder transcript is a storage channel, even when described as an observer's knowledge.

**Order and reversible removal.** Subtract the first copy from R before the carrier arrives. This reset is already allowed as $k=0$. The specified exchange then hands the blank to H. Delaying the inverse until after the archive has been overwritten cannot restore the required earlier cut. In contrast, move the H–R exchange to immediately after the two equal inscriptions and before the shift. It now exchanges equals. Subtract H from R, use $k=u=0$, keep H and invert at R. The contact multiplicities can be kept. With a fixed release time, use the old commitment phase for the early swap, freeze the tables and old controls then, and load R simultaneously with the independent arrival at L in the next phase. The old transfer phase can be idle. This requires moved contacts and parallel disjoint loading or an earlier time slot. It has the same final deadline and symbol stock. No equal power or wiring cost is inferred. If this schedule is available in a larger family, that family admits J. The earlier order is an installed condition, with no claim that locality alone requires it.

**Bypass and one-way control.** A direct second carrier can swap with R while H remains isolated, using the outgoing carrier as the sink. A visible switch can still move on a disconnected line. The direct path must be counted even if the switch is active. Conversely reciprocity is unnecessary for the abstract restriction. A one-way source can fan the committed $k$ to H and to a mixer producing $y+k$ for R, without any input back from R. With no correction or other key, exact U forces constant $k$, while exact H requires distinct $k$. This is the offset-restricted zero-agreement control above. Both comparisons change the wiring. Neither establishes a physical restriction on arbitrary reciprocal networks.

## 5. Where the physical claim ends

### Interventions, vacancy and use

The two influences are testable in the specified update. Holding the arriving $y$ fixed, varying the residual changes the mixed carrier before the gate. At fixed old preparation, varying the new input changes R at the deadline, by a permutation. In the shear witness even after offset, varying the old first coordinate at fixed $s$ can change the second component delivered. With $s=0$, use $a=0$ and $a=1$. This is a reachable comparison of old sources. To isolate the R input of the mixer at fixed $x$, vary the preselected shift entry with the offset entry fixed. The other operand remains $y$. Conversely the original H value transferred into R travels to L. Changing that copy with $k,u$ and the carrier fixed leaves the last R word unchanged. To vary the displaced H copy on supported starts of a single program choose constant $k,u,b,e$ and vary $x$. To fix H and vary the competing residual one needs the indicated change of program. Such a comparison between programs is not an input intervention on one fixed program. These interventions separate physical influence on the path from a claim about any later actuator.

An equal inscription supplied on a different prepared line with the original source diverted gives the same state from the first cut onward. It would require the second line, source and diversion, or simply replacing the first source. No equality of extra hardware cost follows. With the original contact timing and a fixed surrogate symbol independent of $x$, the subsequent apparatus has no $x$ dependence. Keeping every old-dependent operand unchanged while removing every local distinction of $x$ is impossible at the two injecting first writes. In a supplied-information test, replaying the old operand gives precisely the same later restriction. The restriction is attributable to what happens to that operand and where it goes. Acquisition as such has not been shown necessary.

On an armed empty old port, skipping the two source additions leaves the same ready H and R as the occupied zero code in the full-alphabet instances. All subsequent operations then follow that occupied history. On an empty late port skip the addition to L. The whole trajectory equals the occupied $y=0$ trajectory because L was zero. Both vacancies together give the double-zero history. The total readers of the witnesses still report a symbol at every requested cut, so the corresponding false-write rates on these vacancies are one. There is no silence signal, downstream actuator or clearing test passed. For a proper subalphabet omitting zero, the first blank can be a distinguishable spare state. Off-support controls must be fixed and the cost of this spare state included. A paid validity path or changed alphabet requires a new contact analysis. The occupied theorem supplies no such path. Replaying the entire schedule from its final state would also start with changed cells. It is outside the preparation, and this service includes no reset event after the deadline.

| Question | What the model licenses |
|---|---|
| Does information exist? | The old source can persist and its displaced copy is on L. Distinct complete histories can have identical local views. |
| Can it reach the required port? | At transfer R contains the old copy. At the deadline only the charged key and returned word are present. A lag or another line can change the answer. |
| Was it acquired? | In the same prepared apparatus both old inscriptions vary with a fresh source, following a constant exposed prefix. A successful second inscription is assessed after independent late entry. Guessing a correct answer on one pair is weaker. |
| Was it retained? | H must have one consistent local read at every required cut. R has no duty to keep the old value. The H witness maintains the whole archive window. |
| Was it delivered and used? | Delivery to the local cell is in the forward sequence. Total decoding is a mathematical ability. Neither instructions issued by a physical reader, work on a load nor a subsequent cycle with regenerated blanks is demonstrated. |

A real test needs an instrument that records the full sequence on the same attempts, or independently justified nondisturbing access. Sampling H and R destructively on separate ensembles loses the joint table. If the monitor stores earlier results or changes the update, include it in the ports and rerun the access argument before applying an exclusion. A test of utilization must hold the delivered competing inputs fixed and change the record on reachable starts, then hold the record fixed and change each competing route. Inspect the earliest action, reread, clearance and readiness after every outcome. These requirements are open here.

### Classification and limits

* **Derived within the supplied model.** For the fixed controller library the forward maps, prefixes, reachable archive and receiver views, threshold and integer guarantees follow from the contacts. The paid operations achieve individual witnesses and the enabling constructions. The derivative test is made on the gate without selecting successful trials. No conditioning on a desired incompatibility occurs.
* **Additional premises.** The first unsupported step is supplying a ready apparatus, phase and gate program. The late producer, causal isolation, fixed order, no hidden prior slot or live controller address, reliable transmission and the specified permutation gates are also apparatus hypotheses. Uniform product weights set the numerical scale. They are supplied, with the support and perturbation qualifications above. These conditions are independently specifiable and testable by inspecting paths, varying sources and calibrating isolated gates. No empirical support or necessity in OI is claimed. Under §A.47.6 these are extra hypotheses of the example. No derivation from the OI foundations is claimed for the hardware, and no new standing premise is adopted.
* **Unresolved.** Independent physical selection of those conditions, the price of synchronization and power, repeated supply of clean helper states, calibration of a monitor, autonomous renewal, and the physical origin of the input law remain open. Physical measurement sourcing remains NOT PASSED. P-C remains unresolved.
* **Incompatible with the foundations.** No such finding. A pair of duties can conflict in a machine without violating the foundations.

A finite *reachable interface* is sufficient. One can append an infinite exterior with identical incoming traces or erase information there irreversibly. The forward bounds remain. Reversibility supplies convenient constructions, while the proof never gives a reader a global inverse. An irreversible local reset of R before the old transfer is already covered by the outer residual bound if it has no extra output route. Resetting or saving a copy using a new port, changing the exchange or recoding the incoming signal with an old-dependent arbitrary map changes the envelope. A nonpermuting response can merge demands even for one old start. Then the inverse-index argument fails, while the general exact test still applies. No microscopic linearity is required.

| Generality | Finding |
|---|---|
| L1 | One fully specified program attains the sharp 54/81 with perfect archive. |
| L2 | All programs on that nine-symbol apparatus obey the bound, including programs that discard some archive successes. |
| L3 | The helper threshold and bounds apply across the stated sizes and all realizations whose timely contact and access description is proved. Varying bank size changes compatibility. An unrestricted geometry theorem remains open. |
| L4 | Conditional on the same proven interface, the shear family gives a uniform gap across laws, and the entire permutation family has a gate-dependent threshold. For fixed $q$ and independently varied gates these are memberwise results. No single controller is required to work for every law. A theorem about arbitrary microscopic OI laws would need an independent derivation of membership. |
| L5 | No incompatibility follows here from observational incompleteness alone. |

### What changes the next research decision

For a specified nonempty class, separate feasibility plus an outer capacity strictly below $N$ in each member excludes exact J there. A common positive lower bound on $\Delta$ and an upper bound below one on $c$ suffice for a uniform gap. Neither is asserted necessary. This law-by-law comparison lets the controller depend on the installed law before the experiment. The two-point control explains why the second question matters. A single working bypass refutes an exclusion for any enlarged family containing it. The sharp instance is attainable within the supplied family. No mapping of the earlier fourteen-site geometry into this class is presumed.

The earlier comparisons are the [two permanent readers](../autonomous-readers-914/RESULT.md), [one write before a later choice](../successive-capabilities-914/RESULT.md) and [installed archive](../archive-second-write-914/RESULT.md). One shows why a later return cannot be counted as a timely hit. The second motivates stopping at ordinary matching if the mappings are merely supplied. The third motivates following both displaced copies and real return paths. Their numerical findings are not lemmas. Fixed-support decoding with side information is classical, as in the single-use comparison on page 3 of [Cubitt et al.](https://arxiv.org/abs/1310.7120). The agreement proof uses elementary ideas of [Johnson bounds](https://www.cs.cmu.edu/~venkatg/teaching/codingtheory/notes/notes4.pdf). [Bennett's reversible construction](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html) makes the retained output and available reverse steps explicit. No priority claim is made for those techniques. The physically informative step is the joint constraint on old words and correction classes imposed by an installed sequence of contacts.

A more general measurement principle would need to derive a compulsory contact or equivalent trade from independently priced travel, storage, actuation and preparation requirements across **all** allowed schedules. The smallest useful challenge is whether a system that supports the two writes and a readable archive can also save the short-lived transfer value or schedule the early exchange under those same physical costs. If yes, this mechanism does not explain an unavoidable loss there. Merely adding more examples with the same forbidden route would leave that question untouched.

These are compatible classical histories with a single positive distribution over labels, programs and trajectories. A commuting record model can implement ordinary distinguishable labels. Quantum joint measurability involves a common parent for marginals on the same preparations, and sequential tests also constrain the outgoing state. The two independent classical demands do not supply those tests. A comparison would require specified common input states, settings, accessible histories, equivalences, budgets and an admissible family of instruments. An excess over the bound would first challenge the physical access and calibration model, with sampling and readout errors independently controlled.

The [common coherent representation problem](../successive-returns-914/RESULT.md) stays separate. Even after a register is uncomputed a surviving archive or environmental mark may still distinguish the paths. In a supplied pure two-path quantum benchmark the unsorted cross term is $2\,\mathrm{Re}(a^* b\langle R_1|R_2\rangle)$ for complete record states. Sorting later reports need not change unsorted frequencies. No law of coherent addition, multiplication through successive interactions, summation over complete intermediate states, relative action phase, Born selection or transition from interference to classical addition is derived. The full operational qubit, a physically selected quantum regime, structural properness and observable departures all remain open.
