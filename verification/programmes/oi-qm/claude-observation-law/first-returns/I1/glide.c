#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define G 64
static int d; typedef struct{int x,y,z,v;}C;
static int g[3][G][G][G]; static int S(int a,int i,int j,int k){int s=g[a][i+1][j][k]+g[a][i-1][j][k]+g[a][i][j+1][k]+g[a][i][j-1][k];if(d==3)s+=g[a][i][j][k+1]+g[a][i][j][k-1];return s;}
int main(int c,char**v){d=atoi(v[1]);int A=atoi(v[2]);int sz=atoi(v[3]);int par=atoi(v[4]);int P=atoi(v[5]);
 int pos[64][4],n=0;int M=G/2;for(int i=0;i<sz;i++)for(int j=0;j<sz;j++)for(int k=0;k<(d==3?sz:1);k++){pos[n][0]=M+i;pos[n][1]=M+j;pos[n][2]=M+k;pos[n][3]=((i+j+k)%2!=par);n++;}
 long tot=1;for(int i=0;i<n;i++)tot*=2*A+1; long gl=0,br=0; long seen=0;
 for(long q=1;q<tot;q++){long z=q;int val[64];int f=0;for(int i=0;i<n;i++){val[i]=z%(2*A+1)-A;z/=2*A+1;if(!f&&val[i])f=val[i];} if(f<0)continue; seen++;
  int lo[3]={M,M,M},hi[3]={M+sz-1,M+sz-1,d==3?M+sz-1:M}; int e0=0,mx=0;
  int ol[3]={G,G,G};int cnt=0;for(int i=0;i<n;i++)if(val[i]){g[pos[i][3]][pos[i][0]][pos[i][1]][pos[i][2]]=val[i];cnt++;for(int p=0;p<3;p++)if(pos[i][p]<ol[p])ol[p]=pos[i][p];}
  int found=0;int t;for(t=2;t<=P+1;t++){int b=(t-2)%3,x=(t-1)%3,o=t%3;int nl[3]={G,G,G},nh[3]={0,0,0};
   for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)for(int k=lo[2]-(d==3);k<=hi[2]+(d==3);k++){int s=S(x,i,j,k);int w=s%d==0?s/d-g[b][i][j][k]:g[b][i][j][k];g[o][i][j][k]=w;if(w||g[x][i][j][k]||g[b][i][j][k]){if(i<nl[0])nl[0]=i;if(j<nl[1])nl[1]=j;if(k<nl[2])nl[2]=k;if(i>nh[0])nh[0]=i;if(j>nh[1])nh[1]=j;if(k>nh[2])nh[2]=k;}}
   int L2[3]={G,G,G},c2=0;for(int p=0;p<3;p++){if(nl[p]<lo[p])lo[p]=nl[p];if(nh[p]>hi[p])hi[p]=nh[p];}
   /* compare pair (x,o) with initial */
   for(int l=0;l<2;l++){int a=l?o:x;for(int i=lo[0];i<=hi[0];i++)for(int j=lo[1];j<=hi[1];j++)for(int k=lo[2];k<=hi[2];k++)if(g[a][i][j][k]){c2++;if(i<L2[0])L2[0]=i;if(j<L2[1])L2[1]=j;if(k<L2[2])L2[2]=k;}}
   if(c2==cnt){int ok=1,sh[3]={L2[0]-ol[0],L2[1]-ol[1],L2[2]-ol[2]};for(int i=0;i<n&&ok;i++)if(val[i]&&g[pos[i][3]?o:x][pos[i][0]+sh[0]][pos[i][1]+sh[1]][pos[i][2]+sh[2]]!=val[i])ok=0;
    if(ok){found=1;if(sh[0]||sh[1]||sh[2]){gl++;printf("G %d %d %d %d",t-1,sh[0],sh[1],sh[2]);for(int i=0;i<n;i++)if(val[i])printf(" %d,%d,%d,%d,%d",pos[i][3],pos[i][0]-M,pos[i][1]-M,pos[i][2]-M,val[i]);printf("\n");}else br++;break;}}
   if(hi[0]-lo[0]>40||hi[1]-lo[1]>40)break;
  }
  for(int a=0;a<3;a++)for(int i=lo[0]-1;i<=hi[0]+1;i++)for(int j=lo[1]-1;j<=hi[1]+1;j++)memset(&g[a][i][j][lo[2]-1],0,(hi[2]-lo[2]+3)*sizeof(int));
 }
 fprintf(stderr,"d=%d A=%d block %d class %d: states(mod sign) %ld gliders %ld breathers(period<=%d) %ld\n",d,A,sz,par,seen,gl,P,br);}
