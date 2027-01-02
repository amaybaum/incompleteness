// V4: 4x4x2 box in stripes, raw rounded rule. Values (not marks) of a P x P x Z block of cells are stored, stripes X=(floor(t/2)+x+y)%2 all around; every cell of the block
// is updated by the raw rule. P=8: 4x4 box with two full rings of ordinary cells (control that nothing leaves the 16 columns); P=4: only the 16 columns.
// 512 worlds; light cone never reaches the ends unless w>0: then the block is only w cells longer than the box on each side and held exact beyond (after outflow hand-over).
#include <immintrin.h>
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
#include <algorithm>
using namespace std;typedef unsigned long long U;typedef __m512i V;static V all(int b){return _mm512_set1_epi64(b?-1:0);}
struct Bx{int P,Z,z0,H=2;vector<V>A,B;V*o,*w;long t;int s0;long rad;bool out;
 Bx(int P,int half,bool out):P(P),z0(half),out(out){Z=2*half+H;s0=(P-4)/2;A.resize((size_t)P*P*Z);B=A;o=A.data();w=B.data();t=1;for(int x=0;x<P;x++)for(int y=0;y<P;y++)for(int z=0;z<Z;z++){o[i(x,y,z)]=all((x+y)&1);w[i(x,y,z)]=all((x+y)&1);}rad=out?half+10:2;}
 size_t i(int x,int y,int z){return (size_t)(x*P+y)*Z+z;}
 int bg(int x,int y,long t){return (((t>>1)+x+y)&1);}
 V mk(int x,int y,int z,int old=0){return _mm512_xor_si512((old?o:w)[i(x,y,z)],all(bg(x,y,t-old)));}
 void step(){long lo=max(1L,z0-rad),hi=min((long)Z-2,z0+H-1+rad);static vector<V>e;if(out){e.clear();for(int x=0;x<P;x++)for(int y=0;y<P;y++){e.push_back(mk(x,y,1));e.push_back(mk(x,y,Z-2));}}
  static vector<V>side[2];for(int c=0;c<2;c++)side[c].assign(Z,all((c^(t>>1))&1)); // neighbours outside the block: exact stripes at tick t
  // the untouched part beyond the light cone is background; its stored values are refreshed at the edge
  for(int x=0;x<P;x++)for(int y=0;y<P;y++)for(long z:{lo-1,hi+1})w[i(x,y,z)]=(out&&(z==0||z==Z-1))?w[i(x,y,z)]:all(bg(x,y,t));
  if(!out)for(int x=0;x<P;x++)for(int y=0;y<P;y++)for(long z:{lo,lo+1,hi,hi-1})if(z0-z>=rad-1||z-z0-H+1>=rad-1){w[i(x,y,z)]=all(bg(x,y,t));o[i(x,y,z)]=all(bg(x,y,t-1));}
  for(int x=0;x<P;x++)for(int y=0;y<P;y++){auto n=[&](int X,int Y){return X<0||X>=P||Y<0||Y>=P?side[(X+Y+4)&1].data():w+i(X,Y,0);};V*a0=n(x+1,y),*a1=n(x-1,y),*a2=n(x,y+1),*a3=n(x,y-1),*m=w+i(x,y,0),*q=o+i(x,y,0);
   for(long z=lo;z<=hi;z++){V a=a0[z],b=a1[z],c=a2[z],d=a3[z],E=m[z-1],f=m[z+1];V s=_mm512_ternarylogic_epi64(a,b,c,0x96),p=_mm512_ternarylogic_epi64(a,b,c,0xE8),r=_mm512_ternarylogic_epi64(d,E,f,0x96),u=_mm512_ternarylogic_epi64(d,E,f,0xE8);
    V one=_mm512_xor_si512(s,r),k=_mm512_and_si512(s,r),two=_mm512_ternarylogic_epi64(p,u,k,0x96),four=_mm512_ternarylogic_epi64(p,u,k,0xE8);
    q[z]=_mm512_xor_si512(q[z],_mm512_or_si512(_mm512_andnot_si512(four,two),_mm512_andnot_si512(_mm512_or_si512(two,one),four)));}}
  t++;if(out){int k=0;for(int x=0;x<P;x++)for(int y=0;y<P;y++){o[i(x,y,0)]=_mm512_xor_si512(e[k++],all(bg(x,y,t)));o[i(x,y,Z-1)]=_mm512_xor_si512(e[k++],all(bg(x,y,t)));}}
  rad++;swap(o,w);}
 void set(int what){ // 1: box exact, 2: outside exact
  for(int x=0;x<P;x++)for(int y=0;y<P;y++)for(int z=0;z<Z;z++){bool in=x>=s0&&x<s0+4&&y>=s0&&y<s0+4&&z>=z0&&z<z0+H;if(in==(what==1)){w[i(x,y,z)]=all(bg(x,y,t));o[i(x,y,z)]=all(bg(x,y,t-1));}}}
 void add(vector<int>&r){for(int x=s0;x<s0+4;x++)for(int y=s0;y<s0+4;y++)for(int z=z0;z<z0+H;z++)for(int q=0;q<2;q++){V v=mk(x,y,z,q);for(int k=0;k<8;k++){U a=((U*)&v)[k];while(a){r[k*64+__builtin_ctzll(a)]++;a&=a-1;}}}}
 long outsideWrong(){long c=0;for(int x=0;x<P;x++)for(int y=0;y<P;y++)if(x<s0||x>=s0+4||y<s0||y>=s0+4)for(int z=0;z<Z;z++)if(labs(z-z0)<rad-3){V v=mk(x,y,z);for(int k=0;k<8;k++)c+=__builtin_popcountll(((U*)&v)[k]);}return c;}
};
// box P d T bit seed w  [action time: 1 = clean the box, 2 = clean the outside, at tick Ta; then run without further errors if quietAfter]
int main(int c,char**v){int P=atoi(v[1]);double d=atof(v[2]);long T=atol(v[3]);int bit=atoi(v[4]);U sd=atoll(v[5]);int w=atoi(v[6]);int act=c>7?atoi(v[7]):0;long Ta=c>8?atol(v[8]):-1;
 Bx b(P,w?w:(int)T+6,w>0);mt19937_64 r(sd*1009+bit);auto rnd=[&](int x,int y,int z,V*a){for(int k=0;k<8;k++)((U*)&a[b.i(x+b.s0,y+b.s0,z+b.z0)])[k]=r();};if(bit)for(int x=0;x<4;x++)for(int y=0;y<4;y++)for(int z=0;z<2;z++){rnd(x,y,z,b.o);rnd(x,y,z,b.w);}
 double p=d/2,lq=log1p(-p);auto gap=[&](){return floor(log(1-(r()>>11)*0x1p-53)/lq);};double next=gap(),L=512.*32;printf("P%d d=%g bit%d seed%llu %s%s:",P,d,bit,sd,w?"outflow at distance ":"open space",w?v[6]:"");
 long nx=T/16;vector<int>k(512,0);double f=1;long td=-1;for(long t=1;t<=T;t++){b.step();while(next<L){U q=(U)next;int i=q>>9;U m=1ULL<<(q&63);((U*)&b.w[b.i((i>>3)+b.s0,((i>>1)&3)+b.s0,(i&1)+b.z0)])[(q&511)>>6]^=m;next+=1+gap();}next-=L;
  if(act<3?t==Ta:t%Ta==0)b.set(act<3?act:2);if(t>nx-16)b.add(k);if(t==nx){double e=0,m=0;for(int&x:k){e+=x>=0.1*64*16;m+=x;x=0;}printf(" %ld:%.3f(%.2f)",t,e/512,m/512/64/16);nx=t<T/2?nx*2:nx+T/8;}}
 if(P>4)printf(" | wrong cells outside the 16 columns: %ld",b.outsideWrong());puts("");}
