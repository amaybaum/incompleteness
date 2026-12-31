// Raw rounded rule, q=2, full 3-D. World S x S x Z, periodic; errors ONLY in the slab 0<=z<L (every written value replaced by a random one with prob d).
// Outside: the same rule, no errors, prepared at t=0 with stripes and lanes of right-movers carrying random bits. Z > L+T so nothing returns.
// Output: information in the slab at time T about the fixed random bits, per border cell, in units ln2/d; and lower bound on knowledge (sum over cells).
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cmath>
#include <vector>
#include <random>
using namespace std; typedef uint8_t u8;
int S,Z,L; inline int id(int x,int y,int z){return ((x+S)%S*S+(y+S)%S)*Z+(z+Z)%Z;}
int main(int c,char**a){ S=atoi(a[1]); L=atoi(a[2]); double d=atof(a[3]); int T=atoi(a[4]); int seed=atoi(a[5]); int msg=atoi(a[6]); Z=L+T+8; Z+=(4-Z%4)%4;
  mt19937_64 g(seed); uniform_real_distribution<double> U(0,1);
  const char*G8="0100000111011110001000101010110110010100110110100010001010111101"; int kind=c>7?atoi(a[7]):0;
  auto bg=[&](int t,int x,int y){return ((t>>1)+(kind?G8[(x&7)*8+(y&7)]-'0':x+y))&1;};
  auto lane=[&](int x,int y){return kind?((x&7)==0&&(y&7)==0)||((x&7)==4&&(y&7)==4):x%2==0&&y%2==0;};
  int N=S*S*Z; vector<u8> A(N),B(N),I0(N),I1(N); // A older, B newer; I = twin without errors
  vector<u8> bit(S*S*Z,0);
  // lanes: x,y even. two slots per 4 cells: z=0 mod 4 (newer slice) and z=1 mod 4 (other half-world)
  for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<Z;z++){A[id(x,y,z)]=bg(0,x,y);B[id(x,y,z)]=bg(1,x,y);}
  if(msg)for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<Z;z++)if(lane(x,y)&&z%4<2&&(g()&1)){bit[id(x,y,z)]=1;B[id(x,y,z)]^=1;A[id(x,y,z-1)]^=1;}
  I0=A;I1=B;
  auto step=[&](vector<u8>&O,vector<u8>&W,bool noise){
    for(int x=0;x<S;x++)for(int y=0;y<S;y++){u8*p=&W[id(x+1,y,0)],*q=&W[id(x-1,y,0)],*r=&W[id(x,y+1,0)],*s=&W[id(x,y-1,0)],*w=&W[id(x,y,0)],*o=&O[id(x,y,0)];
      for(int z=0;z<Z;z++){int m=p[z]+q[z]+r[z]+s[z]+w[z+1<Z?z+1:0]+w[z?z-1:Z-1]; o[z]^=((m+1)/3)&1;}
      if(noise)for(int z=0;z<L;z++)if(U(g)<d)o[z]=g()&1;}
    O.swap(W);};
  int K=0; for(int t=1;t<=T;t++){step(A,B,true);step(I0,I1,false);}
  int now=T+1; // slices: A at time T, B at time T+1 of the background clock
  // ideal twin: bits moved by T
  long bad=0; for(int x=0;x<S;x++)for(int y=0;y<S;y++)for(int z=0;z<Z;z++)if(lane(x,y)&&z%4<2&&msg){int zz=id(x,y,z+T); if((I1[zz]^bg(now,x,y))!=bit[id(x,y,z)])bad++;}
  auto h=[](double p){return p<=0||p>=1?log(2.):log(2.)+p*log(p)+(1-p)*log(1-p);};
  double J=0,In=0,Jd=0; int parts=8;
  // knowledge given the message: error density by depth
  vector<double> pe(L);
  for(int z=0;z<L;z++){double e=0,k=0;for(int x=0;x<S;x++)for(int y=0;y<S;y++){int i=id(x,y,z);e+=(B[i]!=I1[i])+(A[i]!=I0[i]);k+=2;}pe[z]=e/k;}
  for(int b=0;b<parts;b++){double e=0;int k=0;for(int z=b*L/parts;z<(b+1)*L/parts;z++){e+=pe[z];k++;} J+=2.*S*S*k*h(e/k);}
  // information about each bit from the pair (older at z-1, newer at z), by depth block
  for(int b=0;b<parts;b++){double n[2][4]={{0}},m=0;for(int x=0;x<S;x++)for(int y=0;y<S;y++)if(lane(x,y))for(int z=b*L/parts;z<(b+1)*L/parts;z++){int z0=((z-T)%Z+Z)%Z;if(z0%4>=2)continue;
      int o=(B[id(x,y,z)]^bg(now,x,y))*2+(A[id(x,y,z-1)]^bg(now-1,x,y));n[bit[id(x,y,z0)]][o]++;m++;}
    double I=0;for(int u=0;u<2;u++)for(int o=0;o<4;o++)if(n[u][o]>0){double pu=(n[u][0]+n[u][1]+n[u][2]+n[u][3])/m,po=(n[0][o]+n[1][o])/m;I+=n[u][o]/m*log(n[u][o]/m/pu/po);}
    if(msg)In+=max(0.,I*m-1.5);} // 1.5 nats = bias of the plug-in estimate (3 degrees of freedom /2)
  double B0=2.*S*S*log(2.)/d,k=(1-d)*(1-d),lim=2*log(2.)*2*S*S*k/(1-k);
  printf("%s d=%g L=%d dL=%.2f T=%d | twin wrong %ld | error density front %.3f mid %.3f back %.3f | knowledge>= %.3f info(message) %.3f of surface limit (volume cap %.2f)\n",kind?"8x8    ":"stripes",d,L,d*L,T,bad,pe[0],pe[L/2],pe[L-1],J/lim,In/lim,2.*S*S*L*log(2.)/lim);
}
