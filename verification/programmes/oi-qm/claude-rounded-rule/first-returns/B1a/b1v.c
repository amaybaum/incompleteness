// b1: 3D rounded rule / link-rounded rule, integers. wave along slowest index z.
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <math.h>
#include <complex.h>
typedef uint16_t u16; typedef double complex cd;
static int nx,ny,nz,q,c,rule; static long N; static u16 *A,*O; // A=u(t), O=u(t-1), stored with offset c
static uint64_t rs; static inline uint64_t rnd(){rs^=rs<<13;rs^=rs>>7;rs^=rs<<17;return rs*0x2545F4914F6CDD1DULL;}
static double ur(){return (rnd()>>11)*0x1p-53;}
static inline u16 upd(int S,int o){int v=(S+1)/3-o; if(v<0)v+=q; if(v>=q)v-=q; return v;}
static inline int rho(int d){int K=q; return (d+3*K+1)/3-K;}
static inline u16 updl(int u,int a,int b,int e,int f,int g,int h,int o){return 2*u-o+rho(a-u)+rho(b-u)+rho(e-u)+rho(f-u)+rho(g-u)+rho(h-u);}
static void step(double*prof){ // O <- new, swap
  const u16 Q=q,K3=3*q+1; const int nxl=nx;
  for(int z=0;z<nz;z++){ long pz=(long)nx*ny; const u16*zp=A+pz*((z+1)%nz),*zm=A+pz*((z+nz-1)%nz),*z0=A+pz*z; u16*oz=O+pz*z; uint64_t tot=0;
    for(int y=0;y<ny;y++){ const u16*restrict a=z0+(long)nx*y,*restrict yp=z0+(long)nx*((y+1)%ny),*restrict ym=z0+(long)nx*((y+ny-1)%ny),*restrict zu=zp+(long)nx*y,*restrict zd=zm+(long)nx*y; u16*restrict o=oz+(long)nx*y;
      uint32_t s=0;
      if(rule==0){
        #pragma GCC ivdep
        for(int x=1;x<nxl-1;x++){u16 S=a[x-1]+a[x+1]+yp[x]+ym[x]+zu[x]+zd[x]+1; int16_t v=(int16_t)((u16)(S/3)-o[x]); v+=(v>>15)&Q; v-=(v>=(int16_t)Q)?Q:0; o[x]=v;}
        o[0]=upd(a[nx-1]+a[1]+yp[0]+ym[0]+zu[0]+zd[0],o[0]); int e=nx-1; o[e]=upd(a[e-1]+a[0]+yp[e]+ym[e]+zu[e]+zd[e],o[e]);
      } else {
        const u16 C6=6*q;
        #pragma GCC ivdep
        for(int x=1;x<nxl-1;x++){u16 u=a[x]; u16 b=K3-u; u16 s6=(u16)((u16)(a[x-1]+b)/3)+(u16)((u16)(a[x+1]+b)/3)+(u16)((u16)(yp[x]+b)/3)+(u16)((u16)(ym[x]+b)/3)+(u16)((u16)(zu[x]+b)/3)+(u16)((u16)(zd[x]+b)/3); o[x]=(u16)(2*u-o[x]+s6-C6);}
        o[0]=updl(a[0],a[nx-1],a[1],yp[0],ym[0],zu[0],zd[0],o[0]); int e=nx-1; o[e]=updl(a[e],a[e-1],a[0],yp[e],ym[e],zu[e],zd[e],o[e]);
      }
      if(prof){for(int x=0;x<nxl;x++)s+=o[x]; tot+=s;}
    }
    if(prof)prof[z]=(double)tot-(double)c*nx*ny;
  }
  u16*t=A;A=O;O=t;
}
static void prof(const u16*F,double*p){for(int z=0;z<nz;z++){long s=0;const u16*f=F+(long)nx*ny*z;for(long i=0;i<(long)nx*ny;i++)s+=f[i];p[z]=(double)s-(double)c*nx*ny;}}
static cd ft(const double*p,int m){cd s=0;for(int z=0;z<nz;z++)s+=p[z]*cexp(-2*M_PI*I*((long)m*z%nz)/nz);return s;}
static cd amp(cd u,cd v,double w){return (v-u*cexp(-I*w))/(2*I*sin(w));}
// low modes: m in {0,1}x{-1,0,1}x{-1,0,1}
static void low(const u16*F,cd out[2][3][3]){static cd ez[4096],ey[4096];static float cx[4096],sx[4096];
  for(int x=0;x<nx;x++){cx[x]=cos(2*M_PI*x/nx);sx[x]=-sin(2*M_PI*x/nx);} memset(out,0,sizeof(cd)*18);
  for(int z=0;z<nz;z++){cd r[2][3]={{0}};for(int y=0;y<ny;y++){const u16*f=F+(long)nx*((long)ny*z+y);float s0=0,s1=0,s2=0;
      #pragma GCC ivdep
      for(int x=0;x<nx;x++){float g=(float)((int)f[x]-c);s0+=g;s1+=g*cx[x];s2+=g*sx[x];}
      cd e=cexp(-2*M_PI*I*y/ny);cd p1=s1+I*s2;r[0][1]+=s0;r[1][1]+=p1;r[0][2]+=s0*e;r[1][2]+=p1*e;r[0][0]+=s0*conj(e);r[1][0]+=p1*conj(e);}
    cd e=cexp(-2*M_PI*I*z/nz);for(int a=0;a<2;a++)for(int b=0;b<3;b++){out[a][b][1]+=r[a][b];out[a][b][2]+=r[a][b]*e;out[a][b][0]+=r[a][b]*conj(e);}}
}
static double energy(int*mx,double*var){ // exact 3E, returned per cell
  int64_t e=0,s2=0;int m=0;for(int z=0;z<nz;z++)for(int y=0;y<ny;y++){long b=(long)nx*((long)ny*z+y);const u16*a=A+b,*o=O+b,*yp=O+(long)nx*((long)ny*z+(y+1)%ny),*ym=O+(long)nx*((long)ny*z+(y+ny-1)%ny),*zp=O+(long)nx*((long)ny*((z+1)%nz)+y),*zm=O+(long)nx*((long)ny*((z+nz-1)%nz)+y);
    for(int x=0;x<nx;x++){int u=a[x]-c,v=o[x]-c,S=o[x?x-1:nx-1]+o[x<nx-1?x+1:0]+yp[x]+ym[x]+zp[x]+zm[x]-6*c;e+=3*(u*(int64_t)u+v*(int64_t)v)-u*(int64_t)S;s2+=u*(int64_t)u;int d=abs(u);if(d>m)m=d;}}
  *mx=m;*var=(double)s2/N;return e/3.0/N;}
