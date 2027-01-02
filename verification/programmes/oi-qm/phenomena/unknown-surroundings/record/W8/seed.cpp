// Same rule as front.cpp. Finite cubic seed (side a, random values) in the middle of a box N^3 of zeros; every cell also dirty.
// Reader = block of 10^3 cells centred at distance d along +y; active = at least 25 % ones.  Halts if the activity comes within 8 cells of the box faces.
// usage: seed N rho a d T worlds seed0
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <cmath>
#include "half.h"
#include <algorithm>
using namespace std; 
int main(int c,char**v){int N=atoi(v[1]);double rho=atof(v[2]);int a=atoi(v[3]),d=atoi(v[4]);long T=atol(v[5]);int B=atoi(v[6]),sd=atoi(v[7]);
 int W=N/64;size_t P=(size_t)W*N;const u E=0x5555555555555555ull;int ok=0,wall=0;vector<long>arr;
 for(int b=0;b<B;b++){mt19937_64 g(sd+b);vector<u>s(P*(N+2),0);auto ref=[&](int x,int y,int z)->u&{return s[((size_t)(z+1)*N+y)*W+x/64];};
  int m=N/2;for(int z=0;z<a;z++)for(int y=0;y<a;y++)for(int x=0;x<a;x++)if(g()&1)ref(m-a/2+x,m-a/2+y,m-a/2+z)|=(u)1<<((m-a/2+x)%64);
  double L=log(1-rho);uniform_real_distribution<double>U(0,1);double M=(double)P*64*N,p=0;while(rho>0){p+=1+floor(log(1-U(g))/L);if(p-1>=M)break;size_t q=p-1;s[P+q/64]^=(u)1<<(q%64);}
  vector<u>s0=s;long hit=-1;
  for(long t=0;t<=T;t++){
   if(t%50==0){int o=0;for(int z=m-5;z<m+5;z++)for(int y=m+d-5;y<m+d+5;y++)for(int x=m-5;x<m+5;x++)o+=ref(x,y,z)>>(x%64)&1;if(o>=250){hit=t;break;}
     long q=0;for(int z=0;z<N;z++)for(int y=0;y<N;y++)if(z<8||z>=N-8||y<8||y>=N-8){size_t k=((size_t)(z+1)*N+y)*W;for(int i=0;i<W;i++)q+=__builtin_popcountll(s[k+i]^s0[k+i]);}
     if(q>0.05*4*8*N*N){wall++;break;}}
   half_step(s,W,N,N,t);
  }
  if(hit>=0){ok++;arr.push_back(hit);}
 }
 sort(arr.begin(),arr.end());printf("rho %g seed %d distance %d (rho*D %.2f): reader active in %d of %d worlds, median tick %ld (range %ld..%ld), wall first %d, T %ld\n",rho,a,d,rho*d,ok,B,arr.size()?arr[arr.size()/2]:-1,arr.size()?arr[0]:-1,arr.size()?arr.back():-1,wall,T);
}
