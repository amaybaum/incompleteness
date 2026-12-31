// Raw rounded rule (q=2) in 3-D, 64 worlds at once.  Stripes, independent wrong cells of density rho in BOTH starting slices, nothing random later.
// (i) a signal sent up from z=0 at tick 0: is it at its exact place at tick D?  compared with the same worlds without signal
// (ii) the endless reader with a random word (spacing 4 ticks): share of worlds whose readings up to tick T are all right; no wrong cells within |z|<=2 of the device's own cells is NOT demanded
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <cmath>
using namespace std; typedef uint64_t W;
int K,H,Z; inline size_t id(int x,int y,int z){return (size_t)((x+K)%K*K+(y+K)%K)*Z+z+H;}
struct World{vector<W>o,n;int t;
 static W bg(int t,int x,int y){return ((t/2+x+y)&1)?~0ull:0;}
 World(const vector<W>&a,const vector<W>&b):o(a),n(b),t(1){for(int x=0;x<K;x++)for(int y=0;y<K;y++)for(int z=-H;z<=H;z++){o[id(x,y,z)]^=bg(0,x,y);n[id(x,y,z)]^=bg(1,x,y);}}
 void step(){ // forms slice t+1 on |z|<=H-t
  int m=H-t; for(int x=0;x<K;x++)for(int y=0;y<K;y++){W*O=&o[id(x,y,-m)];const W*N=&n[id(x,y,-m)],*A=&n[id(x+1,y,-m)],*B=&n[id(x-1,y,-m)],*C=&n[id(x,y+1,-m)],*D=&n[id(x,y-1,-m)];
   for(int i=0;i<=2*m;i++){W a=A[i],b=B[i],c=C[i],d=D[i],e=N[i-1],f=N[i+1];W s1=a^b^c,c1=(a&b)|(c&(a^b)),s2=d^e^f,c2=(d&e)|(f&(d^e));W s=s1^s2,k=s1&s2,l=c1^c2^k,h=(c1&c2)|(k&(c1^c2));O[i]^=(l&~h)|(h&~l&~s);}}
  o.swap(n);t++;}
 W wrong(int x,int y,int z){return n[id(x,y,z)]^bg(t,x,y);}
};
bool P(int n,int z){return (z<0&&z+n>=0&&(z+n)%4==0)||(z>0&&z+2<=n&&(n-z)%4==2)||(z==0&&n%2==0&&n>=2);}
int main(int c,char**v){double rho=atof(v[1]);int T=atoi(v[2]);K=atoi(v[3]);int rep=atoi(v[4]);mt19937_64 g(atoi(v[5]));H=2*T+4;Z=2*H+1;
 size_t N=(size_t)K*K*Z;vector<double>s1(9),s0(9),rd(9);geometric_distribution<long>G(rho>0?rho:0.5);
 for(int r=0;r<rep;r++){vector<W>A(N,0),B(N,0);
  if(rho>0)for(auto*S:{&A,&B})for(long p=G(g);p<(long)N*64;p+=1+G(g))(*S)[p/64]|=1ull<<(p%64);
  auto A1=A,B1=B;A1[id(5,5,0)]|=~0ull;B1[id(5,5,1)]|=~0ull;            // the signal; its two cells are set
  auto A2=A,B2=B;const int X=5,Y=5;vector<int>a;for(int j=0;j<T;j++)a.push_back(g()&1);
  A2[id(X,Y,0)]^=~0ull;for(int n=0;n<2;n++){auto&S=n?B2:A2;for(int z=-3;z<=3;z++){if(P(n,z))S[id(X,Y+2,z)]^=~0ull;if(P(n,-z))S[id(X+1,Y+1,z)]^=~0ull;}
   for(int j=0;j<T;j++)if(a[j]){int z=n-2*(1+2*j);if(z>-H)S[id(X+2,Y+2,z)]^=~0ull;}}
  World w1(A1,B1),w0(A,B),w2(A2,B2);W good=~0ull;int j=0,ones=0;
  for(int t=1;t<=T;t++){ if(t>1){w1.step();w0.step();w2.step();}
   if(t==2*(1+2*j+ones)+1){W q=w2.wrong(X+1,Y+2,0);good&=a[j]?q:~q;ones+=a[j];j++;}
   for(int k=1;k<=8;k++)if(t==T*k/8){s1[k]+=__builtin_popcountll(w1.wrong(5,5,t));s0[k]+=__builtin_popcountll(w0.wrong(5,5,t));rd[k]+=__builtin_popcountll(good);}}}
 double M=64.*rep;printf("rho %g K %d worlds %g\n",rho,K,M);
 for(int k=1;k<=8;k++){double D=T*k/8,p=(s1[k]-s0[k])/M,q=rd[k]/M;printf("  tick %5.0f  signal at its place %.3f (chance mark %.3f)  difference %.3f  -ln/(rho D) %.1f | all readings right %.3f  -ln/(rho D) %.1f\n",D,s1[k]/M,s0[k]/M,p,-log(p)/rho/D,q,-log(q)/rho/D);}
}
