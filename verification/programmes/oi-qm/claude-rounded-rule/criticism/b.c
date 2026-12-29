// CR own program for B1. usage: b N mx my mz B noise p seed periods [per-period output] ; noise w>0: uniform -w..w ; w=0: +-1 on a fraction p of cells per slice; w=-1: one cell
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <complex.h>
#undef I
#include <string.h>
#include <stdint.h>
typedef int32_t I; static uint64_t s; static double U(void){s^=s<<13;s^=s>>7;s^=s<<17;return (s>>11)*0x1p-53;}
int N;size_t V; static inline int fl3(int a){return (int)(((long)a+3L*(1<<28))/3)-(1<<28);} // floor(a/3)
static void step(I*restrict a,I*restrict b){ // b := R(S_a)-b
 for(int z=0;z<N;z++)for(int y=0;y<N;y++){ I*c=a+(size_t)N*(y+(size_t)N*z),*yu=a+(size_t)N*((y+1)%N+(size_t)N*z),*yd=a+(size_t)N*((y+N-1)%N+(size_t)N*z),*zu=a+(size_t)N*(y+(size_t)N*((z+1)%N)),*zd=a+(size_t)N*(y+(size_t)N*((z+N-1)%N)); I*o=b+(c-a); I t[1024];
  for(int x=1;x<N-1;x++)t[x]=c[x-1]+c[x+1]; t[0]=c[N-1]+c[1];t[N-1]=c[N-2]+c[0];
  for(int x=0;x<N;x++){int S=t[x]+yu[x]+yd[x]+zu[x]+zd[x]+1+3*(1<<20); o[x]=(I)(((uint64_t)(uint32_t)S*2863311531ULL)>>33)-(1<<20)-o[x];}}}
static double energy(I*a,I*b){double e=0;for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++){size_t i=x+(size_t)N*(y+(size_t)N*z);
 double S=b[(x+1)%N+i-x]+b[(x+N-1)%N+i-x]+b[x+(size_t)N*((y+1)%N+(size_t)N*z)]+b[x+(size_t)N*((y+N-1)%N+(size_t)N*z)]+b[x+(size_t)N*(y+(size_t)N*((z+1)%N))]+b[x+(size_t)N*(y+(size_t)N*((z+N-1)%N))];
 e+=(double)a[i]*a[i]+(double)b[i]*b[i]-a[i]*S/3;}return e/V;}
static complex double *ph; 
static complex double mode(I*a,const int*m){ complex double r=0; for(int z=0;z<N;z++){complex double rz=0;for(int y=0;y<N;y++){complex double ry=0;double c=0,d=0;size_t o=(size_t)N*(y+(size_t)N*z);for(int x=0;x<N;x++){complex double q=ph[(((m[0]*x)%N)+N)%N];c+=a[o+x]*creal(q);d+=a[o+x]*cimag(q);}ry=c+_Complex_I*d;rz+=ry*ph[(((m[1]*y)%N)+N)%N];}r+=rz*ph[(((m[2]*z)%N)+N)%N];}return 2*r/V;}
int main(int c,char**v){ N=atoi(v[1]);V=(size_t)N*N*N;int m0[3]={atoi(v[2]),atoi(v[3]),atoi(v[4])};double B=atof(v[5]);int w=atoi(v[6]);double p=atof(v[7]);s=88172645463325252ULL+1000003ULL*atoi(v[8]);for(int i=0;i<30;i++)U();int np=atoi(v[9]);int full=c>10?atoi(v[10]):0;
 I*a=malloc(V*4),*b=malloc(V*4),*a0,*b0; ph=malloc(N*sizeof*ph);for(int i=0;i<N;i++)ph[i]=cexp(-2*M_PI*_Complex_I*i/N);
 double K=2*M_PI/N,W=acos((cos(K*m0[0])+cos(K*m0[1])+cos(K*m0[2]))/3); double phase=full==2?0:2*M_PI*U();
 #define NS() (w>0?(int)floor(U()*(2*w+1))-w: w==0?(U()<p?(U()<.5?1:-1):0):0)
 for(int z=0;z<N;z++)for(int y=0;y<N;y++)for(int x=0;x<N;x++){size_t i=x+(size_t)N*(y+(size_t)N*z);double q=K*(((m0[0]*x+m0[1]*y+m0[2]*z)%N+N)%N)+phase;a[i]=(int)rint(B*cos(q))+NS();b[i]=(int)rint(B*cos(q+W))+NS();}
 if(w==-1)a[V/2+N/2]+=1;
 a0=malloc(V*4);b0=malloc(V*4);memcpy(a0,a,V*4);memcpy(b0,b,V*4);
 // equivalent modes: all permutations and signs, distinct up to nothing (k and -k are both directions)
 int M[48][3],nm=0;int P[6][3]={{0,1,2},{1,0,2},{0,2,1},{2,1,0},{1,2,0},{2,0,1}};
 for(int i=0;i<6;i++)for(int g=0;g<8;g++){int q[3];for(int j=0;j<3;j++)q[j]=m0[P[i][j]]*((g>>j&1)?-1:1);int k,dup=0;for(k=0;k<nm;k++)if(!memcmp(M[k],q,12))dup=1;if(!dup)memcpy(M[nm++],q,12);}
 int iw=0;for(int k=0;k<nm;k++)if(!memcmp(M[k],m0,12))iw=k; if(np>50){memcpy(M[0],m0,12);nm=1;iw=0;}
 complex double A0[48],A; double E0=energy(a,b),T=2*M_PI/W;long t=0;double life=-1;
 #define AMP(k) ({complex double ca=mode(a,M[k]),cb=mode(b,M[k]);(cb-ca*cexp(-_Complex_I*W))/(2*_Complex_I*sin(W))*cexp(_Complex_I*W*t);})
 for(int k=0;k<nm;k++)A0[k]=AMP(k);
 int sub=full==1||full==2?1:4; // checks per period
 for(int n=1;n<=np*sub;n++){long tt=lrint(n*T/sub);while(t<tt){step(a,b);I*q=a;a=b;b=q;t++;}
  complex double dw=AMP(iw)-A0[iw];double d=cabs(dw)/cabs(A0[iw]);if(life<0&&d>.5)life=(double)n/sub;
  if(full==1||n==np*sub){double o=0;for(int k=0;k<nm;k++)if(k!=iw)o+=pow(cabs(AMP(k)-A0[k]),2);
   printf("N %d m %d%d%d B %g w %d p %g seed %s n %g a0 %.3f delta %.4g da2/n %.4g others %.4g ReIm %.3f %.3f heat/tick %.5f life %g\n",N,m0[0],m0[1],m0[2],B,w,p,v[8],(double)n/sub,cabs(A0[iw]),d,cabs(dw)*cabs(dw)*sub/n,nm>1?o/(nm-1)*sub/n:0.,creal(dw/A0[iw]),cimag(dw/A0[iw]),(energy(a,b)-E0)/t,life);}
  if(life>0&&np>50)break;}
 if(np<=50&&N<=32){long t1=t;I*q=a;a=b;b=q;for(long i=0;i<t1;i++){step(a,b);q=a;a=b;b=q;}if(memcmp(a,b0,V*4)||memcmp(b,a0,V*4))puts("RETURN FAILED");} }
