#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef uint32_t u32; typedef uint16_t u16;
static int N,nT; static u16 T[12][512];
#define HB (1<<22)
static u32 *hk,*ver,*q,cur=0; static int qn,CAP; static int *dep;
static int add(u32 w,int d){u32 h=(w*2654435761u)>>10; while(ver[h]==cur){if(hk[h]==w)return 0;h=(h+1)&(HB-1);} ver[h]=cur;hk[h]=w;dep[qn]=d;q[qn++]=w;return 1;}
static u32 canon(u32*v,int k){u32 b[3];int r=0; for(int i=0;i<k;i++){u32 x=v[i]; for(int j=0;j<r;j++){int hb=31-__builtin_clz(b[j]); if(x>>hb&1)x^=b[j];}
  if(x){int hb=31-__builtin_clz(x); for(int j=0;j<r;j++) if(b[j]>>hb&1)b[j]^=x; b[r++]=x;}}
  for(int i=0;i<r;i++)for(int j=i+1;j<r;j++)if(b[j]>b[i]){u32 t=b[i];b[i]=b[j];b[j]=t;} u32 w=0;for(int i=0;i<r;i++)w|=b[i]<<9*i;return w;}
static u32 K[6]; // rows q1' p1' r1' q2' p2' r2'
static void setup(int n){N=n;nT=0; for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){int pos[6]={3*i,3*i+1,3*i+2,3*j,3*j+1,3*j+2};
   for(int f=0;f<1<<3*n;f++){int r=f; for(int b=0;b<6;b++)r&=~(1<<pos[b]); for(int b=0;b<6;b++)if(f>>pos[b]&1)for(int c=0;c<6;c++)if(K[b]>>c&1)r^=1<<pos[c]; T[nT][f]=r;}nT++;}
  for(int i=0;i<n;i++){for(int f=0;f<1<<3*n;f++){int a=f>>3*i&7;T[nT][f]=(f&~(7<<3*i))|((a>>1&1)|(a&1)<<1|(a&4))<<3*i;}nT++;}}
static int hit(u32 w){ u32 s[8];int m=1;s[0]=0;for(int j=0;j<3;j++){u32 b=w>>9*j&511;if(!b)break;for(int i=0;i<m;i++)s[m+i]=s[i]^b;m*=2;}
  for(int i=1;i<m;i++){int ok=0,bad=0; for(int c=0;c<N;c++){int a=s[i]>>3*c&7; if(a==3)ok=1; else if(a>1)bad=1;} if(ok&&!bad)return 1;} return 0;}
static int test(int n,int cap){ setup(n);cur++;qn=0;u32 v[3];for(int i=0;i<n;i++)v[i]=1u<<3*i;add(canon(v,n),0);
  for(int i=0;i<qn;i++){ if(hit(q[i]))return dep[i]; if(qn>cap)return -2; for(int t=0;t<nT;t++){for(int j=0;j<3;j++)v[j]=T[t][q[i]>>9*j&511];add(canon(v,3),dep[i]+1);}} return -1;}
int main(){ hk=malloc(4*HB);ver=calloc(4,HB);q=malloc(4*HB);dep=malloc(4*HB);
  long tot=0,h2[40]={0},h3[40]={0},und=0,sur=0; FILE*fo=fopen("lin3_surv.txt","w");
  int hp[4]={1,2,4,5}; // positions of p1 r1 p2 r2
  K[0]=1;K[3]=1|8;
  for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(b!=a)for(int c=1;c<16;c++)if(c!=a&&c!=b&&c!=(a^b))for(int d=1;d<16;d++){ int sp=0; for(int m=0;m<8;m++) if(d==((m&1?a:0)^(m&2?b:0)^(m&4?c:0)))sp=1; if(sp)continue;
   int hh[4]={a,b,c,d}; for(int z=0;z<256;z++){ for(int i=0;i<4;i++){u32 r=(z>>2*i&1)|((z>>(2*i+1)&1)<<3); for(int j=0;j<4;j++)if(hh[i]>>j&1)r|=1u<<hp[j]; K[hp[i]]=r;}
    tot++; int t=test(2,1000000); if(t>=0){h2[t]++;continue;} t=test(3,300000); if(t>=0){h3[t]++;} else {if(t==-2)und++;else sur++; fprintf(fo,"%d %d %d %d %d %d\n",a,b,c,d,z,t);} } }
  printf("laws %ld\nopen with 2 carriers, by number of contacts:",tot); for(int i=0;i<40;i++)if(h2[i])printf(" %d:%ld",i,h2[i]);
  printf("\nopen with 3 carriers:"); for(int i=0;i<40;i++)if(h3[i])printf(" %d:%ld",i,h3[i]); printf("\nsurvivors %ld undecided %ld\n",sur,und);fclose(fo);}
