// Repeated AND (a=b=1 every 20 ticks) on stripes, only the 7x5x5 cells of the device clean, wrong cells of density rho elsewhere.  Raw values, 64 worlds.
// usage gate rho T NX seed batches [Q]
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <algorithm>
#include <cmath>
using namespace std; typedef uint64_t u; int NX,Z,T;
static inline u tog(u a,u b,u c,u d,u e,u f){u s1=a^b^c,c1=(a&b)|(c&(a^b)),s2=d^e^f,c2=(d&e)|(f&(d^e));u lo=s1^s2,c3=s1&s2;u two=c1^c2^c3,four=(c1&c2)|(c3&(c1^c2));return (two&~four)|(four&~two&~lo);}
size_t id(int x,int y,int z){return ((size_t)((x+8*NX)%NX)*NX+((y+8*NX)%NX))*Z+z;}
int main(int c,char**v){double rho=atof(v[1]);T=atoi(v[2]);NX=atoi(v[3]);mt19937_64 g(atoi(v[4]));int B=atoi(v[5]),Q=c>6?atoi(v[6]):20,t1=24;Z=2*T+64;int H=Z/2;vector<double> life;int cens=0;
 for(int b=0;b<B;b++){size_t N=(size_t)NX*NX*Z;vector<u>O(N),C(N);auto lx=[&](int i){return i>=NX/2?i-NX:i;};
  for(int s=0;s<2;s++){auto&A=s?C:O;for(int i=0;i<NX;i++)for(int j=0;j<NX;j++)for(int z=0;z<Z;z++)A[id(i,j,z)]=((lx(i)+lx(j)+40)%2)?~(u)0:0;
   if(rho>0){double l=log(1-rho),p=0;uniform_real_distribution<double>U(0,1);while(1){p+=1+floor(log(1-U(g))/l);if(p-1>=N*64.0)break;size_t q=(size_t)(p-1),k=q/64;int z=k%Z,j=(k/Z)%NX,i=k/Z/NX,x=lx(i),y=lx(j);if(abs(x)<=3&&y>=-1&&y<=3&&abs(z-H)<=2)continue;A[k]^=(u)1<<(q%64);}}}
  int S0[3][3]={{0,1,0},{1,1,-1},{1,1,1}},S1[3][3]={{1,0,-1},{1,1,0},{2,1,1}};for(auto&q:S0)O[id(q[0],q[1],H+q[2])]^=~(u)0;for(auto&q:S1)C[id(q[0],q[1],H+q[2])]^=~(u)0;
  for(int j=0;t1+j*Q+30<T;j++){int z=t1+j*Q;O[id(-2,1,H-z)]^=~(u)0;C[id(-2,1,H-z+1)]^=~(u)0;O[id(-1,2,H+z)]^=~(u)0;C[id(-1,2,H+z-1)]^=~(u)0;}
  u dead=0;vector<int>L(64,-1);int j=0,TL=0;
  for(int s=2;s<=T;s++){for(int x=0;x<NX;x++)for(int y=0;y<NX;y++){u*o=&O[id(x,y,0)];const u*n=&C[id(x,y,0)],*a=&C[id(x+1,y,0)],*d=&C[id(x-1,y,0)],*e=&C[id(x,y+1,0)],*f=&C[id(x,y-1,0)];
    #pragma GCC ivdep
    for(int z=1;z<Z-1;z++)o[z]^=tog(n[z-1],n[z+1],a[z],d[z],e[z],f[z]);}swap(O,C);
   if(s==t1+j*(Q+2)+1&&t1+j*Q+30<T){TL=s;u w=C[id(-1,1,H)]^(((s/2+0)%2)?~(u)0:0);u bad=~w&~dead;while(bad){int k=__builtin_ctzll(bad);bad&=bad-1;L[k]=s;dead|=(u)1<<k;}j++;if(!~dead)break;}}
  for(int k=0;k<64;k++){if(L[k]<0){cens++;life.push_back(1e9);}else life.push_back(L[k]);}
  if(b==0)fprintf(stderr,"readings up to tick %d\n",TL);}
 sort(life.begin(),life.end());size_t K=life.size();vector<double>bs;for(int i=0;i<300;i++){vector<double>w(K);for(auto&x:w)x=life[g()%K];nth_element(w.begin(),w.begin()+K/2,w.end());bs.push_back(w[K/2]);}sort(bs.begin(),bs.end());
 printf("gate rho %g T %d NX %d Q %d: q25 %.0f median %.0f [%.0f,%.0f] q75 %.0f alive %d/%zu median*rho %.4f\n",rho,T,NX,Q,life[K/4],life[K/2],bs[15],bs[285],life[K*3/4],cens,K,life[K/2]*rho);}
