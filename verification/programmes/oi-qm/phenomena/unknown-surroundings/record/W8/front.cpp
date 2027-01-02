// One parity half of the raw rounded rule, q=2. s(r)=X(t,r) for the t of the right parity; even and odd cells are updated in turn:
// s(r) ^= [2 <= number of ones among six neighbours <= 4].  64 cells of x per word.  x,y periodic, z closed by fixed zeros.
// usage: front NX NY NZ rho T seed kind a b step      kind 0: no seed; 1: seed layer z<a, random values
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <cmath>
#include "half.h"
using namespace std; 
int main(int c,char**v){int NX=atoi(v[1]),NY=atoi(v[2]),NZ=atoi(v[3]);double rho=atof(v[4]);long T=atol(v[5]);mt19937_64 g(atoi(v[6]));int kind=atoi(v[7]),a=atoi(v[8]);long step=atol(v[9]);
 int W=NX/64;size_t P=(size_t)W*NY;vector<u>s(P*(NZ+2),0);
 auto at=[&](int x,int y,int z)->u&{return s[((size_t)(z+1)*NY+y)*W+x/64];};
 double L=log(1-rho);uniform_real_distribution<double>U(0,1);double N=(double)NX*NY*NZ,p=0;
 if(rho>0)while(1){p+=1+floor(log(1-U(g))/L);if(p-1>=N)break;size_t q=p-1;s[P+q/64]^=(u)1<<(q%64);}
 if(kind==1)for(int z=0;z<a;z++)for(int y=0;y<NY;y++)for(int x=0;x<W;x++)at(x*64,y,z)=g();
 vector<u>s0=s;const u E=0x5555555555555555ull;
 for(long t=0;t<=T;t++){
  if(t%step==0){int f=-1;double dens=0;for(int z=0;z<NZ;z++){long d=0,o=0;for(size_t i=0;i<P;i++){d+=__builtin_popcountll(s[P*(z+1)+i]^s0[P*(z+1)+i]);o+=__builtin_popcountll(s[P*(z+1)+i]);}double q=(double)d/NX/NY;if(q>0.2){f=z;}if(z==a/2)dens=(double)o/NX/NY;}
   printf("t %ld front %d ones-inside %.3f\n",t,f,dens);fflush(stdout);if(f>=NZ-3)break;}
   half_step(s,W,NY,NZ,t);
 }
}
