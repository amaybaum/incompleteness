// finite law with hidden energy register. dem q T Dfac steps
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>

#define L 32
#define N (L*L*L)
typedef int64_t I;static uint64_t S=77;
static double U(){S+=0x9e3779b97f4a7c15ULL;uint64_t z=S;z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;z^=z>>31;return((z>>11)+.5)/9007199254740992.;}
static int q;static double*cs,*sn;static I*tab,Dm;static int nbr[N][6];static long ref=0,moves=0;
static int cen(const int*x,int n){double a=0,b=0;for(int i=0;i<6;i++){int v=x[nbr[n][i]];a+=cs[v];b+=sn[v];}if(a*a+b*b<1e-18)return -1;return (int)(((I)llround(2*atan2(b,a)*q/(2*M_PI))%q+q)%q);}
static I h(const int*x,int n,int v){I e=0;for(int i=0;i<6;i++)e+=tab[(x[nbr[n][i]]-v+q)%q];return e;}
static void st(int**y,int**x,I*D){int*a=*y,*b=*x;for(int n=0;n<N;n++){int c=cen(b,n);if(c<0)continue;int v=(c-a[n]+q)%q;I e=D[n]+h(b,n,a[n])-h(b,n,v);moves++;if(e>=0&&e<=Dm){a[n]=v;D[n]=e;}else ref++;}*y=b;*x=a;}
static I Etot(int*y,int*x,I*D,I*vis){I e=0,s=0;for(int n=0;n<N;n++)e+=h(x,n,y[n]),s+=D[n];*vis=e;return e+s;}
static double Pt(int*y,int*x){double p=0;for(int n=0;n<N;n++)for(int i=0;i<6;i++)p+=sn[(x[nbr[n][i]]-y[n]+q)%q];return p;}
int main(int c,char**v){q=atoi(v[1]);double T=atof(v[2]),K=(double)q*q/8;double Df=atof(v[3]);int steps=atoi(v[4]);Dm=(I)(K*T*Df);
 cs=malloc(8*q);sn=malloc(8*q);tab=malloc(8*q);for(int j=0;j<q;j++){double a=2*M_PI*j/q;cs[j]=cos(a);sn[j]=sin(a);}for(int j=0;j<=q/2;j++)tab[j]=tab[(q-j)%q]=llround(K*(1-cs[j]));
 for(int n=0;n<N;n++){int i=n%L,j=n/L%L,k=n/L/L;for(int s=0;s<2;s++){int d=s?1:L-1;nbr[n][s]=k*L*L+j*L+(i+d)%L;nbr[n][2+s]=k*L*L+(j+d)%L*L+i;nbr[n][4+s]=(k+d)%L*L*L+j*L+i;}}
 int*x=calloc(N,4),*y=calloc(N,4),*X=malloc(4*N),*Y=malloc(4*N);I*D=malloc(8*N),*G=malloc(8*N);
 for(int n=0;n<N;n++){double u;do u=-log(U());while(u>Df&&Df>0);D[n]=Df>0?(I)(u*K*T):0;}
 I keep=Dm;
 for(int w=0;w<20;w++){for(int r=0;r<2;r++){for(int n=0;n<N;n++){double a=0,b=0;for(int i=0;i<6;i++)a+=cs[x[nbr[n][i]]],b+=sn[x[nbr[n][i]]];double t=atan2(b,a)+sqrt(T/hypot(a,b))*sqrt(-2*log(U()))*cos(2*M_PI*U());y[n]=(int)((llround(t*q/(2*M_PI))%q+q)%q);}int*t=y;y=x;x=t;}
  if(w<19)for(int r=0;r<9+w%4;r++)st(&y,&x,D);}
 double k=4*M_PI/L,w0=acos((2+cos(k))/3),A=.2;for(int n=0;n<N;n++){double p=A*cos(k*(n%L)),r=A*cos(k*(n%L)+w0);X[n]=(int)(((I)x[n]+llround(p*q/2/M_PI)+q)%q);Y[n]=(int)(((I)y[n]+llround(r*q/2/M_PI)+q)%q);G[n]=D[n];}
 if(c>5){double be=atof(v[5]);for(int n=0;n<N;n++)y[n]=(int)((y[n]-llround(be*q/2/M_PI)+q)%q);ref=moves=0;I a0,E=Etot(y,x,D,&a0);double p=Pt(y,x),pp=p;for(int t=1;t<=steps;t++){st(&y,&x,D);if(t%50==0){double z=Pt(y,x);printf(" t%d P/N %.5f rate %.2e\n",t,z/N,-log(z/pp)/50);pp=z;}}printf("q=%d boost %g P0/N %.5f refused %.6f total rate %.3e energy exact %d\n",q,be,p/N,(double)ref/moves,-log(pp/p)/steps,E==Etot(y,x,D,&a0));return 0;}ref=moves=0;I vi,vf;I E0=Etot(y,x,D,&vi);double P0=Pt(y,x);double sx=0,sy=0,sxx=0,sxy=0;int m=0;double first=0,last=0;
 int*xs=malloc(4*N),*ys=malloc(4*N);I*Ds=malloc(8*N);for(int n=0;n<N;n++)xs[n]=x[n],ys[n]=y[n],Ds[n]=D[n];
 for(int t=0;t<=steps;t++){
  {double pr[L]={0};for(int n=0;n<N;n++)pr[n%L]+=sn[((X[n]-x[n])%q+q)%q];double re=0,im=0;for(int i=0;i<L;i++)re+=pr[i]*cos(k*i),im-=pr[i]*sin(k*i);double a=hypot(re,im)/(N*A/2);if(t%2==0){double lg=log(a);sx+=t;sy+=lg;sxx+=(double)t*t;sxy+=t*lg;m++;}if(t==0)first=a;last=a;if(t==10||t==50||t==100||t==200)printf(" t%d amp %.4f;",t,a);}
  if(t<steps){st(&y,&x,D);st(&Y,&X,G);}}
 I E1=Etot(y,x,D,&vf);double sD=0;for(int n=0;n<N;n++)sD+=D[n];
 printf("\nq=%d T=%g Dmax/KT=%g: E_tot exact %d (vis/N %.4f->%.4f, register/N %.4f) refused %.5f  P/N %.6f->%.6f  amp %.4f->%.4f Gamma %.2e\n",q,T,Df,E0==E1,vi/K/N,vf/K/N,sD/K/N,(double)ref/moves,P0/N,Pt(y,x)/N,first,last,-(m*sxy-sx*sy)/(m*sxx-sx*sx));
 // run back: one-to-one check, base copy
 for(int t=0;t<steps;t++)st(&x,&y,D);int ok=1;for(int n=0;n<N;n++)ok&=xs[n]==x[n]&&ys[n]==y[n]&&Ds[n]==D[n];printf(" run backwards returns the start: %d\n",ok);}
