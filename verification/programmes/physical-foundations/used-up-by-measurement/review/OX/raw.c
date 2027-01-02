// Opponent's own simulator of the rounded rule, two values, straight from the definition:
// X(t+2,r) = (floor((S+1)/3) - X(t,r)) mod 2, S = sum of the six neighbours at t+1.  512 histories per machine vector.
// floor((S+1)/3) mod 2 = 1 exactly for S = 2,3,4.  x,y periodic (even sizes), z: only the cone that can still matter is computed.
#include <stdint.h>
typedef uint64_t V __attribute__((vector_size(64)));
#define AT(A,x,y,z) A[((x)*NY+(y))*(long)L+(z)]
static inline V rule(V a,V b,V c,V d,V e,V f,V o){
  V s1=a^b^c, c1=(a&b)|(c&(a^b)), s2=d^e^f, c2=(d&e)|(f&(d^e));
  V u=s1^s2, k=s1&s2, v=c1^c2^k, w=(c1&c2)|(k&(c1^c2));           // S = u + 2v + 4w
  return o^((v&~w)|(w&~v&~u));                                      // S in {2,3} or S = 4
}
// P,U: slices 0 and 1. watch cells recorded at every slice; flips: (slice,x,y,z,mask index) on the newer slice
void run(V*P,V*U,int NX,int NY,int L,int lo,int hi,int T,int nw,const int*wc,V*out,int nf,const int*fl,const V*fm){
  int i=0;
  for(int n=0;n<T;n++){
    for(int q=0;q<nw;q++) out[(long)n*nw+q]=AT(P,wc[3*q],wc[3*q+1],wc[3*q+2]);
    while(i<nf && fl[4*i]==n+1){ AT(U,fl[4*i+1],fl[4*i+2],fl[4*i+3])^=fm[i]; i++; }
    int a=lo-(T-n), b=hi+(T-n); if(a<1)a=1; if(b>L-2)b=L-2;
    for(int x=0;x<NX;x++){int xm=(x+NX-1)%NX,xp=(x+1)%NX; for(int y=0;y<NY;y++){int ym=(y+NY-1)%NY,yp=(y+1)%NY;
      V*p=&AT(P,x,y,0),*u=&AT(U,x,y,0),*A=&AT(U,xm,y,0),*B=&AT(U,xp,y,0),*C=&AT(U,x,ym,0),*D=&AT(U,x,yp,0);
      for(int z=a;z<=b;z++) p[z]=rule(A[z],B[z],C[z],D[z],u[z-1],u[z+1],p[z]); }}
    V*t=P;P=U;U=t;
  }
}
// lanes only (reduction proved in Two.lean): a up, b down, m down; contacts at z0 and z0+H. K = number of lanes' length
void lanes(V*a0,V*a1,V*b0,V*b1,V*m0,V*m1,int L,int z0,int H,int T,V*of,V*og,V*shield){
  V f0={0},f1={0},g0={0},g1={0}; *shield=f0;
  for(int n=0;n<T;n++){ of[n]=f0; og[n]=g0;
    V nf=f0,ng=g0; if((n+1)%2==0){ nf^=a1[z0]&b1[z0]; ng^=a1[z0+H]&m1[z0+H]; }
    *shield|=f1&~((a1[z0+1]|b1[z0+1])&(a1[z0-1]|b1[z0-1])); *shield|=g1&~((a1[z0+H+1]|m1[z0+H+1])&(a1[z0+H-1]|m1[z0+H-1]));
    int lo=z0-(T-n),hi=z0+H+(T-n); if(lo<1)lo=1; if(hi>L-2)hi=L-2;
    V *o[3]={a0,b0,m0},*w[3]={a1,b1,m1};
    for(int i=0;i<3;i++){ V*p=o[i],*u=w[i]; V sf=p[z0],sg=p[z0+H];
      for(int z=lo;z<=hi;z++) p[z]^=u[z-1]|u[z+1];
      if(i<2) p[z0]=sf^((~f1&(u[z0-1]|u[z0+1]))|(f1&u[z0-1]&u[z0+1]));
      if(i!=1) p[z0+H]=sg^((~g1&(u[z0+H-1]|u[z0+H+1]))|(g1&u[z0+H-1]&u[z0+H+1])); }
    V*t; t=a0;a0=a1;a1=t; t=b0;b0=b1;b1=t; t=m0;m0=m1;m1=t; f0=f1;f1=nf; g0=g1;g1=ng;
  }
}
