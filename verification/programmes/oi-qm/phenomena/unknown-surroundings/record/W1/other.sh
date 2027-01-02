# other backgrounds: flat, diag (every cell needs two wrong neighbours), 8x8 (two signal lines in 64 columns)
r(){ echo "## $*"; nice -n 5 timeout 55 ./sim "$@" ; }
for s in 1 2; do for d in 0.001 0.003 0.005 0.007; do r flat indep $d 20000 32 40960 $s 3 -; done; done
for d in 0.01 0.014 0.02; do r flat indep $d 2000 64 4224 1 1.4 -; done
for s in 1 2; do for d in 0.001 0.003 0.005 0.007; do r diag indep $d 20000 32 40960 $s 3 -; done; done
for d in 0.01 0.014 0.02; do r diag indep $d 2000 64 4224 1 1.4 -; done
