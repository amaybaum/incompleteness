// B1b wave program. rule 0 rounded sum, 1 linear (double), 2 linear + iid noise {-1/3,0,1/3}, 3 rounding on links
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>
#include <complex.h>
typedef uint16_t u16; typedef double complex cd;
static int rule,X,Y,Z,q; static long V; static double B; static int w; static long seed;
static u16 *a,*b; static double *A_,*B_; // a = slice t, b = slice t-1
static uint64_t sm; static uint64_t rs(void){uint64_t z=(sm+=0x9E3779B97F4A7C15ull);z=(z^(z>>30))*0xBF58476D1CE4E5B9ull;z=(z^(z>>27))*0x94D049BB133111EBull;return z^(z>>31);}
#define LN 32
static uint32_t st[LN];
static void noiserow(double*o,uint32_t*s,int n){for(int i=0;i<n;i+=LN){for(int j=0;j<LN;j++){uint32_t x=s[j];x^=x<<13;x^=x>>17;x^=x<<5;s[j]=x;} for(int j=0;j<LN&&i+j<n;j++)o[i+j]=((int)(((s[j]>>16)*3u)>>16)-1)/3.0;}}
static inline u16 red(uint16_t v,u16 Q){u16 t=v-Q;return t<v?t:v;}
static inline u16 f0(u16 s,u16 o,u16 Q){u16 n=s+1;u16 R=((uint32_t)n*43691u)>>17;u16 v=R+Q-o;v=red(v,Q);v=red(v,Q);return v;}
static inline int16_t rl(u16 y,u16 x){u16 n=(u16)(y-x+1+4098);return (int16_t)((u16)(((uint32_t)n*21846u)>>16))-1366;}
static inline u16 f3(u16 xm,u16 xp,u16 ym,u16 yp,u16 zm,u16 zp,u16 c,u16 o,u16 Q){
 u16 v=(u16)(2*c+3*Q-o+rl(xm,c)+rl(xp,c)+rl(ym,c)+rl(yp,c)+rl(zm,c)+rl(zp,c)); v=red(v,4*Q);v=red(v,2*Q);v=red(v,Q);return v;}
