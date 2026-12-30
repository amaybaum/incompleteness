// Exact runs of the rounded rule on a torus. q=0 means no wrap (integers).
// usage: wave Lx Ly Lz q bg par eps mx,my,mz T seed kind every
// bg: flat | iid A (par=A: uniform in -A..A about centre) | uni | bern p (±1 w.p. p/2 each) | file
// kind: d = same offsets on both slices ; k = kick (offset on newer slice only)
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <vector>
#include <random>
#include <string>
using namespace std;
int Lx,Ly,Lz,q; 
static inline int fdiv3(int m){m+=1; return (m>=0)? m/3 : -((-m+2)/3);}
void step(const vector<int>&a, vector<int>&b){ // b (older) <- R(S a)-b
 for(int x=0;x<Lx;x++){int xp=(x+1)%Lx,xm=(x+Lx-1)%Lx;
  for(int y=0;y<Ly;y++){int yp=(y+1)%Ly,ym=(y+Ly-1)%Ly;
   const int*c=&a[(x*Ly+y)*Lz],*c1=&a[(xp*Ly+y)*Lz],*c2=&a[(xm*Ly+y)*Lz],*c3=&a[(x*Ly+yp)*Lz],*c4=&a[(x*Ly+ym)*Lz]; int*o=&b[(x*Ly+y)*Lz];
   for(int z=0;z<Lz;z++){int s=c1[z]+c2[z]+c3[z]+c4[z]+c[z+1<Lz?z+1:0]+c[z?z-1:Lz-1];
    int v=fdiv3(s)-o[z]; if(q){v%=q; if(v<0)v+=q;} o[z]=v;}}}}
int main(int n,char**v){
 Lx=atoi(v[1]);Ly=atoi(v[2]);Lz=atoi(v[3]);q=atoi(v[4]);string bg=v[5];double par=atof(v[6]);double eps=atof(v[7]);
 int mx,my,mz;sscanf(v[8],"%d,%d,%d",&mx,&my,&mz);int T=atoi(v[9]);int seed0=atoi(v[10]);string kind=v[11];int ev=atoi(v[12]);
 int NS=atoi(v[13]);long V=(long)Lx*Ly*Lz;vector<vector<double>>acc(T+1,vector<double>(7,0.));double theo[100000];
 for(int seed=seed0;seed<seed0+NS;seed++){mt19937_64 g(seed);uniform_real_distribution<double>u(0,1);
 int c=q?q/2:0; vector<int>A(V),B(V);
 if(bg=="file"){ // file: px py pz then newer, older slices; random translation
  FILE*f=fopen(v[14],"r");int px,py,pz;if(fscanf(f,"%d%d%d",&px,&py,&pz)!=3)return 1;vector<int>a(px*py*pz),b(px*py*pz);
  for(auto&t:b)if(fscanf(f,"%d",&t)!=1)return 1;for(auto&t:a)if(fscanf(f,"%d",&t)!=1)return 1;
  for(int x=0;x<Lx;x++)for(int y=0;y<Ly;y++)for(int z=0;z<Lz;z++){long i=((long)x*Ly+y)*Lz+z;int j=((x%px)*py+(y%py))*pz+(z%pz);A[i]=a[j]+(q?q/2-8:0);B[i]=b[j]+(q?q/2-8:0);}
 } else if(bg=="code"){ // code vacuum: cells x+3y+5z mod 12 in {0,1} carry iid signs -1,0,1 (each slice, own signs); sides multiples of 12
  int o1=g()%12;for(int s=0;s<2;s++)for(int x=0;x<Lx;x++)for(int y=0;y<Ly;y++)for(int z=0;z<Lz;z++){int f=(x+3*y+5*z+o1)%12;(s?A:B)[((long)x*Ly+y)*Lz+z]=c+(f<2?(int)(g()%3)-1:0);}
 } else for(int s=0;s<2;s++)for(long i=0;i<V;i++){int d=0;
   if(bg=="iid"){int a=(int)par;d=c+(int)(g()%(2*a+1))-a;}
   else if(bg=="uni")d=g()%q; else if(bg=="bern"){double r=u(g);d=c+(r<par/2?1:r<par?-1:0);} else d=c;
   (s?A:B)[i]=d;}
 vector<int>A2=A,B2=B;vector<double>cs(V);
 for(int x=0;x<Lx;x++)for(int y=0;y<Ly;y++)for(int z=0;z<Lz;z++){long i=((long)x*Ly+y)*Lz+z;
  double C=cos(2*M_PI*((double)mx*x/Lx+(double)my*y/Ly+(double)mz*z/Lz));cs[i]=C;
  if(eps<0){ // single cell at 0
    if(i==0){A2[i]+=1;if(kind=="d")B2[i]+=1;} }
  else { double r=u(g);int d= r<eps*fabs(C)?(C>0?1:-1):0; A2[i]+=d; if(kind=="d")B2[i]+=d; }
  if(q){A2[i]=((A2[i]%q)+q)%q;B2[i]=((B2[i]%q)+q)%q;}}
 double w=(cos(2*M_PI*mx/Lx)+cos(2*M_PI*my/Ly)+cos(2*M_PI*mz/Lz))/3;w=acos(w);
 double a0=0;
 for(int t=0;t<=T;t++){
  if(t%ev==0||t==T){double r=0,cc=0,d2=0,m=0,m2=0;long nz=0,big=0;double rawr=0;
   for(long i=0;i<V;i++){int d=A2[i]-A[i];rawr+=d*cs[i];if(q){if(d>q/2)d-=q;else if(d<-(q/2))d+=q;}r+=d*cs[i];cc+=cs[i]*cs[i];d2+=(double)d*d;nz+=d!=0;m+=A[i];m2+=(double)A[i]*A[i];}
   r/=cc;rawr/=cc;if(t==0)a0=r;m/=V;
   auto&h=acc[t];double x=r/a0;h[0]+=x;h[1]+=x*x;h[2]+=rawr/a0;h[3]+=(double)nz/V;h[4]+=d2/V;h[5]+=sqrt(m2/V-m*m);h[6]+=1;theo[t]=kind=="d"?cos(w*t)+sin(w*t)*tan(w/2):sin(w*(t+1))/sin(w);}
  step(A,B);swap(A,B);step(A2,B2);swap(A2,B2);}
 }
 printf("# t wave_law response stderr raw frac_changed <d^2> bg_rms\n");
 for(int t=0;t<=T;t++)if(acc[t][6]>0){auto&h=acc[t];double N=h[6],m=h[0]/N,sd=N>1?sqrt(fabs(h[1]/N-m*m)/(N-1)):0;printf("%d %.4f %.4f %.4f %.4f %.4f %.4f %.4f\n",t,theo[t],m,sd,h[2]/N,h[3]/N,h[4]/N,h[5]/N);}
}
