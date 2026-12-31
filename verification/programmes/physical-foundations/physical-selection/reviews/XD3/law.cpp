// Law M. Exact integer dynamics. Channels 0..5 = +x,-x,+y,-y,+z,-z. x is the slow index.
#include <cstdint>
#include <vector>
#include <cstring>
typedef uint8_t u8;
static u8 COL[64],ICOL[64],PAY[7][64]; static bool init_=false;   // PAY[k+3][g]: gas after paying k pairs, 255 = impossible
static int ty(int g,int a){int b=(g>>(2*a))&3;return b==3?2:(b==0?0:1);} // 2 full 0 empty 1 mixed
static int setax(int g,int a,int v){return (g&~(3<<(2*a)))|((v?3:0)<<(2*a));}
static void init(){ if(init_)return; init_=true;
 for(int g=0;g<64;g++){int F=0,E=0,M=0,f=0,e=0,m=0;for(int a=0;a<3;a++){int t=ty(g,a);if(t==2){F++;f=a;}else if(t==0){E++;e=a;}else {M++;m=a;}}
  int h=g; if(F==1&&E==2){h=setax(setax(g,f,0),(f+1)%3,1);} else if(F==2&&E==1){h=setax(setax(g,e,1),(e+1)%3,0);}
  else if(F==1&&E==1){h=setax(setax(g,f,0),e,1);} COL[g]=h;}
 for(int g=0;g<64;g++)ICOL[COL[g]]=g;
 memset(PAY,255,sizeof PAY); for(int g=0;g<64;g++)PAY[3][g]=g;
 auto put=[&](int k,int g,int h){PAY[3+k][g]=h;PAY[3-k][h]=g;};
 put(3,63,0);
 for(int g=0;g<64;g++){int F=0,E=0,M=0,f=0,e=0,m=0;for(int a=0;a<3;a++){int t=ty(g,a);if(t==2){F++;f=a;}else if(t==0){E++;e=a;}else{M++;m=a;}}
  if(F==2&&M==1){int h=g;for(int a=0;a<3;a++)if(a!=m)h=setax(h,a,0);put(2,g,h); put(1,g,setax(g,(m+2)%3,0));}
  if(F==1&&M==2)put(1,g,setax(g,f,0));
  if(F==1&&E==1&&M==1&&f==(m+2)%3)put(1,g,setax(g,f,0));
  if(F==2&&E==1){int h=g;h=setax(h,(e+2)%3,0);put(1,g,h);} }
}
extern "C" void tables(u8*c,u8*p){init();memcpy(c,COL,64);memcpy(p,PAY,7*64);}
struct W{int X,Y,Z;};
static inline int pop(int a){return __builtin_popcount(a);}
// scat: a signal whose colour differs from the spin and the gas particles occupy a set S of directions (signal's own direction free of gas);
// the signal goes to the next member of S in the cycle +x,+y,+z,-x,-y,-z and a gas particle takes its old direction (energy, momentum kept).
// local cell map; J=0 switches the spin coupling off
static inline void cell(int i,int x,int y,int z,int X,int Y,int Z,int act,u8*m,u8*s,u8*r,u8*g,u8*p,u8*c,int J,int inv,long*nf){
  int YZ=Y*Z;
  auto flip=[&](){ if(!act||!p[i]||(p[i]&(p[i]-1)))return; int col=(c[i]&p[i])?1:0; if(col==s[i])return;
    int d=0; if(J){int j[6]={(x+1<X?i+YZ:i-(X-1)*YZ),(x?i-YZ:i+(X-1)*YZ),(y+1<Y?i+Z:i-(Y-1)*Z),(y?i-Z:i+(Y-1)*Z),(z+1<Z?i+1:i-(Z-1)),(z?i-1:i+Z-1)};
      for(int q=0;q<6;q++)if(m[j[q]])d+=(s[j[q]]==s[i])?1:-1;}
    int k,rn=r[i]; if(d&1){rn=1-r[i];k=(d-r[i]+rn)/2;}else k=d/2;
    int h=PAY[k+3][g[i]]; if(h==255)return; g[i]=h;r[i]=rn;c[i]^=p[i];s[i]^=1; nf[0]++; };
  auto scat=[&](){ if(!p[i]||(p[i]&(p[i]-1)))return; int col=(c[i]&p[i])?1:0; if(col==s[i])return;
    int d=__builtin_ctz(p[i]); if((g[i]>>d)&1)return; int S=g[i]|(1<<d); static const int O[6]={0,2,4,1,3,5},Q[6]={0,3,1,4,2,5};
    int q=Q[d],st=inv?5:1; do q=(q+st)%6; while(!((S>>O[q])&1)); int o=O[q]; g[i]=S&~(1<<o); p[i]=1<<o; c[i]=col?p[i]:0; };
  if(!inv){g[i]=COL[g[i]]; if(m[i]){flip();scat();}}
  else {if(m[i]){scat();flip();} g[i]=ICOL[g[i]];}
}
// pattern of non-touching pairs: direction a=t%3, the four shifts h=0..3 one after the other; first cell of a pair if (coord_a+2*(others)+h)%4==0
static inline void hop(int i,int x,int y,int z,int X,int Y,int Z,int a,int h,u8*m,u8*s,u8*r,u8*g,int J,long*nh){
  int q=a==0?x+2*(y+z):a==1?y+2*(x+z):z+2*(x+y); if((q+h)&3)return;
  int YZ=Y*Z; int c[3]={x,y,z},L[3]={X,Y,Z},st[3]={YZ,Z,1};
  auto nx=[&](int*c,int i,int b,int sg){return sg>0?(c[b]+1<L[b]?i+st[b]:i-(L[b]-1)*st[b]):(c[b]?i-st[b]:i+(L[b]-1)*st[b]);};
  int j=nx(c,i,a,1); int ei=m[i]?1+s[i]:0,ej=m[j]?1+s[j]:0; if(ei==ej){ return; }
  int c2[3]={x,y,z}; c2[a]=c[a]+1<L[a]?c[a]+1:0; int d=0;
  for(int b=0;b<3;b++)for(int sg=-1;sg<2;sg+=2){ if(!(b==a&&sg==1)){int k=nx(c,i,b,sg);int e=m[k]?1+s[k]:0;d+=(e==ei)-(e==ej);} if(!(b==a&&sg==-1)){int k=nx(c2,j,b,sg);int e=m[k]?1+s[k]:0;d+=(e==ej)-(e==ei);} }
  if(!J)d=0; int k,rn=r[i]; if(d&1){rn=1-r[i];k=(d-r[i]+rn)/2;}else k=d/2; if(k>3||k<-3)return;
  int G=PAY[k+3][g[i]]; if(G==255)return; g[i]=G;r[i]=rn; u8 u=m[i];m[i]=m[j];m[j]=u;u=s[i];s[i]=s[j];s[j]=u; nh[0]++; }