#define ROWS(T,arr) const T*c=arr+((long)z*Y+y)*X,*ym=arr+((long)z*Y+(y?y-1:Y-1))*X,*yp=arr+((long)z*Y+(y<Y-1?y+1:0))*X,*zm=arr+((long)(z?z-1:Z-1)*Y+y)*X,*zp=arr+((long)(z<Z-1?z+1:0)*Y+y)*X;
static void step(void){
 if(rule==0||rule==3){const u16 Q=q;
  for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){ROWS(u16,a) u16*restrict o=b+((long)z*Y+y)*X;
   if(rule==0){
    o[0]=f0(c[X-1]+c[1]+ym[0]+yp[0]+zm[0]+zp[0],o[0],Q);
    #pragma GCC ivdep
    for(int x=1;x<X-1;x++)o[x]=f0(c[x-1]+c[x+1]+ym[x]+yp[x]+zm[x]+zp[x],o[x],Q);
    int x=X-1;o[x]=f0(c[x-1]+c[0]+ym[x]+yp[x]+zm[x]+zp[x],o[x],Q);
   }else{
    o[0]=f3(c[X-1],c[1],ym[0],yp[0],zm[0],zp[0],c[0],o[0],Q);
    #pragma GCC ivdep
    for(int x=1;x<X-1;x++)o[x]=f3(c[x-1],c[x+1],ym[x],yp[x],zm[x],zp[x],c[x],o[x],Q);
    int x=X-1;o[x]=f3(c[x-1],c[0],ym[x],yp[x],zm[x],zp[x],c[x],o[x],Q);}
  } u16*t=a;a=b;b=t;}
 else{double nz[4096];memset(nz,0,sizeof nz);
  for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){ROWS(double,A_) double*restrict o=B_+((long)z*Y+y)*X; if(rule==2)noiserow(nz,st,X);
   o[0]=(c[X-1]+c[1]+ym[0]+yp[0]+zm[0]+zp[0])/3-o[0]+nz[0];
   #pragma GCC ivdep
   for(int x=1;x<X-1;x++)o[x]=(c[x-1]+c[x+1]+ym[x]+yp[x]+zm[x]+zp[x])*(1/3.)-o[x]+nz[x];
   int x=X-1;o[x]=(c[x-1]+c[0]+ym[x]+yp[x]+zm[x]+zp[x])/3-o[x]+nz[x];}
  double*t=A_;A_=B_;B_=t;}
}
static int isint(void){return rule==0||rule==3;}
static double *Pxy[2],*Pxz[2],*Pyz[2];
static void proj(void){int32_t row[4096];(void)row;
 for(int s=0;s<2;s++){memset(Pxy[s],0,8L*X*Y);memset(Pxz[s],0,8L*X*Z);memset(Pyz[s],0,8L*Y*Z);
  if(isint()){u16*f=s?b:a;static int32_t*ixy=0,*ixz=0;if(!ixy){ixy=malloc(4L*X*Y);ixz=malloc(4L*X*Z);}memset(ixy,0,4L*X*Y);memset(ixz,0,4L*X*Z);
   for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){u16*r=f+((long)z*Y+y)*X;int32_t*p=ixy+(long)y*X,*p2=ixz+(long)z*X;int32_t t=0;for(int x=0;x<X;x++){p[x]+=r[x];p2[x]+=r[x];t+=r[x];}Pyz[s][(long)z*Y+y]=t-(double)X*(q/2);}
   for(long i=0;i<(long)X*Y;i++)Pxy[s][i]=ixy[i]-(double)Z*(q/2);for(long i=0;i<(long)X*Z;i++)Pxz[s][i]=ixz[i]-(double)Y*(q/2);}
  else{double*f=s?B_:A_;for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){double*r=f+((long)z*Y+y)*X;double t=0;for(int x=0;x<X;x++){Pxy[s][(long)y*X+x]+=r[x];Pxz[s][(long)z*X+x]+=r[x];t+=r[x];}Pyz[s][(long)z*Y+y]=t;}}}}
static cd ft(double*P,int N1,int N2,int n1,int n2){cd s=0;static cd e1[8192];for(int i=0;i<N1;i++)e1[i]=cexp(-2*M_PI*I*n1*i/N1);for(int j=0;j<N2;j++){cd r=0;for(int i=0;i<N1;i++)r+=P[(long)j*N1+i]*e1[i];s+=r*cexp(-2*M_PI*I*n2*j/N2);}return s;}
static int mk[10][3]={{0,0,0},{1,0,0},{0,1,0},{0,0,1},{1,1,0},{1,-1,0},{1,0,1},{1,0,-1},{0,1,1},{0,1,-1}};
static double Um,Us; static cd ar; static double El,E0m,E1m; static double wx;
static double wk(int i,double*kk){double k1=2*M_PI*mk[i][0]/X,k2=2*M_PI*mk[i][1]/Y,k3=2*M_PI*mk[i][2]/Z;*kk=sqrt(k1*k1+k2*k2+k3*k3);return acos((cos(k1)+cos(k2)+cos(k3))/3);}
static cd amp(cd U1,cd U0,double om){return 2*(U1*cexp(-I*om)-U0)/(-2*I*sin(om));}
static cd axm[6]; // amplitudes of the six axis travelling modes
static void meas(void){proj();El=0;E0m=0;double k0=2*M_PI/X;
 for(int i=0;i<10;i++){if((mk[i][1]&&Y==1)||(mk[i][2]&&Z==1))continue;double kk,om=wk(i,&kk);if(kk>1.5*k0+1e-9)continue;cd U[2];
  for(int s=0;s<2;s++){if(mk[i][2]==0)U[s]=ft(Pxy[s],X,Y,mk[i][0],mk[i][1]);else if(mk[i][1]==0)U[s]=ft(Pxz[s],X,Z,mk[i][0],mk[i][2]);else U[s]=ft(Pyz[s],Y,Z,mk[i][1],mk[i][2]);}
  double e=(cabs(U[0])*cabs(U[0])+cabs(U[1])*cabs(U[1])-2*cos(om)*creal(U[0]*conj(U[1])))/V;
  if(i==0)E0m=e;else{El+=2*e;if(i==1)E1m=2*e;}
  if(i>=1&&i<=3){axm[2*i-2]=amp(U[0]/V,U[1]/V,om);axm[2*i-1]=amp(conj(U[0])/V,conj(U[1])/V,om);} }
 ar=axm[0];}
