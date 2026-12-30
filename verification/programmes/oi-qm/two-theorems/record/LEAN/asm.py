c=open('../../N16/LEAN/Classify.lean').read()
i=c.index("/-! # All linear contacts with give and take")
b=open('TheoremB.lean').read(); body=b[b.index("/-! # Theorem B"):b.index("\n/-! # The flips and")]
open('TheoremB.lean','w').write(c[:i]+body+''.join(open(f).read() for f in('new.txt','new2.txt','new3.txt','new4.txt'))+"end Classify\n"+''.join(f"#print axioms Classify.{x}\n" for x in('inPart','sixteen','flips','good_of_cells','law','exactly_two','turn_tied')))
