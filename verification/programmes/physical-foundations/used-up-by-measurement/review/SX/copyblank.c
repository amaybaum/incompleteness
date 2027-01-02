// One-to-one contacts on two two-bit carriers that copy the mark onto a BLANK: q2=0 -> q1'=q1, q2'=q1. Nothing asked for q2=1.
// 24*24*40320 = 23,224,320 laws, J = H (q,p change places). Test: two halves (q,p): agreement y_i fixed, q_i fair; or half + blank (q2=0, p2 fair).
// open = after some word the joint law of the two final marks depends on the agreements. Only two carriers are used here.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef uint32_t u32;
static u32 hk[1<<18],ver[1<<18],q[1<<18],cur=0; static int qn; static int dep[1<<18];
static int add(u32 w,int d){u32 h=(w*2654435761u)>>14; while(ver[h]==cur){if(hk[h]==w)return 0;h=(h+1)&((1<<18)-1);} ver[h]=cur;hk[h]=w;dep[qn]=d;q[qn++]=w;return 1;}
static u32 Sx[4],Bx[2]; // starts (as mask over doubled bits) by agreements
static inline int cnt(u32 F,u32 m,int v){ u32 a=(v&1)?F:~F, b=(v&2)?(F>>1):~(F>>1); return __builtin_popcount(a&b&m&0x55555555u);}
static int open2(u32 F){ for(int v=0;v<3;v++){int c=cnt(F,Sx[0],v); for(int s=1;s<4;s++) if(cnt(F,Sx[s],v)!=c) return 1;} 
  for(int v=0;v<3;v++) if(cnt(F,Bx[0],v)!=cnt(F,Bx[1],v)) return 1; return 0;}
int main(int argc,char**argv){
  for(int x=0;x<16;x++){int s=((x^x>>1)&1)|(((x>>2^x>>3)&1)<<1); Sx[s]|=1u<<2*x; if(!(x&4)) Bx[(x^x>>1)&1]|=1u<<2*x;}
  int P4[24][4],n=0; for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++){int d=6-a-b-c; if(a!=b&&b!=c&&a!=c&&d>=0&&d<4){int t[4]={a,b,c,d};memcpy(P4[n++],t,16);}}
  static int P8[40320][8]; int m=0; { int p[8]={0,1,2,3,4,5,6,7}; for(;;){ memcpy(P8[m++],p,32); int i=6; while(i>=0&&p[i]>p[i+1])i--; if(i<0)break; int j=7; while(p[j]<p[i])j--; int t=p[i];p[i]=p[j];p[j]=t; for(int a=i+1,b=7;a<b;a++,b--){t=p[a];p[a]=p[b];p[b]=t;} } }
  int part=atoi(argv[1]),parts=atoi(argv[2]);
  u32 F0=0; for(int x=0;x<16;x++) F0|=(u32)((x&1)|(x>>2&1)<<1)<<2*x;
  long tot=0,sur=0,und=0,cop=0; long hist[64]={0}; int shown=0; int sw[16],h1[16],h2[16];
  for(int x=0;x<16;x++){ sw[x]=(x>>2)|(x&3)<<2; h1[x]=(x&12)|(x>>1&1)|(x&1)<<1; h2[x]=(x&3)|(x>>3&1)<<2|(x>>2&1)<<3; }
  for(int a=part;a<576;a+=parts) for(int b=0;b<40320;b++){ int K[16],K2[16];
    for(int p=0;p<4;p++){ int x0=(p&1)<<1|(p>>1)<<3; int o=P4[a%24][p]; K[x0]=(o&1)<<1|(o>>1)<<3; o=P4[a/24][p]; K[x0|1]=5|(o&1)<<1|(o>>1)<<3; }
    for(int p=0;p<8;p++){ int x=4|(p&1)|(p>>1&1)<<1|(p>>2)<<3; int o=P8[b][p]; // outputs with marks 01 or 10
      int mk=o&1; K[x]=(mk?1:4)|(o>>1&1)<<1|(o>>2)<<3; }
    for(int x=0;x<16;x++) K2[x]=sw[K[sw[x]]];
    int *mv[4]={K,K2,h1,h2}; cur++; qn=0; add(F0,0); int v=-1,d=0;
    for(int i=0;i<qn&&v<0;i++){ if(open2(q[i])){v=1;d=dep[i];break;} if(qn>100000){v=2;break;}
      for(int t=0;t<4;t++){u32 w=0; for(int x=0;x<16;x++) w|=(q[i]>>2*mv[t][x]&3)<<2*x; add(w,dep[i]+1);} }
    tot++; if(v==1)hist[d<63?d:63]++; else { if(v==2)und++; else sur++; if(shown++<6){printf("%s:",v==2?"undecided":"survivor with two carriers");for(int x=0;x<16;x++)printf(" %d",K[x]);printf(" readings %d\n",qn);} } }
  printf("laws %ld survivors %ld undecided %ld ; contacts until open:",tot,sur,und); for(int i=0;i<64;i++)if(hist[i])printf(" %d:%ld",i,hist[i]); puts(""); }