static double etot(double*u2,double*mx){double e=0,s2=0,m=0;double h=q/2;Um=Us=0;
 for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){double re=0,se=0,so=0;
  if(isint()){ROWS(u16,b)const u16*o=a+((long)z*Y+y)*X;for(int x=0;x<X;x++){double u=o[x]-h,p=c[x]-h,S=(int)c[x?x-1:X-1]+c[x<X-1?x+1:0]+ym[x]+yp[x]+zm[x]+zp[x]-6*h;re+=u*u+p*p-u*S/3;s2+=u*u;if(x&1)so+=u;else se+=u;if(fabs(u)>m)m=fabs(u);}}
  else{ROWS(double,B_)const double*o=A_+((long)z*Y+y)*X;for(int x=0;x<X;x++){double u=o[x],p=c[x],S=c[x?x-1:X-1]+c[x<X-1?x+1:0]+ym[x]+yp[x]+zm[x]+zp[x];re+=u*u+p*p-u*S/3;s2+=u*u;if(x&1)so+=u;else se+=u;if(fabs(u)>m)m=fabs(u);}}
  e+=re;Um+=se+so;Us+=((y+z)&1)?so-se:se-so;}
 Um/=V;Us/=V;*u2=s2/V;*mx=m;return e;}

static double *P,*Pp,*Qq,*Qp; // linear packet (cos, sin) at t and t-1
static void lin(double**now,double**old){A_=*now;B_=*old;int r=rule;rule=1;step();rule=r;*now=A_;*old=B_;}
static double ip(double*v,double*vp,int self,double*w_,double*wp){double e=0,h=q/2;
 for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){long o=((long)z*Y+y)*X;double re=0;
  #define SV(f) (f[o+xm]+f[o+xp]+f[oy+x]+f[oY+x]+f[oz+x]+f[oZ+x])
  long oy=((long)z*Y+(y?y-1:Y-1))*X,oY=((long)z*Y+(y<Y-1?y+1:0))*X,oz=((long)(z?z-1:Z-1)*Y+y)*X,oZ=((long)(z<Z-1?z+1:0)*Y+y)*X;
  for(int x=0;x<X;x++){int xm=x?x-1:X-1,xp=x<X-1?x+1:0;double u=self?w_[o+x]:a[o+x]-h,up=self?wp[o+x]:b[o+x]-h;re+=u*v[o+x]+up*vp[o+x]-u*SV(vp)/3;} e+=re;}
 return e;}
// note: sum u S'v is symmetric only for the pair at equal weight; the product used is u v + u' v' - (u S'v' ... )/3 averaged below
static double ip2(double*v,double*vp){double e=0,h=q/2;for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){long o=((long)z*Y+y)*X;double re=0;
  long oy=((long)z*Y+(y?y-1:Y-1))*X,oY=((long)z*Y+(y<Y-1?y+1:0))*X,oz=((long)(z?z-1:Z-1)*Y+y)*X,oZ=((long)(z<Z-1?z+1:0)*Y+y)*X;
  for(int x=0;x<X;x++){int xm=x?x-1:X-1,xp=x<X-1?x+1:0;re+=(b[o+x]-h)*SV(v);} e+=re;} return e/3;}
