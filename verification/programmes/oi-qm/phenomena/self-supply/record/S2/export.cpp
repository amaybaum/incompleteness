// steady noise only in the slab of 8 layers in the middle of a long world (4096 layers, T <= 2000, so nothing returns): signals leave, known order arrives.
// mode 0: noise in ALL cells of the slab ; mode 1: noise only on the columns x,y even of that slab ; mode 2: no steady noise, starting errors everywhere (both slices), no forcing
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>
using namespace std;typedef uint64_t u;
const char*S[8]={"01000001","11011110","00100010","10101101","10010100","11011010","00100010","10111101"};
const int A=8,Z=4096;const int M0=Z/2;static u r[4]={0x1234567,0x9abcdef1,0x55aa55aa77,0xdeadbeef123};
static inline u rot(u x,int k){return x<<k|x>>(64-k);} static inline u rnd(){u a=rot(r[1]*5,7)*9,t=r[1]<<17;r[2]^=r[0];r[3]^=r[1];r[1]^=r[2];r[0]^=r[3];r[2]^=t;r[3]=rot(r[3],45);return a;}
int id(int x,int y,int z){return ((x&7)*A+(y&7))*Z+(z&(Z-1));}
int B,k;int bg(int t,int x,int y){return B==0?0:B==1?((t/2+x+y)&1):(S[x&7][y&7]-'0')^((t/2)&1);}
u ns(){u n=~0ull;for(int i=0;i<k&&n;i++)n&=rnd();return n;}
int main(int c,char**v){B=atoi(v[1]);k=atoi(v[2]);long T=atol(v[3]);int mode=atoi(v[4]);vector<u>a(A*A*Z),b(A*A*Z);
 for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=0;z<Z;z++){int q=0;a[id(x,y,z)]=-(u)bg(0,x,y)^(0);b[id(x,y,z)]=-(u)bg(1,x,y)^(0);}
 printf("bg %d mode %d 2^-%d:",B,mode,k);long next=16;
 for(long t=2;t<=T;t++){for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=M0-8-t;z<M0+8+t;z++){u e=b[id(x+1,y,z)],f=b[id(x-1,y,z)],g=b[id(x,y+1,z)],h=b[id(x,y-1,z)],m=b[id(x,y,z+1)],l=b[id(x,y,z-1)];
   u s1=e^f^g,c1=(e&f)|(g&(e^f)),s2=h^m^l,c2=(h&m)|(l&(h^m)),b0=s1^s2,k0=s1&s2,b1=c1^c2^k0,b2=(c1&c2)|(k0&(c1^c2));
   u n=0;if(mode<2&&z>=M0-4&&z<M0+4&&(mode==0||(x%2==0&&y%2==0)))n=ns(); a[id(x,y,z)]^=((b1&~b2)|(b2&~b1&~b0))^n;}
  for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int d=0;d<2;d++){a[id(x,y,M0-9-t-d)]=-(u)bg(t,x,y);a[id(x,y,M0+8+t+d)]=-(u)bg(t,x,y);} // outside the light cone: background
  swap(a,b); if(t>=next){long w=0,w2=0,o=0;double M=0;for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=M0-4;z<M0+4;z++){long d=__builtin_popcountll(b[id(x,y,z)]^-(u)bg(t,x,y)),d2=__builtin_popcountll(a[id(x,y,z)]^-(u)bg(t-1,x,y));w+=d;w2+=d2;M+=64;if(x%2||y%2)o+=d+d2;}
   printf(" t=%ld:%.3f/%.3f",t,w/M,w2/M);if(mode==1)printf("(other cols %ld)",o);next=t*4;}}
 puts("");}
