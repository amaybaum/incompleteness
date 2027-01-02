// own implementation: one class only, stored as zigzag z[j]; even sites hold time t slice, alternate in-place update
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define W 2600
#define C 1500
typedef unsigned char u8; static u8 T[4][4],z[W],s0[W]; static unsigned long long X=99991; 
static unsigned R(){X=X*6364136223846793005ULL+1442695040888963407ULL;return X>>40;}
static void law(int g11,int g13,int g33,int g12,int g23,int g22,int g02){int a[4][4]={{0,1,g02,3},{1,g11,g12,g13},{g02,g12,g22,g23},{3,g13,g23,g33}};for(int i=0;i<4;i++)for(int j=0;j<4;j++)T[i][j]=a[i][j];}
static int lo=2,hi=W-3; static int tm; // tm even: next update odd sites
static void st(int k){while(k--){for(int j=(tm&1)?((lo+1)&~1):(lo|1);j<=hi;j+=2)z[j]=(T[z[j-1]][z[j+1]]+4-z[j])&3;tm++;}}
static void clr(){memset(z,0,W);tm=0;}
static void car(int m,int v){z[m]=v;z[m-1]=v;}   // m even at even time, right mover
// read passes of right movers at even site D at even times: z[D]==z[D-1]!=0
static int stream(const int*e,int n,int gap0,int sp,int D,int*o,int Tend){for(int i=0;i<n;i++)car(C-gap0-sp*i,e[i]);int m=0;for(int t=0;t<Tend;t+=2){ if(t>=72&&z[D]&&z[D-1]==z[D]&&m<400)o[m++]=z[D];st(2);}return m;}
static int delay(const int*e,int n,const int*o,int m,int last){if(m<last)return -1;for(int d=0;d<=8;d++){int g=1;for(int i=0;i<last&&g;i++)if(o[m-1-i]!=e[n-1-i-d])g=0;if(g)return d;}return -1;}
static int longt(const u8*s){int d0=-2;for(int r=0;r<3;r++){int e[20],o[400];for(int i=0;i<20;i++)e[i]=R()&1?1:3;memcpy(z,s,W);tm=0;int m=stream(e,20,110,24,C+60,o,110+24*19+100);int d=delay(e,20,o,m,12);if(d<0)return -1;if(d0==-2)d0=d;else if(d!=d0)return -1;}return d0;}
static int sup(int a,int b,int*l,int*h){*l=-1;for(int i=a;i<=b;i++)if(z[i]){if(*l<0)*l=i;*h=i;}return *l>=0;}
static int restwin(){u8 q[W];memcpy(q,z,W);int t=tm;st(12);int ok=1;for(int i=C-21;i<=C+28;i++)ok&=z[i]==q[i];memcpy(z,q,W);tm=t;return ok;}
int main(int c,char**v){char m=v[1][0];
 if(m=='b'){ // which patterns of 2 are one-delay bodies
  int laws[2][7]={{2,0,2,1,1,0,0},{2,0,2,1,3,0,0}};for(int k=0;k<2;k++){int*g=laws[k];law(g[0],g[1],g[2],g[3],g[4],g[5],g[6]);printf("law %s: delay by pattern of 2s:",k?"I5 g":"354");
   for(int b=1;b<256;b+=2)for(int al=0;al<1;al++){clr();for(int j=0;j<8;j++)if(b>>j&1)z[C+j]=2;memcpy(s0,z,W);st(12);if(memcmp(z,s0,W))continue;int d=longt(s0);if(d==0&&b>15)continue;if(d<0&&b>15)continue;for(int j=0;j<8;j++)if(b>>j)putchar(b>>j&1?'2':'.');printf(":%d ",d);}puts("");}
  for(int k=0;k<2;k++){int*g=laws[k];law(g[0],g[1],g[2],g[3],g[4],g[5],g[6]);for(int b=1;b<4;b+=2){int e[12],o[400];for(int i=0;i<12;i++)e[i]=R()&1?1:3;clr();for(int j=0;j<8;j++)if(b>>j&1)z[C+j]=2;int n=stream(e,12,110,24,C+60,o,500);printf(" %s pattern %s in ",k?"g":"354",b==1?"2":"22");for(int i=0;i<12;i++)printf("%d",e[i]);printf(" out ");for(int i=0;i<n;i++)printf("%d",o[i]);puts("");}}}
 if(m=='c'){law(2,0,2,1,1,0,0);lo=C-900;hi=C+900;long F=0,FL=0,U=0,other=0,dh[9]={0},big=0;
  for(int k=0;k<4096;k++){clr();for(int j=0;j<6;j++)z[C+j]=k>>(2*j)&3;memcpy(s0,z,W);st(72);int l,h,f=0,ot=0;if(sup(C-24,C+31,&l,&h)&&l>=C-21&&h<=C+28&&restwin()){int n=0,al=1;for(int i=l;i<=h;i++){n+=z[i]!=0;al&=z[i]==0||z[i]==2;}int w=h-l+1;int solid=al&&n==w,pair=al&&n==2;if((solid&&w>=2&&w<=4)||(pair&&w>=3&&w<=5))f=1;else ot=1;if((solid&&w>4)||(pair&&w>5))big++;}
   int d=longt(s0);F+=f;other+=ot;if(d>=0){if(f){FL++;dh[d]++;}else U+=d>0;}}
  printf("clouds 4096 formed(12-body list) %ld, formed&long %ld, other rest bodies %ld (of these longer strings/pairs %ld), long delay>=1 without body %ld; delays of formed:",F,FL,other,big,U);for(int i=0;i<9;i++)printf(" %ld",dh[i]);puts("");}
 if(m=='u'){law(2,0,2,1,1,0,0); // long streams, random even gaps, other parity
  for(int mode=0;mode<4;mode++){int bad=0,tot=0;for(int r=0;r<60;r++){clr();int b=r&1,al=r>>1&1;z[C+al]=2;z[C+al+1+b]=2;int st0=b?3:1;int e[60],n=60,pos=C-30;for(int i=0;i<n;i++){e[i]=R()&1?1:3;car(pos,e[i]);pos-=mode==0?14:mode==1?14+2*(R()%5):mode==2?4:2;if(pos<10){n=i+1;break;}}
    int o[400],k=0;for(int t=0;t<C+100;t+=2){if(z[C+60]&&z[C+59]==z[C+60])o[k++]=z[C+60];st(2);}tot++;int ok=k==n&&o[0]==st0;for(int i=1;i<n&&ok;i++)ok=o[i]==e[i-1];bad+=!ok;}printf("mode %d (0:14, 1:14..22, 2:4, 3:2) runs %d wrong %d\n",mode,tot,bad);}}
 if(m=='n'){law(2,0,2,1,1,0,0);lo=C-1000;hi=C+1000;int ts[]={0,72,200,400,640};for(int q=0;q<3;q++){double rho=q==0?.003:q==1?.01:.001;int N=1000;long al[5]={0},pf=0,lg=0,hit=0;for(int r=0;r<N;r++){clr();for(int i=C-1000;i<C+1000;i++)if(R()%100000<rho*100000)z[i]=1+R()%3;for(int j=-2;j<8;j++)z[C+j]=0;z[C]=z[C+1]=2;memcpy(s0,z,W);lg+=longt(s0)>0;memcpy(z,s0,W);tm=0;for(int k=0;k<5;k++){st(ts[k]-tm);/* an isolated 22 or 2.2 with >=3 blanks each side within C-60..C+30 */int f=0;for(int i=C-60;i<C+30&&!f;i++){int a=z[i]==2&&z[i+1]==2&&!z[i+2]&&!z[i+3]&&!z[i+4],b=z[i]==2&&!z[i+1]&&z[i+2]==2&&!z[i+3]&&!z[i+4]&&!z[i+5];if((a||b)&&!z[i-1]&&!z[i-2]&&!z[i-3])f=1;}al[k]+=f;}}
   printf("rho %.3f prepared 22, no signals: isolated two-cell body near start at t=0,72,200,400,640:",rho);for(int k=0;k<5;k++)printf(" %ld",al[k]);printf(" | long service %ld of %d\n",lg,N);}}
}
