"""Apply the read search only after the blank has been independently prepared."""
from blank import stationary, prepare, plans
from expand import two
from axial import solve


if __name__=='__main__':
    h=stationary()
    for t,options in [(33,plans(h,33)),(41,two(h,41))]:
        for i,plan in enumerate(options[:4]):
            print('trial',t,i)
            b=prepare(h,t,plan)
            result=solve(b,t)
            if result is not None:
                print('blank',plan)
                break
