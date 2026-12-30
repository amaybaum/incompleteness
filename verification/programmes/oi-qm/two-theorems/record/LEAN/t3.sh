python3 - <<'E'
t=open('new2.txt').read(); i=t.index("\ntheorem pick1")
E
python3 -c "
s=open('new_s.txt').read(); i=s.index('/-- one cell: nothing, X and P go'); print(s[:i])" > new_h.txt
cat dev_s.txt new_h.txt new3.txt > T3.lean; echo "end Classify
#print axioms Classify.good_of_cells" >> T3.lean
../run.sh LEAN 20 lean T3.lean > T3.out; grep -A22 -E "error|cpu|axioms" T3.out | cut -c1-300 | head -${1:-120}; date -u
