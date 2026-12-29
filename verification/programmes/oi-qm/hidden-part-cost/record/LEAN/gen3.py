s=open('LimitFromSignals.lean').read()
s=s[:s.index('\n#print axioms')]
s=s.replace("import Mathlib.Data.Real.Basic\n","import Mathlib.Data.Real.Basic\nimport Mathlib.Logic.Equiv.Basic\n",1)
s=s.replace("/-! # A limit from","/-! PART 1 is LimitFromSignals.lean, word for word; PART 2 (new) is `CopyUndo` below. -/\n\n/-! # A limit from",1)
open('CopyUndo.lean','w').write(s+open('Copy.part').read())
