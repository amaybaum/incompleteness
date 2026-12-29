#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
static uint64_t s=88172645463325252ULL;static inline uint64_t rn(){s^=s<<13;s^=s>>7;s^=s<<17;return s*2685821657736338717ULL;}
static inline double U(){return (rn()>>11)*(1.0/9007199254740992.0);}
static int B,Q;static int mt[8][8];
static int mul(int a,int b){int r=0;for(int i=0;i<B;i++)if(b>>i&1)r^=a<<i;int P=B==3?0xb:0x7;for(int i=2*B-2;i>=B;i--)if(r>>i&1)r^=P<<(i-B);return r;}
static int deg; /* coefficients 2 or 4 */
static inline int ev(int*c,int y){int r=0;for(int i=deg-1;i>=0;i--)r=mt[r][y]^c[i];return r;}
/* key: K[0]=x, then level1 coeffs, level2 coeffs */
static inline int blk(int*K,int i){int y=K[0];if(i&2)y=ev(K+1+deg,y);if(i&1)y=ev(K+1,y);return y&1;}
int main(){
 for(int cfg=0;cfg<3;cfg++){B=cfg==0?2:(cfg==1?3:2);deg=cfg<2?2:4;Q=1<<B;for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mt[a][b]=mul(a,b);
  int ne=1+2*deg;long tot=1;for(int i=0;i<ne;i++)tot*=Q;double base=0,worst=0;int we=0,wt=0,wd=0;double back=0;
  for(int el=-2;el<ne;el++)for(int t=1;t<4;t++)for(int d=1;d<Q;d++){if(el<0&&(t>1&&el==-1||d>1))continue;
   long h[16]={0};for(long z=0;z<tot;z++){int K[9];long y=z;for(int i=0;i<ne;i++){K[i]=y%Q;y/=Q;}int st=0;
     for(int i=0;i<4;i++){if(el>=0&&i==t)K[el]^=d;int j=i;if(el==-2&&i>=t)j=i-1;st|=blk(K,j)<<i;}h[st]++;}
   double tv=0;for(int i=0;i<16;i++)tv+=fabs(h[i]/(double)tot-1/16.);tv/=2;
   if(el==-1)base=tv;else if(el==-2){if(tv>back)back=tv;}else if(tv>worst){worst=tv;we=el;wt=t;wd=d;}}
  printf("S2 field %d, %d coefficients, %ld keys: no fault %.5f; worst single key flip %.5f (element %d, before block %d, change %d); CONTROL clock back %.5f\n",Q,deg,tot,base,worst,we,wt,wd,back);}
 /* cubic in GF(8), sampled */
 {B=3;deg=4;Q=8;for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mt[a][b]=mul(a,b);double w=0,b0=0;for(int el=-1;el<9;el++)for(int t=1;t<4;t++){long h[16]={0};int N=1<<21;for(int z=0;z<N;z++){uint64_t y=rn();int K[9],st=0;for(int i=0;i<9;i++){K[i]=y&7;y>>=3;}for(int i=0;i<4;i++){if(el>=0&&i==t)K[el]^=1;st|=blk(K,i)<<i;}h[st]++;}double tv=0;for(int i=0;i<16;i++)tv+=fabs(h[i]/(double)N-1/16.);tv/=2;if(el<0)b0=tv;else if(tv>w)w=tv;}
  printf("S2 field 8, 4 coefficients, sampled 2M: no fault %.5f, worst flip %.5f (sampling error about .001)\n",b0,w);}
 /* S1 : big field via random stream surrogate = real store in GF(2^16) k=4 */
 {static uint16_t lg[65536],ex[131072];int x=1;for(int i=0;i<65535;i++){ex[i]=ex[i+65535]=x;lg[x]=i;x<<=1;if(x&65536)x^=0x1100b;}
  #define M(a,b) ((a)&&(b)?ex[lg[a]+lg[b]]:0)
  for(int R=0;R<=4;R+=2)for(int d=1;d<=7;d+=2){int N=200000,ok=0,c=0;for(int z=0;z<N;z++){int K=rn()&65535,a[4],b[4];for(int i=0;i<4;i++){a[i]=rn()&65535;b[i]=rn()&65535;}int o[16];for(int i=0;i<16;i++){int y=K;for(int j=3;j>=0;j--)if(i>>j&1)y=M(a[j],y)^b[j];o[i]=y&1;}
     int g=1,g2=1;for(int i=0;i<d;i++){int gu=i<R?o[i]:(int)(rn()&1);if(gu!=o[i])g=0;if((i<R?o[i]:(int)(rn()&1))!=o[8+i])g2=0;}ok+=g;c+=g2;}
    printf("S1 memory %d, rewind %d: all foretold %.4f (paper %.4f); CONTROL no rewind %.4f (paper %.4f)\n",R,d,ok/(double)N,d<=R?1:pow(2,R-d),c/(double)N,pow(2,-d));}}
 /* S3 */
 for(int r=1;r<=5;r+=2)for(int ip=0;ip<3;ip++){double p=ip==0?0:(ip==1?.001:.01);int runs=2000;double wr=0,first=0,rep=0;for(int z=0;z<runs;z++){int c[5]={0};int f=-1;static char seen[2048];memset(seen,0,2048);
    for(int t=0;t<1000;t++){int mj;if(r==1)mj=c[0];else if(r==3)mj=(c[0]&c[1])|(c[0]&c[2])|(c[1]&c[2]);else{mj=0;for(int b=0;b<10;b++){int n=0;for(int j=0;j<5;j++)n+=c[j]>>b&1;if(n>=3)mj|=1<<b;}}
     if(mj!=t){wr++;if(f<0)f=t;}if(seen[mj])rep++;seen[mj]=1;int nx=(mj+1)&1023;for(int j=0;j<r;j++){c[j]=nx;for(int b=0;b<10;b++)if(p>0&&U()<p)c[j]^=1<<b;}}
    first+=f<0?1000:f;}
   printf("S3 copies %d p=%.3f: mean first wrong tick %.0f, ticks with a replayed block %.4f, runs of 1000\n",r,p,first/runs,rep/runs/1000);}
 /* S4 */
 for(int q=1;q<=3;q++){double p=.05;long n=0,N=4000000;for(long z=0;z<N;z++){int a=1;for(int i=0;i<q;i++)if(U()>=p)a=0;n+=a;}printf("S4 blocks per tick %d, skip .05: window left bare %.6f (paper %.6f)\n",q,n/(double)N,pow(p,q));}
 /* S5 */
 for(int ip=0;ip<2;ip++){double p=ip?.02:0;long N=4000000,ag=0,raw=0;for(long z=0;z<N;z++){int k=rn()&1;int s1=U()<p,s2=U()<p;int w=(s1?0:k)^(s2?0:k);raw+=s1!=s2;ag+=w&&k;}printf("S5 skip %.2f: raw key digit in waste %.5f (paper %.5f); waste=1 with key=1 in %.5f, with key=0 never\n",p,raw/(double)N,2*p*(1-p),ag/(double)N);}
}
