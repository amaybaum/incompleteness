// isolated lane with exact side cells: w(t+2,z) = w(t,z) xor (w(t+1,z-1) or w(t+1,z+1)). Segment 1..L with every content of one parity half (bits: cell z belongs to slice (z & 1)); does everything leave, and when?
#include <cstdio>
#include <vector>
#include <cstdint>
#include <cstdlib>
int main(int c,char**v){int L0=atoi(v[1]),L1=atoi(v[2]),T=atoi(v[3]);
 for(int L=L0;L<=L1;L++){long stay=0;int worst=0;unsigned ex=0;int N=2*T+L+4;std::vector<uint8_t>a(N);
  for(uint32_t m=0;m<(1u<<L);m++){std::fill(a.begin(),a.end(),0);int o=T+2;for(int i=0;i<L;i++)a[o+i]=m>>i&1;int last=0;
   for(int t=2;t<T;t++){int l=o-t<1?1:o-t,h=o+L+t>N-1?N-1:o+L+t;int busy=0;for(int z=l;z<h;z++)if(((z-o+t)&1)==0){a[z]^=(a[z-1]|a[z+1]);}
     for(int z=o;z<o+L;z++)busy|=a[z];if(busy)last=t;}
   if(last>T-20){stay++;if(!ex)ex=m;}else if(last>worst)worst=last;}
  printf("L %d contents %u stay busy %ld (first %x) others empty after tick %d\n",L,1u<<L,stay,ex,worst);fflush(stdout);}}
