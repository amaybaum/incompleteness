// Raw rounded rule in a slab 0<=z<L, S x S periodic, errors on every written value of the slab. Outside = perfect helper: sees everything, knows the fixed message,
// but acts ONLY through the border layers z=-1 and z=L, whose values it chooses each tick (greedy: make the new value of the touched cell equal to the error-free twin's).
// Twin: error-free rule on a torus of length P>=L in z with lanes of right-movers = fixed random message, seen again and again.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cmath>
#include <vector>
#include <random>
using namespace std; typedef uint8_t u8;
int main(int c,char**a){ int S=atoi(a[1]),L=atoi(a[2]);double d=atof(a[3]);int T=atoi(a[4]);mt19937_64 g(atoi(a[5]));int msg=atoi(a[6]);int greedy=c>7?atoi(a[7]):1;int gap=c>8?atoi(a[8]):2;
  int P=((L+3)/4)*4+4; uint64_t thr=(uint64_t)(d*18446744073709551615.0);
  auto bg=[&](int t,int x,int y){return ((t>>1)+x+y)&1;};
  auto I=[&](int x,int y,int z,int Z){return (((x+S)%S)*S+(y+S)%S)*Z+z;};
  vector<u8> O(S*S*P),W(S*S*P),bit(S*S*P,0),o(S*S*L),w(S*S*L),lo(S*S),hi(S*S);
  for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<P;z++){O[I(x,y,z,P)]=bg(0,x,y);W[I(x,y,z,P)]=bg(1,x,y);}
  if(msg)for(int x=0;x<S;x+=gap)for(int y=0;y<S;y+=gap)for(int z=0;z<P;z++)if(z%4<2&&(g()&1)){bit[I(x,y,z,P)]=1;W[I(x,y,z,P)]^=1;O[I(x,y,(z+P-1)%P,P)]^=1;}
  for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<L;z++){o[I(x,y,z,L)]=O[I(x,y,z,P)];w[I(x,y,z,L)]=W[I(x,y,z,P)];}
  auto Tg=[](int m){return ((m+1)/3)&1;}; double lim=2*log(2.)*2*S*S*(1-d)*(1-d)/(1-(1-d)*(1-d));
  auto h=[](double p){return p<=0||p>=1?log(2.):log(2.)+p*log(p)+(1-p)*log(1-p);};
  double Ja=0,Ia=0;int cnt=0; printf("d=%g L=%d dL=%.2f S=%d msg=%d gap=%d helper=%d cap=%.2f |",d,L,d*L,S,msg,gap,greedy,2.*S*S*L*log(2.)/lim);
  long bits=0; for(int t=1;t<=T;t++){
    for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<P;z++)O[I(x,y,z,P)]^=Tg(W[I(x+1,y,z,P)]+W[I(x-1,y,z,P)]+W[I(x,y+1,z,P)]+W[I(x,y-1,z,P)]+W[I(x,y,(z+1)%P,P)]+W[I(x,y,(z+P-1)%P,P)]);
    // O now = twin at the new tick, W = twin at the current tick
    for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int e=0;e<2;e++){int z=e?L-1:0,in=e?L-2:1,idl=W[I(x,y,e?L%P:P-1,P)];
      int m=w[I(x+1,y,z,L)]+w[I(x-1,y,z,L)]+w[I(x,y+1,z,L)]+w[I(x,y-1,z,L)]+w[I(x,y,in,L)],want=O[I(x,y,z,P)]^o[I(x,y,z,L)];
      int ch=idl; if(greedy&&Tg(m+idl)!=want&&Tg(m+1-idl)==want)ch=1-idl; (e?hi:lo)[x*S+y]=ch;}
    for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<L;z++){int m=w[I(x+1,y,z,L)]+w[I(x-1,y,z,L)]+w[I(x,y+1,z,L)]+w[I(x,y-1,z,L)]+(z?w[I(x,y,z-1,L)]:lo[x*S+y])+(z<L-1?w[I(x,y,z+1,L)]:hi[x*S+y]);
      u8&q=o[I(x,y,z,L)]; q^=Tg(m); if(g()<thr)q=g()&1;}
    O.swap(W);o.swap(w);
    if(t%(T/8)==0){double J=0,In=0,E=0;bits=0; // twin: older O, newer W
      for(int z=0;z<L;z++){double e=0;for(int x=0;x<S;x++)for(int y=0;y<S;y++)e+=(o[I(x,y,z,L)]!=O[I(x,y,z,P)])+(w[I(x,y,z,L)]!=W[I(x,y,z,P)]);E+=e;J+=2.*S*S*h(e/(2.*S*S));}
      if(msg)for(int b=0;b<4;b++){double n[2][4]={{0}},m=0;for(int x=0;x<S;x+=gap)for(int y=0;y<S;y+=gap)for(int z=max(1,b*L/4);z<(b+1)*L/4;z++){int z0=((z-t)%P+P)%P;if(z0%4>=2)continue;
         n[bit[I(x,y,z0,P)]][(w[I(x,y,z,L)]^bg(t+1,x,y))*2+(o[I(x,y,z-1,L)]^bg(t,x,y))]++;m++;}
        double q=0;for(int u=0;u<2;u++)for(int k=0;k<4;k++)if(n[u][k]>0)q+=n[u][k]/m*log(n[u][k]*m/(n[u][0]+n[u][1]+n[u][2]+n[u][3])/(n[0][k]+n[1][k]));In+=max(0.,q*m-1.5);bits+=(long)m;}
      printf(" %.3f",E/(2.*S*S*L)); if(t>T/2){Ja+=J/lim;Ia+=In;cnt++;}}
  }
  printf(" (error density over time) | share of limit: knowledge>=%.4f message %.4f (%.0f bits)\n",Ja/cnt,Ia/cnt/lim,Ia/cnt/log(2.));
}
