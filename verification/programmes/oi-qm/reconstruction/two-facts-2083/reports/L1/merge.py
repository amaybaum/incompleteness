p='lib/OIBridge/CellsHelper.lean'
s=open(p).read(); b=open('L1/body.txt').read()
end="end returns\nend Law\nend World\nend OIBridge.Cells\n"
assert s.endswith(end)
s=s[:-len(end)]+"end returns\n"+b+"""end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Law.pack
#print axioms OIBridge.Cells.World.corrected
#print axioms OIBridge.Cells.World.word
"""
s=s.replace("""`Law.pack`: then the three-cell law is an ordinary contact with a record and a blank start. -/""","""`Law.pack`: then the three-cell law is an ordinary contact with a record and a blank start.
`corrected`: a record can be made to do nothing at all when the cell is in `a`.
`word`: the word of five contacts, with powers and limits. -/""")
open(p,'w').write(s)
