#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 30
#define N (L*L*L)
#define I(x,y,z) (((x)*L+(y))*L+(z))
static int fl3(int a){return a>=0?a/3:-((2-a)/3);}
static int A[N],B[N],C[N],a0[N],b0[N];
int main(){int M=14;int s0[2][2][2]={{{1,0},{0,-1}},{{1,-1},{1,0}}},s1[2][2][2]={{{0,0},{1,1}},{{-1,0},{-1,0}}};
 for(int l=0;l<2;l++)for(int d=-1;d<=1;d+=2)for(int i=-2;i<4;i++)for(int j=-2;j<4;j++)for(int k=-2;k<4;k++){
  memset(A,0,sizeof A);memset(B,0,sizeof B);for(int x=0;x<2;x++)for(int y=0;y<2;y++)for(int z=0;z<2;z++){A[I(M+x,M+y,M+z)]=s0[x][y][z];B[I(M+x,M+y,M+z)]=s1[x][y][z];}
  (l?B:A)[I(M+i,M+j,M+k)]+=d;memcpy(a0,A,sizeof A);memcpy(b0,B,sizeof B);int ns=0,big=0,per=0;
  for(int t=1;t<=400&&!big;t++){memset(C,0,sizeof C);
   for(int x=5;x<L-5;x++)for(int y=5;y<L-5;y++)for(int z=5;z<L-5;z++){int c=I(x,y,z);int S=B[c+1]+B[c-1]+B[c+L]+B[c-L]+B[c+L*L]+B[c-L*L];if(abs(S)>1)ns++;C[c]=fl3(S+1)-A[c];if(C[c]&&(x<8||y<8||z<8||x>L-9||y>L-9||z>L-9))big=1;}
   memcpy(A,B,sizeof A);memcpy(B,C,sizeof A);if(!memcmp(A,a0,sizeof A)&&!memcmp(B,b0,sizeof B)){per=t;break;}}
  if(!big&&ns){printf("slice %d change %+d at %d %d %d: S2 events per period %d period %d\n",l,d,i,j,k,ns,per);
   memcpy(A,a0,sizeof A);memcpy(B,b0,sizeof B);
   for(int t=0;t<per+1&&t<14;t++){printf("t%d:",t);for(int x=-3;x<5;x++)for(int y=-3;y<5;y++)for(int z=-3;z<5;z++){int c=I(M+x,M+y,M+z);if(A[c])printf(" (%d,%d,%d)%+d",x,y,z,A[c]);}
    printf("  R:");memset(C,0,sizeof C);for(int x=5;x<L-5;x++)for(int y=5;y<L-5;y++)for(int z=5;z<L-5;z++){int c=I(x,y,z);int S=B[c+1]+B[c-1]+B[c+L]+B[c-L]+B[c+L*L]+B[c-L*L];if(abs(S)>1)printf(" (%d,%d,%d)S%+d",x-M,y-M,z-M,S);C[c]=fl3(S+1)-A[c];}printf("\n");memcpy(A,B,sizeof A);memcpy(B,C,sizeof A);}}
 }}
