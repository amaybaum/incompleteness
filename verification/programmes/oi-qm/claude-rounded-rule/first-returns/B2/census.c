#define NOMAIN
#include "hit.c"
int main(int ac,char**av){int A=atoi(av[1]);int C=L/2;hi[0]=hi[1]=hi[2]=L-4;lo[0]=lo[1]=lo[2]=3;clr();int q=2*A+1;long tot=1;for(int i=0;i<8;i++)tot*=q;int c0[4][3],c1[4][3],n0=0,n1=0;for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++){int*p=(i+j+k)&1?c1[n1++]:c0[n0++];p[0]=i;p[1]=j;p[2]=k;}
 long hot=0,st=0,tr=0,st1=0;long hd[80]={0};long multi=0;
 for(long n=0;n<tot;n++){clr();long m=n;int mx=0;for(int i=0;i<8;i++){int v=m%q-A;m/=q;if(abs(v)>mx)mx=abs(v);int*p=i<4?c0[i]:c1[i-4];if(v)put(i>=4,C+p[0],C+p[1],C+p[2],v);}
  if(hi[0]<0){st++;st1++;continue;}
  int h=0;for(int t=0;t<50;t++){step();shrink();int c=0;if((hi[0]-lo[0])>12||t<49){for(int i=lo[0];i<=hi[0]&&c<=60;i++)for(int j=lo[1];j<=hi[1]&&c<=60;j++)for(int k=lo[2];k<=hi[2];k++)c+=(a[I(i,j,k)]!=0)+(b[I(i,j,k)]!=0);}if(c>60){h=1;break;}}
  if(h){hot++;continue;}int w=0,d=0;for(int z=0;z<3;z++){if(hi[z]-lo[z]+1>w)w=hi[z]-lo[z]+1;if(C-lo[z]>d)d=C-lo[z];if(hi[z]-C-1>d)d=hi[z]-C-1;}
  if(d<=2){st++;if(mx<=1)st1++;}else{tr++;hd[d]++;if(w>4)multi++;}}
 printf("A=%d starts %ld hot %ld standing %ld (start |u|<=1: %ld) travelling %ld (of these leaving something behind or several pieces %ld); distance after 50 ticks:",A,tot,hot,st,st1,tr,multi);for(int d=0;d<80;d++)if(hd[d])printf(" %d:%ld",d,hd[d]);printf("\n");}
