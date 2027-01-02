#!/usr/bin/env bash
set -eo pipefail
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
for p in scalar certified autonomous variants timing continuation scores margin packet \
    blank expand tests explore local material focus emit two minimal delivery \
    detector gate action sparse axial joint assay common
do
    out="$p"
    if [ "$p" = explore ]; then out=profiles; fi
    python3 -B "$p.py" | cmp - "$out.txt"
done
for module in PulseGate PulseLimit PulseLeak
do
    "${LEAN:-lean}" -j1 "$module.lean"
done | cmp - AXIOMS.txt
