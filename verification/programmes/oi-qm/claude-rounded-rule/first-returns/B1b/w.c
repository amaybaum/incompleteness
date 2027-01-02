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
static FILE*rf;
static void rpass(void){ // 3r of the coming step, projected on the three axes
 static int32_t *px,*py,*pz;if(!px){px=malloc(4*X);py=malloc(4*Y);pz=malloc(4*Z);}memset(px,0,4*X);memset(py,0,4*Y);memset(pz,0,4*Z);
 uint32_t cs[LN];memcpy(cs,st,sizeof st);double nz[4096];
 for(int z=0;z<Z;z++)for(int y=0;y<Y;y++){int32_t t=0;
  if(rule==2){noiserow(nz,cs,X);for(int x=0;x<X;x++){int r=(int)lrint(3*nz[x]);px[x]+=r;t+=r;}}
  else{ROWS(u16,a)static int16_t r[4096];
   #define R0(xm,xp) {u16 s=c[xm]+c[xp]+ym[x]+yp[x]+zm[x]+zp[x];u16 R=((uint32_t)(u16)(s+1)*43691u)>>17;r[x]=(int16_t)(3*R-s);}
   #define R3(xm,xp) {int16_t d=c[xm]+c[xp]+ym[x]+yp[x]+zm[x]+zp[x]-6*c[x];r[x]=3*(rl(c[xm],c[x])+rl(c[xp],c[x])+rl(ym[x],c[x])+rl(yp[x],c[x])+rl(zm[x],c[x])+rl(zp[x],c[x]))-d;}
   if(rule==0){int x=0;R0(X-1,1);for(x=1;x<X-1;x++)R0(x-1,x+1);x=X-1;R0(X-2,0);}else{int x=0;R3(X-1,1);for(x=1;x<X-1;x++)R3(x-1,x+1);x=X-1;R3(X-2,0);}
   for(int x=0;x<X;x++){px[x]+=r[x];t+=r[x];}}
  py[y]+=t;pz[z]+=t;}
 fwrite(px,4,X,rf);fwrite(py,4,Y,rf);fwrite(pz,4,Z,rf);}
static double hit(double*lim,int n,double*fr){long k[8]={0};for(int j=0;j<n;j++){int L=(int)lim[j];long c=0;for(long i=0;i<V;i++){int d=(int)a[i]-q/2;d=d<0?-d:d;c+=d>=L;}k[j]=c;fr[j]=(double)c/V;}return 0;}
int main(int c,char**v){ // rule X Y Z q B w seed minPer maxPer perMeas ret [rfile ticks]
 rule=atoi(v[1]);X=atoi(v[2]);Y=atoi(v[3]);Z=atoi(v[4]);q=atoi(v[5]);B=atof(v[6]);w=atoi(v[7]);seed=atol(v[8]);double minP=atof(v[9]),maxP=atof(v[10]);int pm=atoi(v[11]);int ret=atoi(v[12]);
 V=(long)X*Y*Z;sm=seed*1000003ull+17;for(int i=0;i<20;i++)rs();for(int i=0;i<LN;i++)st[i]=rs()|1;
 double k=2*M_PI/X;wx=acos((cos(k)+2)/3);double T=2*M_PI/wx;double ph=2*M_PI*(rs()>>11)/9007199254740992.0;
 if(isint()){a=malloc(2*V);b=malloc(2*V);}else{A_=malloc(8*V);B_=malloc(8*V);}
 for(int i=0;i<2;i++){Pxy[i]=malloc(8L*X*Y);Pxz[i]=malloc(8L*X*Z);Pyz[i]=malloc(8L*Y*Z);}
 for(int s=0;s<2;s++)for(long i=0;i<V;i++){int x=i%X;double u=B*cos(k*x+ph+(s?wx:0));if(rule!=1||w)u=floor(u+0.5);if(w)u+=(int)(rs()%(2*w+1))-w;if(isint())(s?b:a)[i]=(u16)(q/2+(int)u);else(s?B_:A_)[i]=u;}
 u16*ia=0,*ib=0;if(ret&&isint()){ia=malloc(2*V);ib=malloc(2*V);memcpy(ia,a,2*V);memcpy(ib,b,2*V);}
 double u2,mx,e0=etot(&u2,&mx);meas();cd a0=ar;cd x0[6];memcpy(x0,axm,sizeof x0);double L0=El,Z0=E0m;
 printf("H rule %d box %d %d %d q %d B %g w %d seed %ld T %.3f a0 %.5f Etot %.6g Elong %.6g E1 %.6g u2 %.4g\n",rule,X,Y,Z,q,B,w,seed,T,cabs(a0),e0,L0,E1m,u2);
 long t=0,th=-1,tu=-1;double tc=-1,pd=0,pt=0;int im=(int)(T/pm);if(im<1)im=1;long tmax=(long)(maxP*T+.5),tmin=(long)(minP*T+.5);double nextp=1;
 if(c>13){rf=fopen(v[13],"wb");tmax=atol(v[14]);tmin=tmax;im=1<<30;}
 while(t<tmax&&(tc<0||t<tmin)){long n=im;if(t+n>tmax)n=tmax-t;for(long i=0;i<n;i++){if(rf)rpass();step();}t+=n;
  if(getenv("QW")&&!(th>0&&tu>0)){double lim[1]={0.95*q/2},fr[1];hit(lim,1,fr);if(th<0&&fr[0]>0){th=t;printf("Q hit %ld u2 %.4g\n",t,etot(&u2,&mx)*0+u2);}if(tu<0&&fr[0]>0.04){tu=t;meas();printf("Q uniform %ld a/a0 %.4f\n",t,cabs(ar)/cabs(a0));}}
  meas();cd id=a0*cexp(-I*fmod(wx*t,2*M_PI));double d=cabs(ar/id-1);if(tc<0&&d>0.5)tc=pt+(0.5-pd)/(d-pd)*(t-pt);pd=d;pt=t;
  if(t/T>=nextp-1e-9||t>=tmax){double s=0;int nm=0;for(int i=1;i<6;i++){if((i>1&&Y==1)||(i>1&&(X!=Y||X!=Z)))break;s+=pow(cabs(axm[i]-x0[i]*cexp(-I*wx*t)),2);nm++;}
   printf("P %.4f d %.5f re %.5f im %.5f da2oth %.6g El %.6g E1 %.6g E0 %.6g\n",t/T,d,creal(ar/id),cimag(ar/id),nm?s/nm:0,El,E1m,E0m);while(nextp<=t/T+1e-9)nextp*=sqrt(2.);}}
 double u2e,e1=etot(&u2e,&mx);if(getenv("DUMP")){FILE*f=fopen(getenv("DUMP"),"wb");fwrite(a,2,V,f);fwrite(b,2,V,f);fclose(f);} double um=Um,us=Us;int ok=-1;long tf=t;
 if(ret&&isint()){u16*z=a;a=b;b=z;for(long i=0;i<tf;i++)step();ok=!memcmp(a,ib,2*V)&&!memcmp(b,ia,2*V);}
 printf("F tcross %.2f N %.4f Nx %.4f tend %ld nper %.3f heat %.6g u2 %.5g max %g Etot %.8g mean %.3f stag %.3f ret %d\n",tc,tc<0?-1:tc/T,tc<0?-1:tc/(X*sqrt(3.)),tf,tf/T,(e1-e0)/((double)V*tf),u2e,mx,e1,um,us,ok);
}
