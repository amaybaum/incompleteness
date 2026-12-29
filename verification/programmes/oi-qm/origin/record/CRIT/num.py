import math
for m in(40,196+40):
    e=7;s=4;b=1;T=10**6;r=7
    k=next(k for k in range(60) if 2**k*(2*m+2*k+2*e)>=s*b*T)
    E=2*m+2*k+2*e;N=(2*k+1)*E;calc=s*k*E;u=(r-1)*(N+calc);G=N+calc
    print(f"m={m}: k={k} E={E} bits N={N} cells={r*N} work per tick={calc} u={u} F={u*T:.2e} F/N={u*T/N:.1e} F/cells={u*T/(r*N):.1e} T*lam(G=1e4)={T*1e4*1e-12:.3f} T*lam(G={G})={T*G*1e-12:.3f} eps={2**-e:.4f}")
x=math.log(1e4*1e6*2**7)/math.log(1000);print('log(GT2^e)/log(1/Cp) =',round(x,2),'-> s',round(x,2),', r',round(2*x-1,2))
