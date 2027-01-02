#include <cstdio>
#include <initializer_list>
#include <cstdint>
int main(){ for(int p: {5,13,17,29}){ uint32_t m=(1u<<p)-1,u=0; for(int i=0;i<p;i++) u|=1u<<(i*i%p); uint32_t r[32]; for(int s=0;s<p;s++) r[s]=((u<<s)|(u>>(p-s)))&m; if(1) r[0]=u;
 int best=99; uint32_t acc=0; for(uint32_t i=1;i<(1u<<p);i++){acc^=r[__builtin_ctz(i)]; int w=__builtin_popcount(i^(i>>1))+__builtin_popcount(acc); if(w<best)best=w;} printf("%d %d\n",p,best);} }
