// Half world of the raw rule as in front.cpp; zeros with every cell dirty (seeds and readers too).
// mode 1: device NX rho d T worlds seed a : 8 places (2x2x2, spacing N/2); each place gets a random bit (seed cube a or nothing); reader at distance d along y.
// mode 2: AND by timing: slabs y<a and/or z<a active; reader block at depth d behind both.  Prints share of readers active against time.
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <random>
#include <cmath>
#include "half.h"
#include <array>
using namespace std; 
int main(int c,char**v){int mode=atoi(v[1]),N=atoi(v[2]);double rho=atof(v[3]);int d=atoi(v[4]);long T=atol(v[5]);int B=atoi(v[6]),sd=atoi(v[7]),a=atoi(v[8]);long step=atol(v[9]);
 int W=N/64;size_t P=(size_t)W*N;const u E=0x5555555555555555ull;int K=T/step+1;
 vector<vector<int>> right(4,vector<int>(K,0)),on(4,vector<int>(K,0));vector<int> tot(4,0);int words=0;vector<int> allright(K,0);
 int cases=mode==1?1:4;
 for(int cs=0;cs<cases;cs++)for(int b=0;b<B;b++){mt19937_64 g(sd+b+1000*cs);vector<u>s(P*(N+2),0);auto ref=[&](int x,int y,int z)->u&{return s[((size_t)(z+1)*N+y)*W+x/64];};
  auto put=[&](int x,int y,int z){if(g()&1)ref(x,y,z)|=(u)1<<(x%64);};
  int bit[8];int h=N/4;vector<array<int,3>>R;
  if(mode==1)for(int k=0;k<8;k++){bit[k]=g()&1;int X=h+(k&1)*2*h,Y=h+(k>>1&1)*2*h,Z=h+(k>>2)*2*h;if(bit[k])for(int z=0;z<a;z++)for(int y=0;y<a;y++)for(int x=0;x<a;x++)put(X-a/2+x,Y-a/2+y,Z-a/2+z);R.push_back({X,(Y+d)%N,Z});}
  else{for(int z=0;z<N;z++)for(int y=0;y<N;y++)if(((cs&1)&&y<a)||((cs&2)&&z<a))for(int x=0;x<N;x++)put(x,y,z);R.push_back({N/2,a+d,a+d});}
  double L=log(1-rho);uniform_real_distribution<double>U(0,1);double M=(double)P*64*N,p=0;while(rho>0){p+=1+floor(log(1-U(g))/L);if(p-1>=M)break;size_t q=p-1;s[P+q/64]^=(u)1<<(q%64);}
  for(long t=0;t<=T;t++){
   if(t%step==0){bool al=true;for(size_t k=0;k<R.size();k++){int o=0;for(int z=R[k][2]-5;z<R[k][2]+5;z++)for(int y=R[k][1]-5;y<R[k][1]+5;y++)for(int x=R[k][0]-5;x<R[k][0]+5;x++)o+=ref(x,(y+N)%N,z)>>(x%64)&1;int r=o>=250;
      if(mode==1){right[0][t/step]+=r==bit[k];al&=r==bit[k];}else on[cs][t/step]+=r;}allright[t/step]+=al;}
   half_step(s,W,N,N,t);
  }}
 if(mode==1){printf("8 bits, box %d, rho %g, seed %d, reader distance %d: right bits (words fully right) of %d (%d)\n",N,rho,a,d,8*B,B);for(int k=0;k<K;k++)printf(" t%ld:%d(%d)",k*step,right[0][k],allright[k]);puts("");}
 else for(int cs=0;cs<4;cs++){printf("slabs A=%d B=%d rho %g depth %d, reader active of %d:",cs&1,cs>>1,rho,d,B);for(int k=0;k<K;k++)printf(" t%ld:%d",k*step,on[cs][k]);puts("");}
}
