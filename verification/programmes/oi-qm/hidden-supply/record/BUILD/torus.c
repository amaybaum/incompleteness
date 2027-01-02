#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
static uint64_t s[2]={123456789,987654321};static inline uint64_t rn(){uint64_t a=s[0],b=s[1];s[0]=b;a^=a<<23;s[1]=a^b^(a>>17)^(b>>26);return s[1]+b;}
static inline int coin(double p){return (rn()>>11)*(1.0/9007199254740992.0)<p;}
typedef struct{int d,a,b;}P;static P pr[4000000];static int cx[4000],cy[4000],ct[4000],used[4000];
static int cmp(const void*a,const void*b){return ((P*)a)->d-((P*)b)->d;}
static int m(int d,int L){d=((d%L)+L)%L;return d>L/2?d-L:d;}
int main(int c,char**v){double e=atof(v[1]);long N=atol(v[2]);printf("T1 e=%g:",e);
 int L0=c>4?atoi(v[4]):3,L1=c>4?L0:9;for(int L=L0;L<=L1;L+=2){int T=c>3&&atoi(v[3])?atoi(v[3]):2*L;long fail=0,n;for(n=0;n<N&&fail<400;n++){static int h[9][9],w[9][9],last[9][9];memset(h,0,sizeof h);memset(w,0,sizeof w);memset(last,0,sizeof last);int k=0;
  for(int t=0;t<=T;t++){for(int x=0;x<L;x++)for(int y=0;y<L;y++)if(t<T){h[x][y]^=coin(e);w[x][y]^=coin(e);}
   for(int x=0;x<L;x++)for(int y=0;y<L;y++){int z=h[x][y]^h[(x+L-1)%L][y]^w[x][y]^w[x][(y+L-1)%L]^(t<T?coin(e):0);if(z!=last[x][y]){cx[k]=x;cy[k]=y;ct[k++]=t;}last[x][y]=z;}}
  int W1=0,W2=0;for(int y=0;y<L;y++){W1^=h[L-1][y];W2^=w[y][L-1];}
  int q=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){pr[q].d=abs(m(cx[i]-cx[j],L))+abs(m(cy[i]-cy[j],L))+abs(ct[i]-ct[j]);pr[q].a=i;pr[q++].b=j;}
  qsort(pr,q,sizeof(P),cmp);memset(used,0,sizeof(int)*(k+1));
  for(int i=0;i<q;i++){int a=pr[i].a,b=pr[i].b;if(used[a]||used[b])continue;used[a]=used[b]=1;int d=m(cx[b]-cx[a],L),f=m(cy[b]-cy[a],L);if(cx[a]+d<0||cx[a]+d>=L)W1^=1;if(cy[a]+f<0||cy[a]+f>=L)W2^=1;}
  fail+=(W1||W2);}
  printf("  L=%d life %.3g (%ld/%ld)",L,fail?(double)T*n/fail:1.0*T*n,fail,n);fflush(stdout);}
 printf("\n");}
