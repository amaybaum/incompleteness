import re
def rd(f):
    s = open(f).read(); return re.search(r'TREE (.*)', s).group(1), re.search(r'LAWS (.*)', s).group(1)
head = open('Signed.tmpl').read()
for i, f in (('1', 'c1.txt'), ('2', 'c2.txt'), ('3', 'c3.txt')):
    t, l = rd(f); head = head.replace('@TREE' + i, t).replace('@LAWS' + i, l)
open('Signed.lean', 'w').write(head)
