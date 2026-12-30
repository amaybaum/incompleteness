python3 - <<'E'
n4=open('new4.txt').read()
i=n4.index("  classify (premises"); 
st=n4[:i]+"  sorry\n"+n4[i+len("  classify (premises R u (good_of_cells h) u')"):]
n3=open('new3.txt').read(); i=n3.index("theorem pr_act"); 
open('T4.lean','w').write(open('dev_s.txt').read()+open('new_h.txt').read()+n3[:i]+st+"end Classify\n#print axioms Classify.exactly_two\n#print axioms Classify.turn_tied\n")
E
../run.sh LEAN 20 lean T4.lean > T4.out; grep -A22 -E "error|cpu|axioms" T4.out | cut -c1-300 | grep -v ms | head -${1:-90}; date -u
