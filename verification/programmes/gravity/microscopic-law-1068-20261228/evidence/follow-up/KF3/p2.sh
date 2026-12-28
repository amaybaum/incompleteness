for s in 11 12 13 14 15 16; do ./k3 32 1 25 700 4 1e-4 $s u1.$s m32a >/dev/null; done; echo T=1; python3 tw.py m32a 32 4 700 u1.*
for s in 11 12 13 14; do ./k3 32 0.5 25 2000 4 1e-4 $s u.5.$s m32a; done; echo T=.5; python3 tw.py m32a 32 4 2000 u.5.*
for s in 11 12 13; do ./k3 32 0.25 25 3500 4 1e-4 $s u.25.$s m32a; done; echo T=.25; python3 tw.py m32a 32 4 3500 u.25.*
for s in 11 12; do ./k3 32 0.125 25 7000 8 1e-4 $s u.125.$s m32a; done; echo T=.125; python3 tw.py m32a 32 8 7000 u.125.*
