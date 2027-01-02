from emit import scan

for pair in [(-17,-19),(-17,-15),(-16,-18),(-17,-18),(-16,-17)]:
    _,winners,_=scan(pair,range(-14,-21,-1),range(-2,3),-8)
    if winners:
        break
