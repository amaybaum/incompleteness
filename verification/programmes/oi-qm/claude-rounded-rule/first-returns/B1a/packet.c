#define main b1main
#include "b1.c"
#undef main
// packet: args mode(1 slab,3 all directions) nx ny nz lambda sigma B w seed T nout
static float*LA,*LO;
static void lstep(){const float th=1.f/3;for(int z=0;z<nz;z++)for(int y=0;y<ny;y++){long pz=(long)nx*ny;float*a=LA+pz*z+(long)nx*y,*o=LO+pz*z+(long)nx*y,*p=LA+pz*z+(long)nx*((y+1)%ny),*s=LA+pz*z+(long)nx*((y+ny-1)%ny),*f=LA+pz*((z+1)%nz)+(long)nx*y,*g=LA+pz*((z+nz-1)%nz)+(long)nx*y;
 #pragma GCC ivdep
 for(int x=0;x<nx;x++)o[x]=(p[x]+s[x]+f[x]+g[x])*th-o[x];
 #pragma GCC ivdep
 for(int x=1;x<nx-1;x++)o[x]+=(a[x-1]+a[x+1])*th;
 o[0]+=(a[nx-1]+a[1])*th;o[nx-1]+=(a[nx-2]+a[0])*th;}float*t=LA;LA=LO;LO=t;}
// inner products <I,X> and <I,I>, X actual or ideal
static void ip(double*ix,double*ii){double s=0,q2=0;long pz=(long)nx*ny;for(int z=0;z<nz;z++)for(int y=0;y<ny;y++){long b=pz*z+(long)nx*y,yp=pz*z+(long)nx*((y+1)%ny),ym=pz*z+(long)nx*((y+ny-1)%ny),zp=pz*((z+1)%nz)+(long)nx*y,zm=pz*((z+nz-1)%nz)+(long)nx*y;
  for(int x=0;x<nx;x++){int l=x?x-1:nx-1,r=x<nx-1?x+1:0;double sv=LO[b+l]+LO[b+r]+LO[yp+x]+LO[ym+x]+LO[zp+x]+LO[zm+x],su=LA[b+l]+LA[b+r]+LA[yp+x]+LA[ym+x]+LA[zp+x]+LA[zm+x];double u=LA[b+x],v=LO[b+x],U=A[b+x]-c,V=O[b+x]-c;s+=u*U+v*V-(U*sv+V*su)/6;q2+=u*u+v*v-u*sv/3;}}*ix=s;*ii=q2;}
static void env(const double*p,const double*o,int mz,double w,double*pk,double*wid,double*ex){ // demodulated right-moving band mz/2..3mz/2
  cd *psi=calloc(nz,sizeof(cd));for(int m=mz/2;m<=3*mz/2;m++){double kk=2*M_PI*m/nz,ww=acos((2+cos(kk))/3);cd a=amp(ft(p,m),ft(o,m),ww);for(int z=0;z<nz;z++)psi[z]+=a*cexp(2*M_PI*I*((long)m*z%nz)/nz)/nz;}
  cd s=0;double t=0;for(int z=0;z<nz;z++){double e=creal(psi[z]*conj(psi[z]));s+=e*cexp(2*M_PI*I*z/nz);t+=e;}*pk=carg(s)/(2*M_PI)*nz;*wid=cabs(s)/t;*ex=t;free(psi);}
int main(int ac,char**av){int md=atoi(av[1]);rule=0;q=10000;nx=atoi(av[2]);ny=atoi(av[3]);nz=atoi(av[4]);int lam=atoi(av[5]);double sg=atof(av[6]),B=atof(av[7]);int wd=atoi(av[8]),seed=atoi(av[9]);long T=atol(av[10]);int no=atoi(av[11]);
 c=q/2;N=(long)nx*ny*nz;rs=0x9E3779B97F4A7C15ULL*(seed+1);for(int i=0;i<20;i++)rnd();A=aligned_alloc(64,2*N+64);O=aligned_alloc(64,2*N+64);LA=aligned_alloc(64,4*N+64);LO=aligned_alloc(64,4*N+64);
 double k=2*M_PI/lam,w=acos((2+cos(k))/3),vg=sin(k)/3/sin(w);long i=0;for(int z=0;z<nz;z++)for(int y=0;y<ny;y++)for(int x=0;x<nx;x++,i++){double Z=z-nz/2,r2=md==3?(x-nx/2)*(double)(x-nx/2)+(y-ny/2)*(double)(y-ny/2):0;double g=exp(-r2/(2*sg*sg));double u=B*g*exp(-Z*Z/(2*sg*sg))*cos(k*Z),v=B*g*exp(-(Z+vg)*(Z+vg)/(2*sg*sg))*cos(k*Z+w);LA[i]=u;LO[i]=v;int a=lrint(u),o=lrint(v);if(wd){a+=(int)((rnd()>>33)%(2*wd+1))-wd;o+=(int)((rnd()>>33)%(2*wd+1))-wd;}A[i]=a+c;O[i]=o+c;}
 uint64_t h0=hash();double*pa=malloc(8*nz),*po=malloc(8*nz),*la=calloc(nz,8),*lo=calloc(nz,8);double x0,ii;ip(&x0,&ii);double own=2.355*sg;printf("PACKET mode%d %dx%dx%d lam%d sig%g B%g w%d: own length(FWHM)=%.1f vg=%.4f E_ideal=%.1f c0=%.4f predicted sd(c)^2/tick=%.3g\n",md,nx,ny,nz,lam,sg,B,wd,own,vg,ii,x0/ii,2./27/2/ii);
 double lp=0,ap=0,l0=0,a0=0,ii0=ii;for(long t=0;t<=T;t++){if(t%(T/no)==0){double xx;int mx;double var;ip(&xx,&ii);double E=energy(&mx,&var);prof(A,pa);prof(O,po);long pz=(long)nx*ny;float lm=0;for(int z=0;z<nz;z++){la[z]=lo[z]=0;for(long j=0;j<pz;j++){la[z]+=LA[z*pz+j];lo[z]+=LO[z*pz+j];}}for(long j=0;j<N;j++)if(fabsf(LA[j])>lm)lm=fabsf(LA[j]);
   double p1,w1,e1,p2,w2,e2;env(la,lo,nz/lam,w,&p1,&w1,&e1);env(pa,po,nz/lam,w,&p2,&w2,&e2);if(t==0){lp=p1;ap=p2;l0=e1;a0=e2;}
   printf("t=%ld lengths=%.1f | c/c0=%.4f | ideal: E/E0=%.4f max=%.3f | band centre ideal %.1f actual %.1f, sharpness ideal %.3f actual %.3f, band strength ideal %.3f actual %.3f | heat/cell %.2f maxdev %d\n",t,t*vg/own,xx/ii/(x0/ii0),ii/ii0,lm,p1,p2,w1,w2,e1/l0,e2/a0,E,mx);}
  if(t<T){step(NULL);lstep();}}
 u16*x=A;A=O;O=x;for(long j=0;j<T;j++)step(NULL);x=A;A=O;O=x;printf(" RETURN %s\n",hash()==h0?"exact":"FAIL");}
