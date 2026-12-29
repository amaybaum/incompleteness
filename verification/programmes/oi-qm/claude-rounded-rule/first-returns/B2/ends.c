#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define L 100
#define I(x,y,z) (((x)*L+(y))*L+(z))
static int b0[L*L*L],b1[L*L*L],b2[L*L*L];static unsigned long long rs=88172645463325252ULL;static unsigned R(int n){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return (unsigned)((rs>>20)%n);}
int main(){int qs[5]={5,7,16,64,256},Ws[3]={2,4,7};for(int iq=0;iq<5;iq++)for(int cc=0;cc<2;cc++)for(int ia=0;ia<3;ia++)for(int iw=0;iw<3;iw++){int q=qs[iq],c=cc?q/2:0,W=Ws[iw];int A=ia==0?1:ia==1?3:q-1;if(A>q-1)continue;int n=0,sm=0;double mw=0;
 for(int r=0;r<20;r++){int*a=b0,*b=b1,*o=b2;for(int i=0;i<L*L*L;i++)a[i]=b[i]=o[i]=c;int M=L/2;for(int t=0;t<2;t++)for(int i=0;i<W;i++)for(int j=0;j<W;j++)for(int k=0;k<W;k++){int v=c?c+(int)R(2*A+1)-A:(int)R(A+1);v=((v%q)+q)%q;(t?b:a)[I(M+i,M+j,M+k)]=v;}
  int lo=M,hi=M+W-1;for(int t=0;t<40;t++){int l2=lo,h2=hi;for(int i=lo-1;i<=hi+1;i++)for(int j=lo-1;j<=hi+1;j++)for(int k=lo-1;k<=hi+1;k++){int p=I(i,j,k);int S=b[p+1]+b[p-1]+b[p+L]+b[p-L]+b[p+L*L]+b[p-L*L];int v=(S+1)/3-a[p];if(v<0)v+=q;if(v>=q)v-=q;o[p]=v;if(v!=c){if(i<l2)l2=i;if(j<l2)l2=j;if(k<l2)l2=k;if(i>h2)h2=i;if(j>h2)h2=j;if(k>h2)h2=k;}}lo=l2;hi=h2;int*h=a;a=b;b=o;o=h;}
  n++;mw+=hi-lo+1;if(hi-lo+1<=W+4)sm++;}
 printf("q=%d c=%d A=%d W=%d: small %d/20, edge speed %.2f\n",q,c,A,W,sm,(mw/n-W)/80);}}
