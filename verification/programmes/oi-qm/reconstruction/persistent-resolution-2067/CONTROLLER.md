# Can an observer generate and renew the references?

**WIP under #2076.** Yes in a finite-alphabet tape model at a specified
interface. It needs isolation of preparation timing, arbitrarily much
finite tape and time, and a processor able to couple to the data.
The construction below does not establish that the proposed microscopic
OI dynamics implements this processor.

## A closed schedule for dyadic controls

Use the [stored triple](MODEL.md#a-discrete-alternative-with-exact-inverses-on-complete-records)
and the [prefix reader](PREFIX.md). Let $H=\mathbb Z[1/2]$. The data tracks
hold a sign $\sigma$, signed integer $A$ and binary tape $E$. An initial
fair background supplies $E$ and the sign. Write $Z=\sigma(A+E)$.
A separate controller starts in a fixed state with blank counter, program,
scratch and pointer tracks. These are internal tracks of one machine.
The rules below require no real-valued dial.

1. Enumerate stages $n=1,2,\ldots$ with a binary counter. In stage $n$
   enumerate all words of at most $n$ letters from reflection and
   translations $T_{j,r}$ with $|j|\le n$ and $0\le r\le n$.
   Pair each word with every terminal threshold $d/2^l$ with
   $|d|\le n$ and $0\le l\le n$. Include the empty word.
2. For a translation add $\sigma j$ to
   $2^r A+\lfloor2^r E\rfloor$. Split by Euclidean division into a new
   signed integer and $r$ bits. Leave the remaining tape intact.
   This gives $Z\mapsto Z+j/2^r$. Negating $\sigma$ realizes reflection.
3. After the word, compute the threshold bit, copy it to the pointer,
   and reverse the comparison. Almost surely the first $l$ fraction bits
   and the integer suffice. With negative orientation and an exact grid
   equality in the truncated value, the residual fraction is positive
   almost surely. No equality test of an infinite tail is needed.
4. Read the word backwards, negating each translation and repeating
   each reflection. Regenerate the next program from the counters.
   A reported answer may be read at its marked stage. For a reusable
   pointer, optionally copy the answer out to a fresh location, then
   uncompute the pointer before reversing the word. Count retained
   answers as records.

The loops can be implemented by a fixed finite control using ordinary
head moves, delimiter scans, comparisons, increments and carries in
binary. At a given stage the letter alphabet has
$1+(2n+1)(n+1)$ members. A word is a length and that many indices
in this alphabet, incremented like a counter. Every stage is finite
for every finite $A$ outside null endpoints. The countably many stages
still have a common probability-one set of valid samples. Up to any finite
stage only finitely many sites were visited. A word requiring a larger
denominator simply appears later. For example $T_{1,7}$ appears at stage
seven and recurs at every later stage. A bounded list of fixed dyadic
translations and reflection could never do this for all denominators.

This gives **reachability and recurrence**. Every specified finite word
and every prepended dyadic translation occurs at some marked stage.
One can choose a word from an existing finite internal goal register
by matching its code. A single deterministic initial state alone gives
one itinerary. It does not explain how a goal is freely chosen. There
is no uniform latency or storage bound. A deterministic closed controller
with finitely many total states and a program held entirely in those
states can supply only finitely many distinct program values.

A dyadic **setting** for the initial preparation can itself be generated
internally. On a separate fair tape use two successive runs of zeros
terminated by ones. Let the first length $k$ be the precision and the
second index the list $0,1,-1,2,-2,\ldots$ from zero for the integer
part. Read $k$ further fair bits for the fraction. Each dyadic has
positive probability and the choice is finite almost surely. The producer
serves bits on request, returning zeros past its private word. Conditional
on the chosen label, the independent sign and sample tape retain their
original laws. The producer's tape, length, timing and any index identifying
the chosen setting must be isolated at handoff. Only the ordered answers
enter preparation. This realizes the conditional family with an internal
random setting. A deterministic schedule publicly identifying the unknown
setting would make the discrimination problem trivial.

## Which records can be reused?

At a cycle boundary the designation of the next program is independent
of the incoming sample. The arithmetic is a permutation of the data,
and reversing a word restores the **same** triple pointwise. Scratch
can be cleared by recording elementary steps, copying their finite
result, and undoing the steps. For an in-place bijection use the inverse
calculation on the new value to clear the old value. Only the signed
integer, sign and a bounded fraction prefix are active in a given word.
A clean program can be regenerated from its index. These procedures
consume space and steps. The stage counter advances. A retained result,
elapsed time and the whole controller need not return to their initial
states. No assertion about the absence of physical dissipation follows.

Three comparisons distinguish the roles of these records.

* **Repeated experiments on the original sample.** The entire sweep,
  including post-handoff timing, scratch and old answers if observed,
  is a common channel from the original triple and independent tracks.
  It cannot increase TV. The supremum over empty-word dyadic thresholds
  alone is $\min(1,|x-y|)$. The answers are correlated observations
  of one draw. One must not count them as independent preparations.
* **A shifted sample replacing a fresh preparation.** Export the updated
  triple with clean work tracks and an independent, identically initialized
  continuation. The triple has exactly the fresh target law. All suffixes
  then agree, including repeated shifted tests. For the individually
  indexed word-and-threshold questions in the sweep, prepending a
  translation gives another index. A complete trace
  of the sweep is a different output. Its earlier answers are not
  automatically part of a fresh replacement state.
* **An old answer retained at replacement.** At $x=0$ copy the bit
  $Z<0$, then translate by one. The retained bit is one half the time.
  The same bit taken on a fresh preparation at one is always zero.
  If timing, counters, cached comparisons or records survive, agreement
  of their joint laws must be checked. Independence of the program
  **before** use alone gives no guarantee about its workspace afterwards.

On a known range $|x|\le B$ and a fixed word, an integer width covering
$B+1+\sum |j|2^{-r}$ suffices. Fixed scans of that width and the largest
required fraction prefix allow padding of each operation to a common
schedule for that range. At unbounded range this padding argument gives
no fixed deadline. More fundamentally, public **preparation** deadlines
can invalidate the symmetry for unknown precision even with faultless
later control, by the [deadline theorem](PREFIX.md#visible-deadlines-obstruct-exact-shifts).

## What can still be nonlinear?

**One bit of comparison history.** In the attaining comparison reader
retain $B=\mathbf 1_{\{N>1\}}$. From the triple and $B$ compute
$b=\lfloor 2\{Z\}\rfloor\ \mathbin{\mathrm{XOR}}\ B$. The
[timing calculation](PREFIX.md#an-explicit-timing-leak-and-how-far-padding-helps)
gives $b=\lfloor2\{x\}\rfloor$ almost surely. Apply the integer shift $b$,
keeping the flag. Its label action is

$$
 F(x)=x+\lfloor 2\{x\}\rfloor,\qquad
 F^{-1}(x)=x-\lfloor 2\{x\}\rfloor .
$$

The update preserves $E$, the first fractional bit, and the original
comparison history of fractional digits. For each fixed setting the
resulting triple and flag have the fresh target law. The inverse uses
the same flag. This fixes zero yet $F(1)=1$ and $2F(1/2)=3$.
Large separations remain visible via $Z$. Exact dyadic substitution
fails at this interface, as witnessed by the quarter turn. Arbitrarily
close settings on opposite sides of $1/2$ have gap one.

**The whole input word.** On $H$, expose the finite canonical signed
dyadic name, including its end. The detector can recognize any particular
name, so $D=1$ for distinct labels. Integer arithmetic on these words
implements all dyadic translations, and the permutation swapping one
and two while fixing the other labels is a reversible nonlinear control.
This is already a finite modification of a common blank tape. If the
triple is also wanted, translate it by the difference of the new and old
names during the update. The extra name breaks prefix replay. Timing or
auxiliary information available as part of a genuine terminating prefix
record cannot produce such a counterexample while preserving all exact
shifts and visibility.
