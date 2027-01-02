#!/bin/bash
# recompiles IC/Coin and LX's own files from clean copies, and CoinCheck.lean. Their dependencies are LX's compiled clean copies (sources compared here).
cd "$(dirname "$0")"; mkdir -p late; cp ../IC/Coin.lean ../LX/{Silent,Made,LinkD2,LinkF2,Examples,Model145}.lean CoinCheck.lean late/; cd late; L=$(cd ../../LX/tmp; pwd)
for p in E1/Limit EX/Time E1/Reach D2/Budget F2/Copies FX/ClosureFull; do cmp $L/$p.lean ../../$p.lean && echo "source unchanged: $p"; done
lean --root=. -o Coin.olean Coin.lean 2>&1; LEAN_PATH=$PWD lean CoinCheck.lean 2>&1
export EXTRA_LEAN_PATH=$PWD:$L/E1:$L/EX:$L/D2:$L/F2:$L/FX:$L/LF
for f in Silent Made LinkD2 LinkF2 Examples Model145; do echo "== $f"; lean --root=. -o $f.olean $f.lean 2>&1; done
