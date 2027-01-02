// One lane above a quiet border in clean stripes: d(n+1,z) = d(n-1,z) xor (d(n,z-1) or d(n,z+1)), d(.,0) = 0 held.  Start: independent wrong cells of density r in both slices, no later randomness.
// Danger = chance that the first arrival at cell 1 comes in the next 4 ticks, given silence so far (tick >= 2).
#include <cstdio>
#include <cstdint>
#include <vector>
#include <random>
using namespace std; typedef uint64_t u;
int main(){mt19937_64 g(3);uniform_real_distribution<double> U;for(double r:{0.02,0.05,0.2,0.5}){int T=r<0.1?120:40;int R=r<0.1?300000:4000000;vector<double>S(T+3,0);
 for(int k=0;k<R;k++){int L=T+4;static u a[200],b[200];a[0]=b[0]=0;for(int z=1;z<=L;z++){a[z]=b[z]=0;if(r==0.5){a[z]=g();b[z]=g();}else if(r==0.2){ // 0.2 ~ 13/64
      for(u*p:{a+z,b+z}){u x[6];for(u&e:x)e=g();u lt=0,eq=~0ull;for(int i=5;i>=0;i--){int c=13>>i&1;if(c){lt|=eq&~x[i];eq&=x[i];}else eq&=~x[i];}*p=lt;}}
      else {for(u*p:{a+z,b+z}){double q=0;int i=-1;while(true){i+=1+(int)(log(U(g))/log(1-r));if(i>63)break;*p|=1ull<<i;}}}}
   u q=~0ull;q&=~b[1]&~a[1];
   for(int t=2;t<=T&&q;t++){u pr=b[0];for(int z=1;z<=L-t+1;z++){a[z]^=b[z-1]|b[z+1];}swap(a,b);b[0]=0;(void)pr;q&=~b[1];S[t]+=__builtin_popcountll(q);}
 }
 printf("density %.2f danger in 4 ticks:",r);for(int t=2;t+4<=T;t+=(T/10))if(S[t]>200)printf(" t%d %.3f",t,1-S[t+4]/S[t]);puts("");}
}
