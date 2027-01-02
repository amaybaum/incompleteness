// S2 count. Every linear contact K on two carriers, with or without H. See FAMILY.md.
// A functional on N carriers = 2N bits (q1,p1,q2,p2,..). V = span of the visible marks at the end, written in the starting contents.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
typedef uint32_t u32; typedef uint8_t u8;
static int N; static u8 T[64][256]; static int nT;       // pull-back tables
static u32 canon(u8*v,int k){ // reduced echelon form, packed
  u8 b[4]; int r=0;
  for(int i=0;i<k;i++){ u8 x=v[i]; for(int j=0;j<r;j++){int hb=31-__builtin_clz(b[j]); if(x>>hb&1) x^=b[j];}
    if(x){ int hb=31-__builtin_clz(x); for(int j=0;j<r;j++) if(b[j]>>hb&1) b[j]^=x; b[r++]=x; } }
  for(int i=0;i<r;i++)for(int j=i+1;j<r;j++) if(b[j]>b[i]){u8 t=b[i];b[i]=b[j];b[j]=t;}
  u32 w=0; for(int i=0;i<r;i++) w|=(u32)b[i]<<(8*i); return w; }
#define HS (1<<21)
static u32 *hk; static u32 *ver; static u32 cur=0; static u32 *q; static int qn;
static int add(u32 w){ u32 h=(w*2654435761u)>>11; while(ver[h]==cur){ if(hk[h]==w) return 0; h=(h+1)&(HS-1);} ver[h]=cur;hk[h]=w;q[qn++]=w;return 1;}
static int bfs(void){ cur++; qn=0; u8 v[4]; for(int i=0;i<N;i++) v[i]=1<<2*i; add(canon(v,N));
  for(int i=0;i<qn;i++){ u32 w=q[i]; for(int t=0;t<nT;t++){ for(int j=0;j<4;j++) v[j]=T[t][w>>8*j&255]; add(canon(v,4)); } } return qn; }
static u8 K[4]; // rows: q1',p1',q2',p2' as functionals of (q1,p1,q2,p2)
static void setup(int n,int k,int withH){ N=n; nT=0;
  for(int b=0;b<4;b++) K[b]=k>>4*b&15;
  for(int i=0;i<n;i++)for(int j=0;j<n;j++) if(i!=j){ int pos[4]={2*i,2*i+1,2*j,2*j+1};
    for(int f=0;f<1<<2*n;f++){ int r=f; for(int b=0;b<4;b++) r&=~(1<<pos[b]);
      for(int b=0;b<4;b++) if(f>>pos[b]&1) for(int c=0;c<4;c++) if(K[b]>>c&1) r^=1<<pos[c]; T[nT][f]=r;} nT++; }
  if(withH) for(int i=0;i<n;i++){ for(int f=0;f<1<<2*n;f++){int a=f>>2*i&3; T[nT][f]=(f&~(3<<2*i))|((a>>1|(a&1)<<1)<<2*i);} nT++; } }
static int span(u32 w,u8*s){ int m=1; s[0]=0; for(int j=0;j<4;j++){u8 b=w>>8*j&255; if(!b)break; for(int i=0;i<m;i++) s[m+i]=s[i]^b; m*=2;} return m; }
// which functionals of the first nh carriers stand in V, up to blanks' q (U) or anything of blanks (N)
static void readout(u32 w,int nh,int known,u8*out,int*cnt){ u8 s[16]; int m=span(w,s); *cnt=0; int hm=(1<<2*nh)-1;
  for(int i=0;i<m;i++){ int bl=s[i]>>2*nh; int ok=known|| !(bl&0xAA); if(ok&&(s[i]&hm)) out[(*cnt)++]=s[i]&hm; } }
static int rank4(void){ u8 v[4]; memcpy(v,K,4); u32 w=canon(v,4); int r=0; while(r<4&&(w>>8*r&255))r++; return r; }
static u8 seen2[1<<12]; static u32 q2[1<<12];
static int notes(int f,int known){ // two carriers whose marks both equal f
  memset(seen2,0,sizeof seen2); int n=0; u32 a=1|4<<6; seen2[a]=1;q2[n++]=a; a=1|16<<6; seen2[a]=1;q2[n++]=a; a=4|16<<6; seen2[a]=1;q2[n++]=a;
  for(int i=0;i<n;i++){ int x=q2[i]&63,y=q2[i]>>6; int bx=x>>2,by=y>>2;
    if((x&3)==f&&(y&3)==f&&(known||(!(bx&0xA)&&!(by&0xA)))) return 1;
    for(int t=0;t<nT;t++){u32 b=T[t][x]|T[t][y]<<6; if(!seen2[b]){seen2[b]=1;q2[n++]=b;}} } return 0; }
int main(int argc,char**argv){ int withH=atoi(argv[1]),known=atoi(argv[2]); FILE*fo=fopen(argv[3],"w");
  hk=malloc(4*HS);ver=calloc(4,HS);q=malloc(4*HS);
  long c[6][2][2]; memset(c,0,sizeof c);
  for(int k=0;k<65536;k++){ setup(3,k,withH); int inv=rank4()==4;
    int R=bfs(); int A=0,J=0; u8 o[16];int m;
    for(int i=0;i<R;i++){ readout(q[i],1,known,o,&m); int s=0; for(int j=0;j<m;j++) s|=1<<o[j]; A|=s; if(__builtin_popcount(s)>=2) J=1; }
    int na=__builtin_popcount(A), verdict;
    if(na<2) verdict=0; else if(J||na==3) verdict=1; else {
      int third= !(A>>1&1)?1: !(A>>2&1)?2:3; int cmp=0;
      for(int nh=2;nh<=3&&!cmp;nh++) for(int i=0;i<R&&!cmp;i++){ readout(q[i],nh,known,o,&m);
        for(int j=0;j<m;j++){ int ok=1; for(int c=0;c<nh;c++){int p=o[j]>>2*c&3; if(p&&p!=third) ok=0;} if(ok) cmp=1; } }
      verdict=cmp?2:3; }
    int nt=0; if(na>=2){ int g=0; for(int f=1;f<4;f++) if(A>>f&1) g+=notes(f,known); nt=g>=2; }
    c[verdict][inv][nt]++;
    if(verdict==3) fprintf(fo,"%d %d %d %d\n",k,inv,nt,A);
  }
  const char*nm[]={"fewer than two questions","open: both answers or the third sum","open by comparison of halves","survivor up to 3 carriers"};
  printf("case %s, blanks' p %s\n",withH?"HK":"K",known?"known (N)":"unknown (U)");
  printf("%-40s %12s %12s %12s %12s\n","","1-1,notes","1-1,none","lossy,notes","lossy,none");
  for(int v=0;v<4;v++) printf("%-40s %12ld %12ld %12ld %12ld\n",nm[v],c[v][1][1],c[v][1][0],c[v][0][1],c[v][0][0]);
  fclose(fo); }