static uint64_t S[2]={1,2}; static inline uint64_t rn(){uint64_t a=S[0],b=S[1];S[0]=b;a^=a<<23;S[1]=a^b^(a>>17)^(b>>26);return S[1]+b;}
static inline double U(){return (rn()>>11)*0x1p-53;}
extern "C" void seed(uint64_t a){S[0]=a*0x9E3779B97F4A7C15ULL+1;S[1]=a^0xD1B54A32D192ED03ULL;for(int i=0;i<20;i++)rn();}
// Pulses: through the face where direction b enters, in a window (two transverse coordinates), places b are filled with density PD[b], share PU[b] up.
// OUT[b]: signals in direction b that arrive at the opposite face inside the same window, by colour.
static double PD[6],PU[6];static int WN[6][4];static long OUT[6][2];
extern "C" void pulse(int b,double d,double u,int a0,int a1,int c0,int c1){PD[b]=d;PU[b]=u;WN[b][0]=a0;WN[b][1]=a1;WN[b][2]=c0;WN[b][3]=c1;}
extern "C" void out(long*o){for(int b=0;b<6;b++)for(int k=0;k<2;k++){o[2*b+k]=OUT[b][k];OUT[b][k]=0;}}
// open=2: only the colours of signals that cross the box face are drawn again (a box in a larger random world).  open=1: particles that enter through the box faces are fresh random ones (gas density n, signal density ps per place, share up pu)
extern "C" long run(int X,int Y,int Z,int t0,int T,u8*m,u8*s,u8*r,u8*g,u8*p,u8*c,int J,int H,int inv,int open,double n,double ps,double pu){
 init(); long N=(long)X*Y*Z,nf[1]={0},nh[1]={0}; std::vector<u8> G(N),P(N),C(N); int YZ=Y*Z;
 for(int q=0;q<T;q++){ int t=inv?t0-1-q:t0+q;
  auto mv=[&](int dir){ // dir=+1 forward streaming
   #define PULL(b,j) {ng|=g[j]&(1<<b);np|=p[j]&(1<<b);nc|=c[j]&(1<<b);}
   for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){int i=x*YZ+y*Z+z;
    int xp=(x+1<X?i+YZ:i-(X-1)*YZ),xm=(x?i-YZ:i+(X-1)*YZ),yp=(y+1<Y?i+Z:i-(Y-1)*Z),ym=(y?i-Z:i+(Y-1)*Z),zp=(z+1<Z?i+1:i-(Z-1)),zm=(z?i-1:i+Z-1);
    int ng=0,np=0,nc=0; if(dir>0){PULL(0,xm)PULL(1,xp)PULL(2,ym)PULL(3,yp)PULL(4,zm)PULL(5,zp)}else{PULL(0,xp)PULL(1,xm)PULL(2,yp)PULL(3,ym)PULL(4,zp)PULL(5,zm)}
    if(open==2){int e=(x==0)|((x==X-1)<<1)|((y==0)<<2)|((y==Y-1)<<3)|((z==0)<<4)|((z==Z-1)<<5);
      if(e)for(int b=0;b<6;b++)if((e>>b&1)&&(np>>b&1)){int k=1<<b;nc&=~k;if(U()<pu)nc|=k;}}
    if(open==1){int e=(x==0)|((x==X-1)<<1)|((y==0)<<2)|((y==Y-1)<<3)|((z==0)<<4)|((z==Z-1)<<5);
      if(e)for(int b=0;b<6;b++)if(e>>b&1){int k=1<<b;ng&=~k;np&=~k;nc&=~k;if(U()<n)ng|=k;if(U()<ps){np|=k;if(U()<pu)nc|=k;}}
      if(e)for(int b=0;b<6;b++){int u=b<2?y:x,v=b<4?z:y; if(u<WN[b][0]||u>=WN[b][1]||v<WN[b][2]||v>=WN[b][3])continue; int k=1<<b;
        if((e>>b&1)&&PD[b]>0){np&=~k;nc&=~k;if(U()<PD[b]){np|=k;if(U()<PU[b])nc|=k;}}
        if((e>>(b^1)&1)&&(np&k))OUT[b][(nc>>b)&1]++;}}
    G[i]=ng;P[i]=np;C[i]=nc;}
   memcpy(g,G.data(),N);memcpy(p,P.data(),N);memcpy(c,C.data(),N);};
  if(inv)mv(-1);
  if(H&&inv)for(int h=3;h>=0;h--)for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){int i=x*YZ+y*Z+z;hop(i,x,y,z,X,Y,Z,t%3,h,m,s,r,g,J,nh);}
  for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){int i=x*YZ+y*Z+z; cell(i,x,y,z,X,Y,Z,((x+y+z+t)&1)==0,m,s,r,g,p,c,J,inv,nf);}
  if(H&&!inv)for(int h=0;h<4;h++)for(int x=0;x<X;x++)for(int y=0;y<Y;y++)for(int z=0;z<Z;z++){int i=x*YZ+y*Z+z;hop(i,x,y,z,X,Y,Z,t%3,h,m,s,r,g,J,nh);}
  if(!inv)mv(1);
 } return nf[0]; }
