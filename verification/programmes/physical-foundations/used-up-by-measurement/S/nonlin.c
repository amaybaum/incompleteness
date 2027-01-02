#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef uint32_t u32;
// state bits: q1=1,p1=2,q2=4,p2=8.  F packs the two final marks (2 bits) of each of the 16 starts.
static u32 hk[1<<18],ver[1<<18],q[1<<17],cur=0; static int dep[1<<17]; static int qn;
#define CAP 60000
static int add(u32 w,int d){u32 h=(w*2654435761u)>>14; while(ver[h]==cur){if(hk[h]==w)return 0;h=(h+1)&((1<<18)-1);} ver[h]=cur;hk[h]=w;dep[qn]=d;q[qn++]=w;return 1;}
static int open2(u32 F){ int c[4][4]; memset(c,0,sizeof c); for(int x=0;x<16;x++){int s=((x^x>>1)&1)|(((x>>2^x>>3)&1)<<1); c[s][F>>2*x&3]++;}
  for(int s=1;s<4;s++) if(memcmp(c[s],c[0],sizeof c[0])) return 1; return 0; }
static int open1(u32 F){ // carrier 2 is a blank: q2=0, p2 fair
  int c[2][4]; memset(c,0,sizeof c); for(int x=0;x<16;x++) if(!(x&4)) c[(x^x>>1)&1][F>>2*x&3]++; return memcmp(c[0],c[1],sizeof c[0])!=0; }
int main(){ int P[24][4],n=0; for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++){int d=6-a-b-c; if(a!=b&&b!=c&&a!=c&&d>=0&&d<4){P[n][0]=a;P[n][1]=b;P[n][2]=c;P[n][3]=d;n++;}}
  u32 F0=0; for(int x=0;x<16;x++) F0|=(u32)((x&1)|(x>>2&1)<<1)<<2*x;
  long ope=0,und=0,sur=0,single=0; long hist[32]={0}; int shown=0;
  for(int J=0;J<4;J++) for(int k=0;k<331776;k++){ int pk[4]={k%24,k/24%24,k/576%24,k/13824}; int m[4][16];
    for(int x=0;x<16;x++){ int q1=x&1,p1=x>>1&1,q2=x>>2&1,p2=x>>3&1;
      int h=P[pk[q1|q2<<1]][p1|p2<<1]; m[0][x]=q1|(h&1)<<1|(q1^q2)<<2|(h>>1)<<3;
      int h2=P[pk[q2|q1<<1]][p2|p1<<1]; m[1][x]=(q1^q2)|(h2>>1)<<1|q2<<2|(h2&1)<<3;
      m[2][x]=p1|(q1^(J>>p1&1))<<1|q2<<2|p2<<3; m[3][x]=q1|p1<<1|p2<<2|(q2^(J>>p2&1))<<3; }
    cur++; qn=0; add(F0,0); int v=-1,s1=0,d=0;
    for(int i=0;i<qn&&v<0;i++){ if(open2(q[i])||open1(q[i])){ v=1; s1=open1(q[i]); d=dep[i]; break; } if(qn>CAP){v=2;break;}
      for(int a=0;a<4;a++){u32 w=0; for(int x=0;x<16;x++) w|=(q[i]>>2*m[a][x]&3)<<2*x; add(w,dep[i]+1);} }
    if(v==1){ope++;single+=s1;hist[d]++;} else if(v==2){und++;} else {sur++;}
    if((v==2||v<0)&&shown<40){shown++;printf("  %s J=%d perms %d %d %d %d readings %d\n",v==2?"undecided":"survivor",J,pk[0],pk[1],pk[2],pk[3],qn);} }
  printf("laws %d: open %ld (of these by one half and a blank at the first hit: %ld), survivors %ld, undecided %ld\n",4*331776,ope,single,sur,und);
  printf("contacts used until open:"); for(int i=0;i<32;i++) if(hist[i]) printf(" %d:%ld",i,hist[i]); puts(""); }
