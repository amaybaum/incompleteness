// s d L T kappa f mode steps seed A back
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <stdint.h>
#include <complex.h>
#undef I
typedef long long I;static uint64_t st;static uint64_t r64(){uint64_t z=(st+=0x9e3779b97f4a7c15ULL);z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;z=(z^(z>>27))*0x94d049bb133111ebULL;return z^(z>>31);}
static double U(){return ((r64()>>11)+.5)/9007199254740992.;}static double G(){return sqrt(-2*log(U()))*cos(2*M_PI*U());}
static int d,L,N,f,mode,*nb;static I kap;static double T;
typedef __int128 J;static I *x,*y,*D,*E,*D2_,*E2_;static J *lab,*lab2;static I rej,cells,mx;
static inline J g(I e){if(e<=0)return 0;J r=1;for(int i=1;i<f;i++)r*=e;return r;}
static inline I fl(I a,I b){I q=a/b;return q*b>a?q-1:q;}
static void tick(){int z=2*d;for(int n=0;n<N;n++){I S=0,r0=x[nb[n*z]];for(int m=0;m<z;m++)S+=x[nb[n*z+m]]-r0;I Y=y[n]-r0;I a=S>z*Y?S-z*Y:z*Y-S;if(a>mx)mx=a;
  cells++;I p=S-z*Y,R=fl(2*S+d,2*d); // nearest to S/d
  if(mode==0){I R2=(2*S+d)%(2*d)==0&&((R+2*r0)&1)?R-1:R;y[n]=R2-Y+r0;continue;}
  if(mode<3){I Y2=R-Y,p2=S-z*Y2,D2=mode==1?D[n]+p+p2:0;I e2=E[n]+(p*p-p2*p2)/z+(mode==1?kap*(D[n]*D[n]-D2*D2):0);
   if(e2<0){rej++;D[n]=-D[n];}else{y[n]=Y2+r0;D[n]=D2;E[n]=e2;}continue;}
  // counting rule. K4 = z*energy budget: z*Eav = K - q^2 - z*kap*(pi-q)^2
  I pi=p+D[n],K=z*E[n]+p*p+z*kap*D[n]*D[n];double B=1+z*kap,c=z*kap*pi/B,A=K-(double)z*kap*pi*pi+B*c*c,w=sqrt(A/B)+1;
  I lo=(I)floor(c-w),hi=(I)ceil(c+w);
  I q0=lo+(((S-lo)%z)+z)%z,Q0=lo+(((-S-lo)%z)+z)%z;J aa=0,b=0,rk=-1;static J gb[100000];int nbn=0;
  #define W(q) g((K-(q)*(q)-z*kap*(pi-(q))*(pi-(q)))/z)
  for(I q=q0;q<=hi;q+=z){I e=K-q*q-z*kap*(pi-q)*(pi-q);if(q==p)rk=aa+lab[n];if(e>0)aa+=g(e/z);}
  for(I q=Q0;q<=hi;q+=z){I e=K-q*q-z*kap*(pi-q)*(pi-q);J v=e>0?g(e/z):0;gb[nbn++]=v;b+=v;}
  if(rk<0){printf("rank error\n");exit(1);}
  if(mode>3)rk=aa-1-rk;
  J r2=aa>=b?rk-(aa-b)/2:rk+(b-aa+(mode>3?0:1))/2;
  if(r2<0||r2>=b){rej++;D[n]=-D[n];continue;}
  int j=0;while(r2>=gb[j])r2-=gb[j++];I P=Q0+(I)j*z;lab[n]=gb[j]-1-r2;D[n]=pi-P;E[n]=(K-P*P-z*kap*(pi-P)*(pi-P))/z;y[n]=(S+P)/z+r0;}
 I*t=y;y=x;x=t;if(mode==5){t=D;D=D2_;D2_=t;t=E;E=E2_;E2_=t;J*u=lab;lab=lab2;lab2=u;}}
