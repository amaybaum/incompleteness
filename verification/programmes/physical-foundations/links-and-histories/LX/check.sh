#!/bin/bash
# LX: recompile the audited files from clean copies, then my own files. About 290 s of CPU.
cd "$(dirname "$0")"
./recompile.sh ml:LF/{Tab,Gone,Mask,Steps,Filter,Main,Model,Sign,Exact,AuditStarts} core:LF/AuditFair ml:E1/Limit ml:EX/Time ml:E1/Reach core:E1/Products core:JT/Ceiling \
  core:D1/Patterns ml:D1/{Steps,Full,Rigid} ml:F2/{Copies,Closure} ml:F1/{Bridge,Chain,Tie} core:E2/Log ml:D2/{Crowd,Ceiling,Budget} \
  ml:FX/{ClosureFull,General} ml:DX/Note ml:UN/{Carry,Join,Look}
for f in Silent Made LinkD2 LinkTie LinkF2 Examples Model145 ExampleD2 JoinSeen; do ./own.sh $f; done
# part 3: D1's bridge
./recompile.sh ml:D1/{Bridge,BridgeNote} core:D1/Loop
for f in BridgeFree BridgeLossy; do FIRST=D1 ./own.sh $f; done
python3 loop_check.py
