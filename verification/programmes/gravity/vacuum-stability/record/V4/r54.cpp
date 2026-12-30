// x' = x_old xor (a or b) from vacuum. All data in a window of n zigzag cells: (i) charge C conserved, (ii) after T ticks the window is empty for ever, (iii) max changed cells
#include <cstdio>
#include <cstdint>
#include <algorithm>
typedef unsigned __int128 B;
int pc(B x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
// slices a (older) b(newer) both on their own parity only
int C(B a,B b){ B s=a|b; B iso=s&~(s<<1)&~(s>>1); return pc(s&(s<<1))+2*pc(iso);}
int main(){ const int n=18,o=54; int bad=0,maxc=0,worstT=0; long tot=0; double r=0;
 for(uint32_t w=1;w<(1u<<n);w++){ B s=(B)w<<o; B even=0; for(int i=0;i<128;i+=2)even|=(B)1<<i; B a=s&even,b=s&~even; int c0=C(a,b),clear=-1; tot++;
  for(int t=1;t<=40;t++){ B c=a^((b<<1)|(b>>1)); a=b;b=c; if(C(a,b)!=c0)bad++; maxc=std::max(maxc,pc(b)); r=std::max(r,pc(a|b)/(double)c0);
   B win=(((B)1<<n)-1)<<o; if((a|b)&win)clear=t; }
  worstT=std::max(worstT,clear); if(clear>=40)bad++; }
 printf("data %ld bad %d last tick with a one in the window %d, max ones per slice %d, max (ones on two slices)/charge %.2f\n",tot,bad,worstT,maxc,r);}
