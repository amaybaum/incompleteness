# R1 · Focused recheck

**Goal link** · #2164, #1973 M1–M4. Does the corrected accounting survive correlated material, and how does it constrain what the receiver can do with two records?

**PASS** the corrected claims in §§1 and 5 and the paired obstruction in §2, with the scope below. Fresh AI critic's single follow-up. The original review was sealed before I read the correction packet.

| Object | SHA-256 |
|---|---|
| Original R1 MANIFEST.sha256 | `2448258d9c7a0687483090272e52129e26d9578b9458704482ba077c6e8bc088` |
| Original R1 REPORT.md | `87f6d775cf86454ea5d4b384a7cf25b133784ea66fd3a89a0e3e12c61cbad750` |
| Correction packet scope.sha256 | `dfe49aaef8bbbfc95da4e3221d2a4c4ab6720fc036e1d55d5a952d810a3faff1` |

In the recheck extraction, `sha256sum scope.sha256` matched and `sha256sum -c --quiet scope.sha256` exited zero. I inspected the proof sources and supplied inventories. No second compilation or full replay here.

## §1 · Information balance

Source agreement on actual positive-mass starts suffices. Choose a common origin from those starts. The two lists of exterior differences span their respective marginal hull directions. Global pairing invariance and passive source pairing cancel the source blocks, giving equal Gram matrices. A basis sublist witnesses rank at least the restricted rank, and expansion through it supplies the opposite inequality. Hence the c values agree. Conditional injectivity for fixed source gives equal conditional entropy. Subtracting marginal entropies proves the displayed balance with the indicated sign. Prior information can make the new gain smaller, zero or negative. The conditional peak and Shannon bounds follow even if the product of the marginal supports would fail transparency. The conditional peak takes its maximum over supported source values.

In Correlation.lean, exportGram takes two symmetric matrices and source agreement on the selected generators in **both** slots. The proof splits the full XOR form, identifies the source folds on its list, invokes conservation for the full and passive evolutions and cancels equal source pairing bits. No independence of launch generators is smuggled into this implication. The application needs the actual partition, generator choices and proof of source agreement. Rank, arbitrary affine-map generalization and information identities remain paper proofs. The Paid application now correctly fixes the nuisance and decoder seed before choosing representatives within the fibre.

Read “unpaired” in the uniform affine case specified immediately before it. For arbitrary priors the no-gain premise on independent equipment is b = 0. A biased random q with p fixed still has k = 0 on its hull and can transmit information via the masked copy in the original review. Keeping “uniform affine” attached to that sentence would make this boundary explicit.

## §2 · Pair toggle

The counting proof needs equal weights within each pair. Above half forces a double success for each request. Across those two pairs the second request has a success opposite to the first pair's common label. Its witness must be zero twice on the first pair and one exactly once on the second. That contradicts the witness's common directional change. Pairs.obstruction uses the same shift in the physical state on both lists and a grading-label flip only on the second. Graph.Rails.Evidence requires exclusion across their union. Effect precludes reading the grading label. Equal-multiplicity lists and the real-weight paper argument are sound. This is an outer bound for exclusive effects. Changing the physical shift, filtering away partners or granting a separate decision rule can evade the hypothesis.

## §5 · Twins, slots and returning influences

The independent uniform common-state qualifier fixes my original objection. The all-four-equal countercontrol has rank cost two as stated.

I challenged the single-sensor assertion because I first omitted the direct edge from 0 to y at tick one. A symbolic test failed my expectation that oy's previous slot at 3 was zero. The edge gives y(1) = X, so oy(2) = X. With m = 1, oy(3) = Y + j + 1. I withdrew the objection after checking all four k,m settings. The original 54-site layout suffices. The outsider must choose the slot. This does not supply an internal selection mechanism.

On the 77-site installation the extra B entrance currents at the first A entrance cancel at tick 6. The three specified readings at ticks 6 and 7 then isolate q₈(6). A single p₇ launch difference changes it, preserving X,Y. For calibrated independent material at the old cut, equality of full exterior laws given these launches follows from two visible labels exhausting the paired budget. Access through the later coupling is a new test.

A minimal reproducible control for both observations uses symbolic XOR columns for X, Y, q₁₁, j and a constant. Equal return pairs have been cancelled. Here qm and qp label the two matched query and bias paths only through their tick-two values.

~~~sh
timeout 20 python3 -IB - <<'PY'
X,Y,f,j,one=1,2,4,8,16
for k in (0,1):
    for m in (0,1):
        y1=X
        y2=(Y^f)^f
        qm,qp=j,m*one
        previous=y1
        current=y2^qm^qp
        assert previous==X and (current==(Y^j^one))==(m==1)
q,p=[0]*12,[int(i==7) for i in range(12)]
for t in range(6):
    q,p=[q[i-1]^q[(i+1)%12]^p[i] for i in range(12)],q
assert q[8]==1
PY
~~~

Rechecked 1 January 2027, 15:01:58–15:04 UTC. The broader exploratory stencil calculation took 0.020 s for the failed expectation, 0.023 s for diagnosis and 0.029 s for the corrected control. Allow one additional CPU second for readings, checksum and the short verification. High confidence within these mathematical assumptions. No verdict on unrelated corrections or fabrication.
