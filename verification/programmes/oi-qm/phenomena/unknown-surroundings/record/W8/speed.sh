#!/bin/sh
# speed of a flat front between z = 50 and the end, three seeds each
for r in 0.004 0.002 0.001 0.0005 0.00025 0.000125; do for sd in 1 2 3; do
./front 256 256 256 $r 5000 $sd 1 16 50 | awk -v r=$r '{if($4>=50&&!a){a=$2;za=$4} if($4<=200){b=$2;zb=$4}} END{v=(zb-za)/(b-a);printf "rho %s speed %.4f  speed/sqrt(rho) %.2f  (z %d..%d, t %d..%d)\n",r,v,v/sqrt(r),za,zb,a,b}'
done; done
