#include "bench.h"
#include <ctime>
int main(int c,char**v){ // does the supply remove single stray digits? all heights and phases
 for(int m:{5,6,7})for(int tau:{8,10,12,14})for(int alt=0;alt<2;alt++){int P=m*tau;if(P>96)continue;std::vector<Fam>F;
  for(int j=0;j<m;j++)for(int q=0;q<2;q++){int s=(alt&&j%2)?-1:1;F.push_back({j,m,s,j*tau+q});}
  Bench B(128,P,F);int left[4]={0,0,0,0},tot=0;std::string ex;
  if(B.exact)for(int z=0;z<m;z++)for(int ph=0;ph<2;ph++){Sim s=B.start();s.flip(ph?s.b:s.a,B.H,B.H,B.H+z);tot++;for(int t=1;t<=4*P;t++){B.step(s,t);if(t%P==0){auto g=B.sig(s,t,14);if(g.size()){left[t/P-1]++;if(t==4*P)ex=g;}}}}
  printf("m %d tau %d alt %d P %d exact %d cases %d still dirty after rounds 1-4: %d %d %d %d  %.60s\n",m,tau,alt,P,B.exact,tot,left[0],left[1],left[2],left[3],ex.c_str());}
 printf("cpu %.1f\n",clock()/1e6);}