static void tot(double*e,double*eh,double*P){I a=0,b=0,c=0;int z=2*d;for(int n=0;n<N;n++){for(int m=0;m<z;m++){I u=x[nb[n*z+m]]-y[n];a+=u*u;c+=u;}if(mode){b+=E[n]+(mode!=2?kap*D[n]*D[n]:0);if(mode!=2)c+=D[n];}if(mode==5){b+=E2_[n]+kap*D2_[n]*D2_[n];c+=D2_[n];}}*eh=(double)a/N;*e=(double)(a+b)/N;*P=c;}
int main(int c,char**v){d=atoi(v[1]);L=atoi(v[2]);T=atof(v[3]);kap=atoi(v[4]);f=atoi(v[5]);mode=atoi(v[6]);int steps=atoi(v[7]);st=atoi(v[8])*7919;double A=atof(v[9])*sqrt(T);int back=atoi(v[10]);
 N=1;for(int i=0;i<d;i++)N*=L;int z=2*d;nb=malloc(N*z*sizeof(int));int*co=malloc(N*3*sizeof(int));
 for(int n=0;n<N;n++){int s=1;co[3*n+2]=0;for(int i=0;i<d;i++){int q=n/s%L;co[3*n+i]=q;nb[n*z+2*i]=n+((q+1)%L-q)*s;nb[n*z+2*i+1]=n+((q+L-1)%L-q)*s;s*=L;}}
 double*a=calloc(N,8),*b=calloc(N,8);for(int w=0;w<150;w++){for(int n=0;n<N;n++){double S=0;for(int m=0;m<z;m++)S+=a[nb[n*z+m]];S/=z;b[n]=(w%6==0||w>147)?S+sqrt(T/(4*d))*G():2*S-b[n];}double*t=a;a=b;b=t;}
 int M[6][3]={{1,0,0},{2,0,0},{4,0,0},{0,2,0},{0,4,0},{0,0,4}},nm=6;if(d==2){M[5][0]=M[5][1]=3;M[5][2]=0;}
 if(c>11)for(int m=0;m<nm;m++)for(int i=0;i<3;i++)M[m][i]*=atoi(v[11]);
 double ph[6],k0=2*M_PI/L,cw[6];for(int m=0;m<nm;m++){cw[m]=0;for(int i=0;i<d;i++)cw[m]+=cos(k0*M[m][i])/d;ph[m]=2*M_PI*U();}
 x=malloc(N*8);y=malloc(N*8);D=calloc(N,8);E=calloc(N,8);lab=calloc(N,16);D2_=calloc(N,8);E2_=calloc(N,8);lab2=calloc(N,16);
 for(int n=0;n<N;n++){double u=a[n],w=b[n];for(int m=0;m<nm;m++){double t=k0*(M[m][0]*co[3*n]+M[m][1]*co[3*n+1]+M[m][2]*co[3*n+2])+ph[m];u+=A*cos(t);w+=A*cos(t+acos(cw[m]));}
  x[n]=llround(u);y[n]=llround(w);if(mode)for(int k=0;k<(mode==5?2:1);k++){if(k){D[n]=D2_[n]*0+D[n];}
   I Dn=mode!=2?llround(sqrt(T/2/kap)*G()):0;double q=0;for(int i=0;i<(mode>=3?f:1);i++)q-=T*log(U());I En=mode>=3?(I)ceil(q):(I)floor(q);J ln=0;if(mode>=3)ln=(J)(((unsigned __int128)r64()<<62|r64())%(unsigned __int128)g(En));
   if(k){D2_[n]=Dn;E2_[n]=En;lab2[n]=ln;}else{D[n]=Dn;E[n]=En;lab[n]=ln;}}}
 double e0,h0,p0,e1,h1,p1;tot(&e0,&h0,&p0);double complex*F=malloc(sizeof(double complex)*nm*(steps+1));double complex*ex=malloc(sizeof(double complex)*nm*N);
 for(int m=0;m<nm;m++)for(int n=0;n<N;n++)ex[m*N+n]=cexp(-_Complex_I*0);
 for(int m=0;m<nm;m++)for(int n=0;n<N;n++)ex[m*N+n]=cexp(-_Complex_I*k0*(M[m][0]*co[3*n]+M[m][1]*co[3*n+1]+M[m][2]*co[3*n+2]))*2/N;
 I*sx=0,*sy=0,*sD=0,*sE=0;J*sl=0;if(back){sx=malloc(N*8);sy=malloc(N*8);sD=malloc(N*8);sE=malloc(N*8);sl=malloc(N*16);for(int n=0;n<N;n++)sx[n]=x[n],sy[n]=y[n],sD[n]=D[n],sE[n]=E[n],sl[n]=lab[n];}
 int ev=back?1000000:1;for(int t=0;t<=steps;t++){if(ev==1)for(int m=0;m<nm;m++){double complex s=0;for(int n=0;n<N;n++)s+=ex[m*N+n]*(double)x[n];F[t*nm+m]=s;}if(t<steps)tick();}
 tot(&e1,&h1,&p1);double de=0,dd=0;for(int n=0;n<N;n++){de+=E[n];dd+=D[n]*D[n];}
 printf("d%d L%d T%g kap%lld f%d mode%d steps%d W=%.2f | Etot %.6f->%.6f  Ewave %.2f->%.2f P %.0f->%.0f rho %.3e  <DE>/T %.3f <D2>k/T %.3f max|p| %lld\n",d,L,T,kap,f,mode,steps,sqrt(T/2/kap)/z,e0,e1,h0,h1,p0,p1,(double)rej/cells,de/N/T,dd/N*kap/T,mx);
 if(back){I*t=x;x=y;y=t;for(int n=0;n<N;n++)D[n]=-D[n];for(int s=0;s<steps;s++)tick();t=x;x=y;y=t;I bad=0;for(int n=0;n<N;n++)bad+=(x[n]!=sx[n])+(y[n]!=sy[n])+(-D[n]!=sD[n])+(E[n]!=sE[n])+(lab[n]!=sl[n]);printf(" backwards: %lld differences\n",bad);return 0;}
 for(int m=0;m<nm;m++){double n1=0,n2=0;int tm=steps;for(int t=1;t<tm;t++){n1+=creal((F[(t+1)*nm+m]+F[(t-1)*nm+m])*conj(F[t*nm+m]));n2+=2*cabs(F[t*nm+m])*cabs(F[t*nm+m]);}
  double C=n1/n2,sx=0,sy=0,sxx=0,sxy=0;int nbk=10;double q[10];if(C>1)C=1;for(int j=0;j<nbk;j++){double s=0;int l=steps/nbk;for(int t=j*l+1;t<=(j+1)*l;t++){double complex u=F[t*nm+m],w=F[(t-1)*nm+m];s+=pow(cabs(u),2)+pow(cabs(w),2)-2*C*creal(u*conj(w));}q[j]=log(s/l)/2;double X=(j+.5)*l;sx+=X;sy+=q[j];sxx+=X*X;sxy+=X*q[j];}
  double sl=(nbk*sxy-sx*sy)/(nbk*sxx-sx*sx),r=0;for(int j=0;j<nbk;j++){double X=(j+.5)*(steps/nbk),u=q[j]-sy/nbk-sl*(X-sx/nbk);r+=u*u;}double er=sqrt(r/8/(sxx-sx*sx/nbk));
  double k2=k0*k0*(M[m][0]*M[m][0]+M[m][1]*M[m][1]+M[m][2]*M[m][2]);printf("  mode(%d%d%d) k=%.3f w/w0=%.4f Gamma=%.3e +- %.1e nu=%.3e\n",M[m][0],M[m][1],M[m][2],sqrt(k2),acos(C)/acos(cw[m]),-sl,er,-2*sl/k2);}
}