static double peak(int useP,double*frac){ // block-averaged (4^3) square, x profile; circular centroid of excess over median
 static double pr[1024];int nx=X/4;memset(pr,0,sizeof pr);double h=q/2;
 for(int z=0;z<Z;z+=4)for(int y=0;y<Y;y+=4)for(int x=0;x<X;x+=4){double m=0;for(int k=0;k<4;k++)for(int j=0;j<4;j++)for(int i=0;i<4;i++){long o=((long)(z+k)*Y+y+j)*X+x+i;m+=useP?P[o]:a[o]-h;}m/=64;pr[x/4]+=m*m;}
 double s[1024];memcpy(s,pr,sizeof s);for(int i=0;i<nx;i++)for(int j=i+1;j<nx;j++)if(s[j]<s[i]){double t=s[i];s[i]=s[j];s[j]=t;}double med=s[nx/4];cd c=0;double tot=0;
 for(int i=0;i<nx;i++){double g=pr[i]-med;if(g<0)g=0;c+=g*cexp(2*M_PI*I*(i+.375)/nx);tot+=g;}*frac=cabs(c)/tot;double p=carg(c)/(2*M_PI)*X;return p<0?p+X:p;}
int main(int c,char**v){ // X Y Z q B w seed lambda sigma ticks every
 rule=0;X=atoi(v[1]);Y=atoi(v[2]);Z=atoi(v[3]);q=atoi(v[4]);B=atof(v[5]);w=atoi(v[6]);seed=atol(v[7]);double lam=atof(v[8]),sg=atof(v[9]);int T=atoi(v[10]),ev=atoi(v[11]);
 V=(long)X*Y*Z;sm=seed*1000003ull+17;for(int i=0;i<20;i++)rs();a=malloc(2*V);b=malloc(2*V);double**pp[4]={&P,&Pp,&Qq,&Qp};for(int i=0;i<4;i++)*pp[i]=malloc(8*V);
 double k=2*M_PI/lam,om=acos((cos(k)+2)/3),vg=sin(k)/(3*sin(om));
 for(int s=0;s<2;s++)for(long i=0;i<V;i++){int x=i%X,y=(i/X)%Y,z=i/((long)X*Y);double dx=x-X/2+(s?vg:0),dy=y-Y/2,dz=z-Z/2;double e=B*exp(-(dx*dx+dy*dy+dz*dz)/(2*sg*sg)),f=k*(x-X/2)+(s?om:0);
   (s?Pp:P)[i]=e*cos(f);(s?Qp:Qq)[i]=e*sin(f);int u=floor(e*cos(f)+.5);if(w)u+=(int)(rs()%(2*w+1))-w;(s?b:a)[i]=(u16)(q/2+u);}
 u16*ia=malloc(2*V),*ib=malloc(2*V);memcpy(ia,a,2*V);memcpy(ib,b,2*V);
 double n0=ip(P,Pp,1,P,Pp),fw=1.66511*sg;double u2,mx,e0=etot(&u2,&mx);printf("H box %d %d %d q %d B %g w %d lam %g sigma %g vg %.4f Epacket %.6g Etot0 %.6g predicted d^2=%.4g t\n",X,Y,Z,q,B,w,lam,sg,vg,n0,e0,2/27./n0);
 for(int t=0;;){double c1=(ip(P,Pp,0,0,0)*2+0)/2,c2=ip(Qq,Qp,0,0,0); // symmetrise the cross term
   double s1=ip2(P,Pp),s2=ip2(Qq,Qp),d1=0,d2=0,h=q/2;for(long i=0;i<V;i++){double x=a[i]-h,y=b[i]-h;d1+=x*P[i]+y*Pp[i];d2+=x*Qq[i]+y*Qp[i];}
   c1=(c1+d1-s1)/2;c2=(c2+d2-s2)/2; double f1,f2,p1=peak(0,&f1),p2=peak(1,&f2),e=etot(&u2,&mx);
   printf("t %d own-lengths %.2f overlap %.4f %.4f d %.4f centre %.1f (sharp %.2f) linear %.1f (%.2f) heat %.5f u2 %.4g max %g\n",t,vg*t/fw,c1/n0,c2/n0,hypot(c1/n0-1,c2/n0),p1,f1,p2,f2,t?(e-e0)/((double)V*t):0,u2,mx);
   if(t>=T)break;for(int i=0;i<ev;i++){step();lin(&P,&Pp);lin(&Qq,&Qp);}t+=ev;}
 u16*z=a;a=b;b=z;for(int i=0;i<T;i++)step();printf("return %d\n",!memcmp(a,ib,2*V)&&!memcmp(b,ia,2*V));}
