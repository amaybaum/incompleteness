./k3c 32 .125 20 60 1 1e-4 5 c1 ma 0.05; python3 tw.py ma 32 1 40 c1
for q in 1024 8192 65536; do ./dem $q .25 8 150 0.1|tail -2; done
./dem 65536 .25 8 200
./k3 32 1 40 24000 4 0 9 eq1 me; python3 eq.py