static double Elow(double*wave,cd aa[6],double B){ // returns total of 19 modes; aa: right/left amplitudes along z,y,x
  static cd U[2][3][3],V[2][3][3];low(A,U);low(O,V);double tot=0;
  for(int a=0;a<2;a++)for(int b=0;b<3;b++)for(int d=0;d<3;d++){int n2=a*a+(b-1)*(b-1)+(d-1)*(d-1);if(n2>2)continue;
    double cw=((cos(2*M_PI*a/nx))+cos(2*M_PI*(b-1)/ny)+cos(2*M_PI*(d-1)/nz))/3;cd u=U[a][b][d],v=V[a][b][d];
    double e=(creal(u*conj(u))+creal(v*conj(v))-2*cw*creal(u*conj(v)))/N;tot+=(a?2:1)*e;if(!a&&b==1&&d==1)wave[1]=e;}
  double wz=acos((2+cos(2*M_PI/nz))/3),wy=acos((2+cos(2*M_PI/ny))/3),wx=acos((2+cos(2*M_PI/nx))/3);double h=N*B/2;
  cd u=U[0][1][2],v=V[0][1][2];aa[0]=amp(u,v,wz)/h;aa[1]=conj(amp(conj(u),conj(v),wz))/h;aa[1]=amp(conj(u),conj(v),wz)/h;
  u=U[0][2][1];v=V[0][2][1];aa[2]=amp(u,v,wy)/h;aa[3]=amp(conj(u),conj(v),wy)/h;u=U[1][1][1];v=V[1][1][1];aa[4]=amp(u,v,wx)/h;aa[5]=amp(conj(u),conj(v),wx)/h;
  wave[0]=4*0;return tot;}
