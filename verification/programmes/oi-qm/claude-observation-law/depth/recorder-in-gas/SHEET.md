# depth/SHEET (I3), node rule d=2, written before any run of this step. Budget 100 s.
Paper result proved first (to be written out in REPORT.md): in a gas with law exp(-beta a^2) the information about ALL carriers ever left outside
them, if they leave unchanged, is <= D(prepared device | gas), whatever the number of carriers. In vacuum: exact reset + unchanged carrier = no trace.
Every carrier check is made by the program: value and slot equal to the free flight.
D1 bit test, ring m=2, source 20 cells away, read at 28: vacuum 0/1, carrier unchanged. Gas .001: gone .106/.974, carrier unchanged .96. Gas .01: .674/.915, .66. Band .06.
D2 causal use, m=2, k.py layouts: some layouts have B decided by the record AND command unit finally unchanged. Report also how many layouts depend on
   the command WITHOUT A (honest count, no selection).
D3 six-unit reader: both signs unchanged, ends differ (vacuum); a second carrier 40 ticks later is not recorded (single use).
D4 sound travels in the same gases: n=.02 wavelength 1024, n=.005 wavelength 4096: speed .707 within 5 %, more than half of the amplitude left after one period.
D5 service: M rings (m=2) on a diagonal, ring k serves carrier k at time 10k+10, each carrier present with probability 1/2, injected 4 cells before (favourable).
   Correct = ring there at contact+4 iff no carrier, and a present carrier is unchanged 8 cells after contact. Count correct uses before the first failure (max M).
   Prediction: mean = sum_k prod_{j<=k} P_j, P_k=.5 exp(-4n(10k+14))+.5 exp(-18n). M=1,2,4,8,16: n=.005: .83,1.47,2.23,2.63,2.67 ; n=.02: .51,.73,.84,.86,.86.
   Grows, then levels off. Band .25 absolute. Perfect vacuum device: M.
   Controls, M=16: no device, relay only (same numbers by construction: carrier alone, nothing stays) and scrambled rings (same units, random slots):
   p/(1-p) with p=.5 exp(-18n): .84 (n=.005), .54 (n=.02).
D6 redundancy: R=1,2,4,8 rings on the same row, spacing 6, gas n=.005, no carrier: time until none is left. Independent: 50*H_R = 50,75,104,136.
   Prediction: it does NOT grow (debris runs along the row): below 60 for R=8.
D7 resupply in vacuum: ring + clearing unit + inverse debris packet rebuild the ring; at least 2 uses in a row by one place with packets sent in on schedule.
   Without packets: one use. Supply counted in energy.
Failure criterion for "a device whose service life grows with size": the curve in D5 or D6 keeps growing at the largest sizes by more than 25 % per doubling in BOTH gases.
Void if vacuum control of D5 is not exactly M or no-device control is off its value by more than 25 %.
