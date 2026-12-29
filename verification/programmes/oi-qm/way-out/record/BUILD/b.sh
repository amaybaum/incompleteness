for es in 0.01 0.03 0.06 0.08; do for n in 2 3; do N=$([ $n = 2 ] && echo 12000 || echo 1200)
 o=$(./reg $n 1 0.003 $es 0 $N 5); echo "$o"; d=$(echo "$o"|sed 's/.*wrong word \([0-9.]*\),.*/\1/'); ./reg $n 2 0.003 $d 0 $N 6; done; done
echo WRONG TICKS; for n in 2 3; do N=$([ $n = 2 ] && echo 12000 || echo 1200); ./reg $n 1 0.003 0 0.03 $N 7; done
echo CONTROL no correction; for n in 2 3; do ./reg $n 3 0.003 0.0001 0 $([ $n = 2 ] && echo 12000 || echo 600) 8; done
echo CONTROL far above; for n in 2 3; do ./reg $n 1 0.05 0.03 0 $([ $n = 2 ] && echo 1200 || echo 200) 9; done