static uint64_t hash(){uint64_t h=1469598103934665603ULL;for(long i=0;i<N;i++){h=(h^A[i])*1099511628211ULL;h=(h^O[i])*1099511628211ULL;}return h;}
// args: rule q nx ny nz B w seed nperiods mode(0 life,1 life no stop,2 spectrum, 3 blocks) mz rev defect
int main(int ac,char**av){ if(ac<11)return 1; rule=atoi(av[1]);q=atoi(av[2]);nx=atoi(av[3]);ny=atoi(av[4]);nz=atoi(av[5]);double B=atof(av[6]);int wd=atoi(av[7]);int seed=atoi(av[8]);double np=atof(av[9]);int mode=atoi(av[10]);
  int mz=ac>11?atoi(av[11]):1,rev=ac>12?atoi(av[12]):1,def=ac>13?atoi(av[13]):0;
  c=q/2;N=(long)nx*ny*nz;rs=0x9E3779B97F4A7C15ULL*(seed+1);for(int i=0;i<20;i++)rnd();A=aligned_alloc(64,2*N+64);O=aligned_alloc(64,2*N+64);
  double k=2*M_PI*mz/nz,w=acos((2+cos(k))/3),P=2*M_PI/w,ph=2*M_PI*(getenv("PH")?atof(getenv("PH")):ur());
  for(long i=0;i<N;i++){int z=i/((long)nx*ny);int a=lrint(B*cos(k*z+ph)),o=lrint(B*cos(k*z+ph+w));if(wd){a+=(int)((rnd()>>33)%(2*wd+1))-wd;o+=(int)((rnd()>>33)%(2*wd+1))-wd;}A[i]=a+c;O[i]=o+c;}
  if(def==1)A[N/2+nx*(ny/2)+nx/3]+=1; if(def>1)for(long i=0;i<N;i++){if(rnd()%def==0)A[i]+=(rnd()>>40&1)?1:-1;if(rnd()%def==0)O[i]+=(rnd()>>40&1)?1:-1;}
  if(getenv("DUMP0")){FILE*g=fopen(getenv("DUMP0"),"wb");fwrite(A,2,N,g);fwrite(O,2,N,g);fclose(g);}
  uint64_t h0=hash();double*pa=malloc(8*nz),*po=malloc(8*nz);prof(A,pa);prof(O,po);cd a0=amp(ft(pa,mz),ft(po,mz),w);long T=ceil(np*P);
  printf("# rule%d q%d box %dx%dx%d B%g w%d seed%d mz%d P=%.3f |a0|/(NB/2)=%.4f def%d\n",rule,q,nx,ny,nz,B,wd,seed,mz,P,cabs(a0)/(N*B/2),def);
  long t=0;
  if(mode<=1){ int ev=mode==1&&wd==0?1:(int)(P/16);if(ev<1)ev=1;double n1=-1;double wv[2];cd aa0[6],aa[6];int mx;double var;double E0=energy(&mx,&var),L0=Elow(wv,aa0,B),Ew=B*B*sin(w)*sin(w);double hitq=-1;
    double nxt=1;printf("E0=%.5f Ewave=%.5f L0=%.3f NEw=%.3f\n",E0,Ew,L0,N*Ew);
    while(t<T){step(NULL);t++;if(q<4096&&hitq<0&&(t%4==0)){for(long i=0;i<N;i++)if(A[i]<2||A[i]>=q-2){hitq=t;break;}}
      if(t%ev==0||t==T){prof(A,pa);prof(O,po);cd a=amp(ft(pa,mz),ft(po,mz),w);double d=cabs(a/(a0*cexp(-I*w*t))-1);if(d>0.5&&n1<0){n1=t/P;if(mode==0)T=t;}}
      if(t>=nxt*P||t==T){double E=energy(&mx,&var),Lw=Elow(wv,aa,B);printf("n=%.3f E=%.5f heat/tick=%.5f Elow/L0=%.4f k0share=%.4f mx=%d var=%.2f d:",t/P,E,(E-E0)/t,Lw/L0,wv[1]/L0,mx,var);
        for(int j=0;j<6;j++)printf(" %.4f",cabs(aa[j]*cexp(I*w*t)-aa0[j]));printf(" |a|=%.4f\n",cabs(aa[0])/cabs(aa0[0]));while(nxt*P<=t)nxt*=2;}
    }
    printf("LIFE rule%d q%d L%d B%g w%d s%d N= %.4f %s P=%.3f cross=%.4f",rule,q,nz,B,wd,seed,n1<0?t/P:n1,n1<0?"LOWER":"reached",P,(n1<0?t/P:n1)*P/(nz/(double)mz*sqrt(3)));if(q<4096)printf(" ENDS t=%.0f n=%.3f ",hitq,hitq/P);
  } else if(mode==2){ float*H=malloc(4*(size_t)(T+1)*nz);double*pn=malloc(8*nz);cd gu=0;double g2=0;
    for(t=0;t<T;){step(pn);for(int z=0;z<nz;z++){H[t*nz+z]=pn[z]+po[z]-(4*pa[z]+pa[(z+1)%nz]+pa[(z+nz-1)%nz])/3;}
      double*tt=po;po=pa;pa=pn;pn=tt;t++;}
    int mx;double var;energy(&mx,&var);printf("T=%ld maxdev=%d var=%.2f (must stay below q/2)\n",T,mx,var);
    // bins in m, log spaced; up to 6 modes per bin; windows
    static double cs[8192],sn[8192];for(int i=0;i<nz;i++){cs[i]=cos(2*M_PI*i/nz);sn[i]=sin(2*M_PI*i/nz);}
    for(int m=1;m<=nz/2;m=m<4?m+1:(int)(m*1.41+.5)){int nb=m<4?1:(m<16?3:6);double pt=0,pr=0,pr2=0;int cn=0;
      for(int j=0;j<nb&&m+j<=nz/2;j++){int M=m+j;double kk=2*M_PI*M/nz,ww=acos((2+cos(kk))/3);cd z1=0,z2=0;double s=0;cd e1=1,st=cexp(I*ww);
        for(long tt=0;tt<T;tt++){double re=0,im=0;float*h=H+tt*nz;for(int z=0,ix=0;z<nz;z++){re+=h[z]*cs[ix];im-=h[z]*sn[ix];ix+=M;if(ix>=nz)ix-=nz;}cd rk=re+I*im;s+=re*re+im*im;z1+=rk*e1;z2+=rk*conj(e1);e1*=st;if((tt&255)==255)e1/=cabs(e1);}
        double a1=creal(z1*conj(z1))/T/N,a2=creal(z2*conj(z2))/T/N;pt+=s/T/N;pr+=a1+a2;pr2+=a1*a1+a2*a2;cn++;if(M==mz)printf("wave mode m=%d: res(+w) %.5g res(-w) %.5g\n",M,a1,a2);}
      printf("SPEC m=%d..%d k=%.4f total/s2=%.4f res/s2=%.4f nres=%d\n",m,m+cn-1,2*M_PI*(m+(cn-1)/2.)/nz,pt/cn*13.5,pr/(2*cn)*13.5,2*cn);}
  } else if(mode==4){ double s0=0,s1=0;for(long i=0;i<N;i++)s0+=(double)A[i]-O[i];long T1=lrint(nz*sqrt(3));for(t=0;t<T1;t++)step(NULL);for(long i=0;i<N;i++)s1+=(double)A[i]-O[i];printf("MOM rule%d L%d start %.6f change %.6f",rule,nz,s0/N,(s1-s0)/N);
  } else if(mode==3){ // block energies at t1,t1+P
    int nt=3;long tt[3]={0,(long)lrint(P),(long)lrint(4*P)};double*e[3];
    for(int s=0;s<nt;s++){while(t<tt[s]){step(NULL);t++;}e[s]=malloc(8*N);for(int z=0;z<nz;z++)for(int y=0;y<ny;y++)for(int x=0;x<nx;x++){
      #define G(X,Y,Z) ((int)O[((long)((Z+nz)%nz)*ny+(Y+ny)%ny)*nx+(X+nx)%nx]-c)
      long i=((long)z*ny+y)*nx+x;int u=A[i]-c,v=O[i]-c;double S=G(x-1,y,z)+G(x+1,y,z)+G(x,y-1,z)+G(x,y+1,z)+G(x,y,z-1)+G(x,y,z+1);e[s][i]=u*u+v*v-u*S/3;}}
    for(int b=1;b<=nz/2;b*=2){long nb=N/b/b/b;double*bb[3];for(int s=0;s<nt;s++){bb[s]=calloc(nb,8);for(int z=0;z<nz;z++)for(int y=0;y<ny;y++)for(int x=0;x<nx;x++)bb[s][((long)(z/b)*(ny/b)+y/b)*(nx/b)+x/b]+=e[s][((long)z*ny+y)*nx+x];}
      double v3=b*(double)b*b;printf("BLOCK b=%d",b);for(int s=0;s<nt;s++){double m=0,m2=0,d=0,d2=0;for(long i=0;i<nb;i++){m+=bb[s][i];m2+=bb[s][i]*bb[s][i];double D=bb[s][i]-bb[0][i];d+=D;d2+=D*D;}m/=nb;d/=nb;printf(" | n=%.2f e=%.4f relfluct=%.4f drift/e0=%.3f sd(change)/v=%.4f",t*0+tt[s]/P,m/v3,sqrt(m2/nb-m*m)/m,d*nb/ (nb*0+1.)/nb/v3,sqrt(fabs(d2/nb-d*d))/v3);}printf("\n");}
  }
  if(getenv("DUMP")){FILE*g=fopen(getenv("DUMP"),"wb");fwrite(A,2,N,g);fwrite(O,2,N,g);fclose(g);}
  if(rev){u16*x=A;A=O;O=x;for(long i=0;i<t;i++)step(NULL);x=A;A=O;O=x;printf(" RETURN %s T=%ld\n",hash()==h0?"exact":"FAIL",t);}else printf(" noreturn\n");
}
