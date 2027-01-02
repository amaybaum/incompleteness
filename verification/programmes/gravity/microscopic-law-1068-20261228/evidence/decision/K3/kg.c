// K3's own program. d=2 gas. channels 0:+x 1:+y 2:-x 3:-y
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <stdint.h>
typedef int64_t i64;
static uint64_t st[2]={0x1234567,0x9abcdef1};
static inline uint64_t rnd(void){uint64_t a=st[0],b=st[1];st[0]=b;a^=a<<23;st[1]=a^b^(a>>17)^(b>>26);return st[1]+b;}
static inline double ur(void){return (rnd()>>11)*0x1p-53;}
#define M 200
static i64 gt[2*M+1];static int NN,mode;
#define g(n) (((n)<-NN||(n)>NN)?0:gt[(n)+M])
typedef struct{int n[4];int l[4];}S;
static void setg(double s,double K){NN=0;for(int n=0;n<M;n++){i64 v=llround(K*exp(-n*n/(2*s*s)));gt[M+n]=gt[M-n]=v;if(v)NN=n;}}
// weight of a state with given E,Px,Py and D = (nx+ + nx-) - (ny+ + ny-)
static int E_,Px,Py;
static inline i64 wt(int D){int A=(E_+D)/2,B=E_-A;return (i64)g((A+Px)/2)*g((A-Px)/2)*g((B+Py)/2)*g((B-Py)/2);}
static void core(S*c){
 int*n=c->n,*l=c->l;if(mode==2)return;
 E_=n[0]+n[1]+n[2]+n[3];Px=n[0]-n[2];Py=n[1]-n[3];int D=n[0]+n[2]-n[1]-n[3];
 i64 lab=l[0];lab=lab*g(n[1])+l[1];lab=lab*g(n[2])+l[2];lab=lab*g(n[3])+l[3];
 int Dn=D;i64 ln=lab;
 if(mode==1){i64 tot=0,r=0;int lo=-4*NN-4;lo+=(((D-lo)%4)+4)%4;for(int d=lo;d<=4*NN+4;d+=4){if(d==D)r=tot+lab;tot+=wt(d);}
  r=(r+tot/2+tot/7)%tot;for(int d=lo;;d+=4){i64 w=wt(d);if(r<w){Dn=d;ln=r;break;}r-=w;}}
 else if(!(E_&1)){i64 w=wt(-D);if(lab<w)Dn=-D;}
 else{ // chain |D|=1,3,5..; sign fixed by class mod 4; flow f_j across bond (j,j+1), from outside in
  int cl=((D%4)+4)%4,s1=cl==1?1:-1,j0=(abs(D)-1)/2,J=2*NN+2; // D_j = s1*(-1)^j*(2j+1)
  i64 f=0,w=wt(((J&1)?-s1:s1)*(2*J+1)),fo=0,fi=0,fii=0;
  for(int j=J;j>0;j--){i64 wi=wt(((j-1)&1?-s1:s1)*(2*j-1));i64 h=w-f;if(h<0)h=0;if(h>wi)h=wi;
   if(j==j0+1)fo=h;if(j==j0)fi=h;if(j==j0-1)fii=h;f=h;w=wi;}
  if(j0>0&&lab<fi){int k=j0-1;Dn=((k&1)?-s1:s1)*(2*k+1);ln=lab+fii;}
  else if(lab<fi+fo){int k=j0+1;Dn=((k&1)?-s1:s1)*(2*k+1);ln=lab-fi;}}
 int A=(E_+Dn)/2,B=E_-A;n[0]=(A+Px)/2;n[2]=(A-Px)/2;n[1]=(B+Py)/2;n[3]=(B-Py)/2;
 for(int i=3;i>=0;i--){i64 q=g(n[i]);l[i]=ln%q;ln/=q;}
}
// symmetry h: channel i -> perm: h=(rot r, reflect m): i -> (m? -i : i)+r mod 4
static inline int act(int h,int i){return (((h&4)?4-i:i)+(h&3))&3;}
static void coll(S*c,int h){S t;for(int i=0;i<4;i++){t.n[i]=c->n[act(h,i)];t.l[i]=c->l[act(h,i)];}core(&t);for(int i=0;i<4;i++){c->n[act(h,i)]=t.n[i];c->l[act(h,i)]=t.l[i];}}
static int same(S*a,S*b){return !memcmp(a,b,sizeof(S));}
static void perm(S*a,S*b,int h){for(int i=0;i<4;i++){b->n[act(h,i)]=a->n[i];b->l[act(h,i)]=a->l[i];}}
int main(int ac,char**av){
 double s=atof(av[2]),K=atof(av[3]);setg(s,K);
 if(av[1][0]=='a'){ // exhaustive table
  int A=0,an[400],al[400];for(int n=-NN;n<=NN;n++)for(int q=0;q<g(n);q++){an[A]=n;al[A++]=q;}
  int tot=A*A*A*A;char*seen=calloc(tot,1);int dup=0,cons=0,inv=0,moved=0,ne=0,nr=0;FILE*f=fopen("table.bin","wb");
  for(int c=0;c<tot;c++){int id[4]={c%A,c/A%A,c/A/A%A,c/A/A/A};S a,b;for(int i=0;i<4;i++){a.n[i]=an[id[i]];a.l[i]=al[id[i]];}b=a;core(&b);
   int o[4];for(int i=0;i<4;i++){o[i]=-1;for(int z=0;z<A;z++)if(an[z]==b.n[i]&&al[z]==b.l[i])o[i]=z;if(o[i]<0)dup++;}
   int oc=o[0]+A*(o[1]+A*(o[2]+A*o[3]));if(seen[oc]++)dup++;if(oc!=c)moved++;
   if(b.n[0]-b.n[2]!=a.n[0]-a.n[2]||b.n[1]-b.n[3]!=a.n[1]-a.n[3]||b.n[0]+b.n[1]+b.n[2]+b.n[3]!=a.n[0]+a.n[1]+a.n[2]+a.n[3])cons++;
   S d=b;core(&d);if(!same(&d,&a))inv++;
   for(int h=0;h<8;h++){S p,q;perm(&a,&p,h);core(&p);perm(&b,&q,h);ne+=!same(&p,&q);
     for(int k=0;k<8;k++){S u=a;coll(&u,k);perm(&u,&q,h);perm(&a,&p,h);int hk=-1;for(int z=0;z<8;z++){int ok=1;for(int i=0;i<4;i++)ok&=act(z,i)==act(h,act(k,i));if(ok)hk=z;}coll(&p,hk);nr+=!same(&p,&q);}}
   int32_t w[8]={id[0],id[1],id[2],id[3],o[0],o[1],o[2],o[3]};fwrite(w,4,8,f);}
  fclose(f);printf("alphabet %d states %d moved %d duplicates %d nonconserving %d non-involution %d  symmetry failures: plain %d, with register %d\n",A,tot,moved,dup,cons,inv,ne,nr);f=fopen("alpha.txt","w");for(int i=0;i<A;i++)fprintf(f,"%d %d\n",an[i],al[i]);return 0;}
 int Lx=atoi(av[4]),Ly=atoi(av[5]),T=atoi(av[6]);mode=atoi(av[7]);int kx=atoi(av[8]),ky=atoi(av[9]);double b=atof(av[10]);if(ac>11)st[0]^=atoi(av[11])*0x9E3779B97F4A7C15ULL;for(int i=0;i<40;i++)rnd();
 int V=Lx*Ly;S*c=malloc(V*sizeof(S)),*e=malloc(V*sizeof(S));int*h=malloc(4*V);double*co=malloc(8*V);double qx=2*M_PI*kx/Lx,qy=2*M_PI*ky/Ly;
 int box=av[1][0]=='b';FILE*f=box?fopen("box.bin","wb"):0;
 for(int rep=0;rep<(box?4*V+60:1);rep++){
 for(int i=0;i<V;i++){int x=i%Lx,y=i/Lx;co[i]=cos(qx*x+qy*y);h[i]=rnd()&7;double cu[2*M+1],z=0;for(int n=-NN;n<=NN;n++)cu[n+NN]=(z+=g(n)*exp(b/s*n*co[i]));
  for(int a=0;a<4;a++){double r=ur()*z;int q=0;while(cu[q]<r)q++;c[i].n[a]=q-NN;c[i].l[a]=ur()*g(q-NN);}}
 S*c0=0;if(box){c0=malloc(V*sizeof(S));memcpy(c0,c,V*sizeof(S));}
 double w=acos((cos(qx)+cos(qy))/2);int P=(int)ceil(2*M_PI/w);double cc=0,ss=0,cs=0,ec=0,es=0;double sx=0,sy=0,sxx=0,sxy=0,sf=0,sxf=0,pf=0,A0=0,A=0;int m=0;
 double e0=0,e1=0,num=0,den=0;
 for(int t=0;t<T;t++){double E=0;if(!box){for(int i=0;i<V;i++)E+=co[i]*(c[i].n[0]+c[i].n[1]+c[i].n[2]+c[i].n[3]);E*=2./V;
   if(t>1){num+=e1*(E+e0);den+=2*e1*e1;}e0=e1;e1=E;
   double C=cos(w*t),Sn=sin(w*t);cc+=C*C;ss+=Sn*Sn;cs+=C*Sn;ec+=E*C;es+=E*Sn;
   if(t%P==P-1){double dt=cc*ss-cs*cs,a=(ec*ss-es*cs)/dt,bb=(es*cc-ec*cs)/dt;A=hypot(a,bb);double ph=atan2(bb,a);while(ph-pf>M_PI)ph-=2*M_PI;while(ph-pf<-M_PI)ph+=2*M_PI;pf=ph;double tm=t-(P-1)/2.;if(!m)A0=A;
     m++;double la=log(A);sx+=tm;sy+=la;sxx+=tm*tm;sxy+=tm*la;sf+=ph;sxf+=tm*ph;cc=ss=cs=ec=es=0;if(A<0.35*A0)break;}}
  for(int i=0;i<V;i++)coll(c+i,h[i]);
  for(int y=0;y<Ly;y++)for(int x=0;x<Lx;x++){int i=y*Lx+x;int d[4]={y*Lx+(x+1)%Lx,((y+1)%Ly)*Lx+x,y*Lx+(x+Lx-1)%Lx,((y+Ly-1)%Ly)*Lx+x};for(int a=0;a<4;a++){e[d[a]].n[a]=c[i].n[a];e[d[a]].l[a]=c[i].l[a];}}
  S*z=c;c=e;e=z;}
 if(box){for(int i=0;i<V;i++)for(int a=0;a<4;a++){double v=c[i].n[a]-c0[i].n[a];fwrite(&v,8,1,f);}free(c0);continue;}
 double dd=m*sxx-sx*sx,G=-(m*sxy-sx*sy)/dd,dw=-(m*sxf-sx*sf)/dd;double k2=qx*qx+qy*qy;double var=0;for(int i=0;i<V;i++)for(int a=0;a<4;a++)var+=(double)c[i].n[a]*c[i].n[a];
 printf("s=%g K=%g box %dx%d mode %d k=(%d,%d) wl=%.1f windows=%d A %.3f->%.3f Gamma=%.4g nu=%.5f  nu*s2=%.4f freq/pred=%.5f lagfreq/pred=%.4f var=%.3f\n",s,K,Lx,Ly,mode,kx,ky,2*M_PI/sqrt(k2),m,A0,A,G,2*G/k2,2*G/k2*s*s,1+dw/w,acos(num/den)/w,var/(4*V));
 }if(box)fclose(f);return 0;}
