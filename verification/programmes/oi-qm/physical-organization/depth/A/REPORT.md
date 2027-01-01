# Recovering repeated launches from both error bits

DFS A, 2027-01-01. Lean 4.33.0 with Std. The shared inputs in `admin/dfs.sha256` verified before starting. Its SHA256 was `e18a649278205ba578431197788651a14ea045bb7305340b9d9dac046933c02e`.

## What was checked

`Bridge.lean` imports the frozen `Family.lean` and `Spectrum.lean` unchanged. A schedule is a chronological list of pairs of a `Formation.Machine` and the actual Boolean request. It may use a different machine at each step. Each acquisition is injective for each fixed datum, and each continuation is injective for each fixed request. The continuation only receives the actual acquired state and request. That state must include any data still available to the device, all original stock needed for the argument, and all relevant waste. This hypothesis excludes a later external replay of the datum. No passivity, binary graph, or rounded-law premise is needed here.

* `OrgBridge.run` computes the actual final stock together with two completed Boolean prediction errors per trial, ordered X then Y. Both predictions use the same actual acquired state for that trial. Only the actual request advances the state. `shape` proves length 2n and bounds their Hamming weight by the number of physical counterfactual misses. The padded branches have no role for starts of the required length.
* `OrgBridge.recover` proves that `undo` is a left inverse on every matched schedule and input list, including the empty schedule. First invert the suffix. Invert the current step's actual continuation to find the acquired state. Its two guesses and the two XOR errors recover the actual pair. Invert the corresponding acquisition. These are mathematical preimages using classical choice. No executable inverse or physical recovery operation is assumed.
* `OrgBridge.weighted` invokes `OrgC.weighted` on distinct joint starts (stock, whole data history), with arbitrary natural weights. Any selected event whose final stocks lie in a list of N slots and whose completed errors lie in a list of P patterns has selected total weight at most

      b N P + Σ over all starts z of max(w(z)−b,0)

  for every natural b. Slots and patterns may have repetitions, which only loosen the upper bound. No independence is needed for this joint-start statement.
* `histories_length`, `histories_nd` and `mem_histories` verify an enumeration of exactly 4ⁿ data words, with no duplicates. `fresh` specializes the event theorem to their Cartesian product with distinct stocks each having weight w(s) per word. `allowed` takes the event to be membership in any given completed error-pattern list. Its threshold bound is

      b N P + 4ⁿ Σ over stocks s of max(w(s)−b,0).

  Divide by 4ⁿ Σ w(s) when positive to read this as an independent fair-input probability. The displayed integer bound is checked in Lean. Probability normalization and averaging over actual request words are external interpretations.
* `radius` counts each missing output as a miss. The event is at most h misses among both counterfactual predictions at all actual acquired states. The bound is the preceding formula with P=V(2n,h), using the recursion V(0,h)=V(m,0)=1 and V(m+1,h+1)=V(m,h+1)+V(m,h). `ball_covers` and `ball_length` prove sufficient coverage and list length by that recursion. This is the usual binary Hamming-ball volume. The closed binomial expression, averaging over requests and summing over radii to bound expected successes are outside the Lean statements.

## Boundaries

For the injection alone, an absent output is completed by the guess false. If one recorded only whether the actual symbols were wrong, an apparatus that always refuses and ignores the data would produce the same final stock and two reported misses for all data. A one-bit error for only the scheduled request also loses information, for instance when always predicting zero and varying the unrequested bit. These are reasons for distinguishing `allowed` from `radius`. The latter works for genuine misses because a completed guess can only remove errors. Its event concerns both decoders at each step. A bound for observed misses on the actual request alone does not follow by substituting that smaller count.

With external replay, a two-bit register can XOR a fresh pair into zero, predict both perfectly, then XOR the same outside pair back out. All input words would give identical final stock and zero errors. In that example the last map requires a second copy of the input outside the acquired state. The formal result does not establish the required common continuation for an arbitrary physical installation or for a reduced region after disposal.

## Reproduction

Run from this directory. Set A and C to the directories holding the frozen lead sources if the publication tree differs. SHA256 of `Family.lean` is `bcf181532a2944e571229443c82045c1b93fa59788bc9328e5bcff55ce6a97ad`. SHA256 of `Spectrum.lean` is `7f789f00db176054a8acd63cb2a97d4fbd2296727628e8bb3b34100c666f9dd6`.

    sha256sum -c SHA256SUMS
    A=../../shares/leads/A
    C=../../shares/leads/C
    out=$(mktemp -d)
    base64 -d SHA256SUMS.sig.b64 > "$out/sig"
    openssl pkeyutl -verify -pubin -inkey Signer.pem -rawin -in SHA256SUMS -sigfile "$out/sig"
    lean -R "$A" -o "$out/Family.olean" "$A/Family.lean" > "$out/check.log"
    lean -R "$C" -o "$out/Spectrum.olean" "$C/Spectrum.lean" >> "$out/check.log"
    LEAN_PATH="$out" lean Bridge.lean >> "$out/check.log"
    cmp "$out/check.log" try2.log

The detached signature uses a one-use Ed25519 key generated for this packet. Compare the manifest digest separately against the coordinator's receipt. The bundled public key by itself cannot authenticate an external identity.

`try2.log` and a fresh build `replay.log` match byte-for-byte. The printed lists use only propext, Classical.choice and Quot.sound or subsets. `Probe.lean.txt` and its identical archived copy `probe_snapshot.lean.txt` document unavailable API names in `probe.log`. `try1.lean.txt` and `try1.log` record an unsuccessful proof with a missing eta lemma and an induction hypothesis depending on an irrelevant premise. The failed build's placeholder axioms do not occur in the checked version. Child CPU total from `cost.log` including exploratory and failed runs and fresh replay was 14.695 seconds rounded up. Allowing two additional seconds for small checks, wrappers and signing gives a conservative 17 CPU seconds. No compiled files are included.
