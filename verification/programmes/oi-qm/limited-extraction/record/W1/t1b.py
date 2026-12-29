import re
src=open('t1.py').read()
src=src.replace("img.add(hash(q.st()))","img.add(repr((q.x,q.y,q.H,sorted(q.b))))").replace("if n%4==0:","if True:").replace("(every 4th)","(all)")
src=src.split("run(None,3,1)")[0]
exec(src)
run(None,2,1)
run('conflict',2,0); run('deg',2,0); run('heat',1,1)
