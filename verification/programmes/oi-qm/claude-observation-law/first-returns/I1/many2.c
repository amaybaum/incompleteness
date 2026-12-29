#include <stdio.h>
#include <stdlib.h>
#include <string.h>
static int R=3; static int NEAR=0; typedef long long ll;
static int sg(ll a){return (a>0)-(a<0);} 
static void stp(int n,ll*x,ll*v){ll F[16];for(int i=0;i<n;i++){F[i]=0; if(NEAR){ll dr=R+1,dl=R+1;int cr=0,cl=0;for(int j=0;j<n;j++){ll d=x[j]-x[i];if(d>0&&d<=R){if(d<dr){dr=d;cr=1;}else if(d==dr)cr++;}if(d<0&&-d<=R){d=-d;if(d<dl){dl=d;cl=1;}else if(d==dl)cl++;}}F[i]=cr-cl;continue;}for(int j=0;j<n;j++){ll d=x[j]-x[i];if(d&&d<=R&&d>=-R)F[i]+=sg(d);}}for(int i=0;i<n;i++){v[i]+=F[i];x[i]+=v[i];}}
static void inv(int n,ll*x,ll*v){for(int i=0;i<n;i++)x[i]-=v[i];ll F[16];for(int i=0;i<n;i++){F[i]=0;for(int j=0;j<n;j++){ll d=x[j]-x[i];if(d&&d<=R&&d>=-R)F[i]+=sg(d);}}for(int i=0;i<n;i++)v[i]-=F[i];}
static int bound(ll r,ll w){ for(int t=0;t<200;t++){ if(r>R||r<-R)return 0; w-=2*sg(r); r+=w;} return 1;}
/* 0 free,1 pair+one,2 together at limit ,3 = comoving/other */
static int fate(ll*x,ll*v,int dir,int T){ for(int t=0;t<T;t++){ if(dir>0)stp(3,x,v); else inv(3,x,v);
  for(int k=0;k<3;k++){int i=(k+1)%3,j=(k+2)%3; ll d=2*x[k]-x[i]-x[j],rel=(2*v[k]-v[i]-v[j])*dir; if(llabs(x[i]-x[j])<=R&&llabs(d)>6*R+6&&sg(d)*sg(rel)>0&&bound(x[i]-x[j],v[i]-v[j]))return 1; if(llabs(x[i]-x[j])<=R&&llabs(d)>6*R+6&&rel==0&&bound(x[i]-x[j],v[i]-v[j]))return 4;}
  int a=0,b=1,c=2,q; if(x[a]>x[b]){q=a;a=b;b=q;} if(x[b]>x[c]){q=b;b=c;c=q;} if(x[a]>x[b]){q=a;a=b;b=q;}
  if(x[b]-x[a]>R&&x[c]-x[b]>R&&(v[b]-v[a])*dir>=0&&(v[c]-v[b])*dir>=0) return ((v[b]==v[a])||(v[c]==v[b]))?3:0; }
 return 2;}
static unsigned long long s=88172645463325252ULL; static unsigned rnd(){s^=s<<13;s^=s>>7;s^=s<<17;return (unsigned)(s>>20);}
int main(int c,char**a){ if(c>2)NEAR=1; if(a[1][0]=='k'){NEAR=1;for(int sp=1;sp<=3;sp++)for(int N=2;N<=12;N++){ll x[16],v[16];for(int i=0;i<N;i++){x[i]=sp*i;v[i]=0;}ll x0[16];memcpy(x0,x,sizeof x);int t,rec=0,w=0;for(t=1;t<=1000000;t++){stp(N,x,v);int same=1;ll mx=x[0],mn=x[0];for(int i=0;i<N;i++){if(v[i]||x[i]!=x0[i])same=0;if(x[i]>mx)mx=x[i];if(x[i]<mn)mn=x[i];}if(mx-mn>w)w=mx-mn;if(same){rec=1;break;}if(mx-mn>40*N)break;}printf("cold spacing %d N=%d: %s t=%d maxwidth %d\n",sp,N,rec?"RECURS exactly":"no recurrence/escape",t,w);}return 0;} if(a[1][0]=='c'){ long M[5][5]={{0}};long n=0,dup=0; for(int x2=-8;x2<=8;x2++)for(int x3=-8;x3<=8;x3++)for(int v2=-6;v2<=6;v2++)for(int v3=-6;v3<=6;v3++){
   if((x2==0&&v2==0)||(x3==0&&v3==0)||(x2==x3&&v2==v3)){dup++;continue;} ll x[3]={0,x2,x3},v[3]={0,v2,v3},X[3],V[3];memcpy(X,x,sizeof x);memcpy(V,v,sizeof v);n++;
   int p=fate(x,v,-1,3000),f=fate(X,V,1,3000);M[p][f]++;}
  printf("states %ld excluded(double occupancy) %ld\nrows=past cols=future: free, pair+1, together, free with a co-moving pair, pair+1 co-moving\n",n,dup);for(int i=0;i<5;i++)printf("%ld %ld %ld %ld %ld\n",M[i][0],M[i][1],M[i][2],M[i][3],M[i][4]); }
 else { for(int N=2;N<=8;N++){ll life[200];int et=0;for(int r=0;r<200;r++){ll x[16],v[16];for(int i=0;i<N;i++){again:x[i]=rnd()%(R+1);v[i]=(int)(rnd()%3)-1;for(int j=0;j<i;j++)if(x[j]==x[i]&&v[j]==v[i])goto again;}
   ll t;for(t=1;t<=100000;t++){stp(N,x,v);ll y[16];memcpy(y,x,sizeof y);for(int i=1;i<N;i++)for(int j=i;j&&y[j]<y[j-1];j--){ll q=y[j];y[j]=y[j-1];y[j-1]=q;}int g=0;for(int i=1;i<N;i++)if(y[i]-y[i-1]>4*R)g=1;if(g)break;} life[r]=t;if(t>100000)et++;}
   for(int i=1;i<200;i++)for(int j=i;j&&life[j]<life[j-1];j--){ll q=life[j];life[j]=life[j-1];life[j-1]=q;} printf("N=%d never escaped by 1e5: %d/200; quartiles %lld %lld %lld\n",N,et,life[50],life[100],life[150]);}}
}
