// steady noise on every cell: each newly written value is flipped with probability 2^-k. 64 independent runs. Fraction of wrong cells on both slices, and
// fraction of neighbouring same-class pairs (distance (1,1,0)) whose relation is wrong. bg 0 quiet(0), 1 stripes, 2 8x8
#include <cstdio>
#include <cstdint>
#include <cstdlib>
#include <vector>
using namespace std;typedef uint64_t u;
const char*S[8]={"01000001","11011110","00100010","10101101","10010100","11011010","00100010","10111101"};
const int A=16,Z=32;static u r[4]={0x1234567,0x9abcdef1,0x55aa55aa77,0xdeadbeef123};
static inline u rot(u x,int k){return x<<k|x>>(64-k);} static inline u rnd(){u a=rot(r[1]*5,7)*9,t=r[1]<<17;r[2]^=r[0];r[3]^=r[1];r[1]^=r[2];r[0]^=r[3];r[2]^=t;r[3]=rot(r[3],45);return a;}
int id(int x,int y,int z){return ((x&15)*A+(y&15))*Z+(z&(Z-1));}
int B;int bg(int t,int x,int y){return B==0?0:B==1?((t/2+x+y)&1):(S[x&7][y&7]-'0')^((t/2)&1);}
int main(int c,char**v){B=atoi(v[1]);int k=atoi(v[2]);long T=atol(v[3]);vector<u>a(A*A*Z),b(A*A*Z);
 for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=0;z<Z;z++){a[id(x,y,z)]=-(u)bg(0,x,y);b[id(x,y,z)]=-(u)bg(1,x,y);}
 printf("bg %d noise 2^-%d:",B,k);double next=8;long half=-1;
 for(long t=2;t<=T;t++){for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=0;z<Z;z++){u e=b[id(x+1,y,z)],f=b[id(x-1,y,z)],g=b[id(x,y+1,z)],h=b[id(x,y-1,z)],m=b[id(x,y,z+1)],l=b[id(x,y,z-1)];
   u s1=e^f^g,c1=(e&f)|(g&(e^f)),s2=h^m^l,c2=(h&m)|(l&(h^m)),b0=s1^s2,k0=s1&s2,b1=c1^c2^k0,b2=(c1&c2)|(k0&(c1^c2));
   u n=~0ull;for(int i=0;i<k&&n;i++)n&=rnd(); a[id(x,y,z)]^=((b1&~b2)|(b2&~b1&~b0))^n;}
  swap(a,b); if(t%8==0||t>=next){long w=0,w2=0,q=0;for(int x=0;x<A;x++)for(int y=0;y<A;y++)for(int z=0;z<Z;z++){u d=b[id(x,y,z)]^-(u)bg(t,x,y),d2=b[id(x+1,y+1,z)]^-(u)bg(t,x+1,y+1);w+=__builtin_popcountll(d);q+=__builtin_popcountll(d^d2);w2+=__builtin_popcountll(a[id(x,y,z)]^-(u)bg(t-1,x,y));}
   double N=64.0*A*A*Z; if(half<0&&w/N>.45)half=t; if(t>=next){printf(" t=%ld:%.3f/%.3f/%.3f",t,w/N,w2/N,q/N);next=t*2;}}}
 printf("  | >45%% wrong from t=%ld\n",half);}
