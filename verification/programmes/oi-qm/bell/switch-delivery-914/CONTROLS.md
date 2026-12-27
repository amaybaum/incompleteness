# Control checkpoint

**PASS for the registered controls only.** [Admission](ADMISSION.md) · [exact tests and serialization](REGISTER.md) · [measurements](controls.json) · [traces](control-traces.tsv).

**Goal link (§A.47).** For #914 and #1958, can these checks detect when the wrong input supplied an apparent response? The controls must separate a changed address from its effect and a joint record from either single report.

## Causal and timing checks

The six contact histories T and H start at 3 and end at 11. The following values describe site 14 reading at 3. The alternative index test evaluates just that stored update.

| (current 16, current 15) | Actual site read | Returned value and next current | Both after changing the index |
|---|---:|---|---|
| (0,0) | 16 | (0,0) | (0,0) |
| (0,1) | 15 | (1,1) | (0,0) |
| (1,0) | 16 | (1,1) | (0,0) |
| (1,1) | 15 | (1,1) | (1,1) |

Repeating the actual index preserves each row. T00 versus T10 gives eight far reads with identical lag and left inputs and zero near selectors. Bob's pairs agree through 10 and differ as (0,0) against (0,1) at 11. Setting lag 40 to 1 in both starts leaves all eight contact rows and Bob's pairs unchanged.

All four G histories from 4 through 11 screen each opposite edit with the local edit fixed. In seven updates even the full predecessor set cannot cover distance 16. Both directions have unchanged opposite pairs and no connecting path.

In B0 versus B1 the command is a lag at 0 on cut 0, giving a current at 1. The changed front reaches each i from 0 to 17 at i+1 through the actual left operands after that first subtraction. At site 16 the reference arrival bound from the initial field is 16. From the first current it is 17. The read of 15 at 16 and the write at 16 at tick 17 are each at equality from that current, so neither qualifies as early. Both blank and changed histories extend to 18.

## Synthetic checks

Dependence on S alone, N alone, either sufficient and neither active are correctly distinguished. The two fair-bit pair laws on equal versus opposite bits coincide on both individual entries and have disjoint joint support. Comparing a pair law with itself gives equality. For 0,1 against 1,2 the parities balance and the full laws differ with shared value 1. These classify supplied records only.

## Evidence and resources

[ring.py](ring.py) and [controls.py](controls.py) use exact integer arithmetic. All 112 steps invert and all 8,960 read addresses and selected values pass the separate check. The trace rows store first and last ticks, the override sentinel 255, per-trace digest and packed fields. Take the initial lag then every current in order. Each hex digit gives two consecutive sites, earlier residue in the high two bits. Expand as specified in [REGISTER.md](REGISTER.md). Collection SHA-256 is `87e7901d3a5be193857ea33bf1da1e13fa273f972dbdb282b4b8fffca0efb2c0`.

One run in an empty output location with the two Python files, using Bash on Linux. The initial simple command and shell group ran as follows.

```bash
ulimit -v 524288 && { begin=$EPOCHREALTIME; taskset -c 0 python3 -s -B controls.py; status=$?; printf "begin %s end %s exit %d\n" "$begin" "$EPOCHREALTIME" "$status"; exit "$status"; }
```

Python 3.12.14, CPU 0, six-second internal alarm, peak resident 11,776 KiB and 18,593 output bytes. Exit 0. The shell measured 0.099384 seconds including startup (1797332246.304627 to 1797332246.404011). Internal elapsed was 0.017608116 seconds. No other scientific execution, retries or additional histories at this checkpoint. No result on the programmed cases yet.
