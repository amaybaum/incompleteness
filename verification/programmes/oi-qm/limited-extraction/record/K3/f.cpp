// law F of W1/HELD.md, own code from the text. kinds 0 rest,1 +x,2 +y,3 -x,4 -y
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cmath>
#include <vector>
#include <random>
using namespace std;
const int L=64;typedef unsigned char u8;u8 n[5][L][L],h[5][L][L],t[L][L];int J=2;bool cap=true;long ev=0;
const int dx[5]={0,1,0,-1,0},dy[5]={0,0,1,0,-1};inline int W(int a){return a&(L-1);}
inline int nb(int k,int x,int y){return n[k][W(x+1)][y]+n[k][W(x-1)][y]+n[k][x][W(y+1)]+n[k][x][W(y-1)];}
// remove kind a at P and put b; compute energy by sequential single changes
int flip(int k,int x,int y){int s=n[k][x][y]?-1:1;int e=s*((k>0)-J*nb(k,x,y));n[k][x][y]^=1;return e;}
bool pay(int f,int x,int y,int dE){int q=h[f][x][y]-dE;if(cap&&(q<0||q>15))return false;h[f][x][y]=q;ev++;return true;}
void exA(int x,int y){bool a=n[1][x][y],c=n[3][x][y],b=n[2][x][y],d=n[4][x][y];if(!((a&&c&&!b&&!d)||(!a&&!c&&b&&d)))return;
 int e=0;for(int k=1;k<5;k++)e+=flip(k,x,y);if(!pay(0,x,y,e))for(int k=1;k<5;k++)flip(k,x,y);}
void exB(int x,int y,int ax,int s){int X=ax?x:W(x+1),Y=ax?W(y+1):y;int p=ax?2:1,m=p+2;int a=s?p:m,b=s?m:p; // a at first, b at second
 bool A=n[a][x][y],B=n[b][X][Y],r=n[0][x][y],R=n[0][X][Y];if(!((A&&B&&!r&&!R)||(!A&&!B&&r&&R)))return;
 int e=flip(a,x,y)+flip(b,X,Y)+flip(0,x,y)+flip(0,X,Y);if(!pay(1+ax,x,y,e)){flip(a,x,y);flip(b,X,Y);flip(0,x,y);flip(0,X,Y);}}
void exC(int x,int y,int ax,int k){int X=ax?x:W(x+1),Y=ax?W(y+1):y;bool r=n[0][x][y],R=n[0][X][Y],a=n[k][x][y],A=n[k][X][Y];
 if(!((r&&!a&&!R&&A)||(!r&&a&&R&&!A)))return;int e=flip(0,x,y)+flip(0,X,Y)+flip(k,x,y)+flip(k,X,Y);
 if(!pay(3+ax,x,y,e)){flip(0,x,y);flip(0,X,Y);flip(k,x,y);flip(k,X,Y);}}
void shift(u8 (*q)[L],int k,int s){for(int x=0;x<L;x++)for(int y=0;y<L;y++)t[W(x+s*dx[k])][W(y+s*dy[k])]=q[x][y];memcpy(q,t,sizeof t);}
void coll(bool back){for(int i0=0;i0<98;i0++){int i=back?97-i0:i0;
 if(i<2){for(int x=0;x<L;x++)for(int y=0;y<L;y++)if(((x+y)&1)==i)exA(x,y);continue;}
 int c=(i-2)%8,o=(i-2)/8,ax=o/6,q=o%6;for(int x=0;x<L;x++)for(int y=0;y<L;y++){int u=ax?y:x,v=ax?x:y;if((u&3)+4*(v&1)!=c)continue;if(q<2)exB(x,y,ax,q);else exC(x,y,ax,q-1);}}}
void step(){coll(false);for(int k=0;k<5;k++){shift(n[k],k,1);shift(h[k],k,1);}}
void back(){for(int k=0;k<5;k++){shift(n[k],k,-1);shift(h[k],k,-1);}coll(true);}
void cons(long*r){long N=0,E=0,px=0,py=0,H=0;for(int k=0;k<5;k++)for(int x=0;x<L;x++)for(int y=0;y<L;y++){int a=n[k][x][y];N+=a;px+=a*dx[k];py+=a*dy[k];H+=h[k][x][y];if(a)E+=2*(k>0)-J*nb(k,x,y);}r[0]=N;r[1]=px;r[2]=py;r[3]=E/2+H;r[4]=H;}
int clus(int k){static int st[L*L];static bool s[L][L];memset(s,0,sizeof s);int b=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++)if(n[k][x][y]&&!s[x][y]){int c=0,m=0;st[m++]=x*L+y;s[x][y]=1;while(m){int q=st[--m];c++;for(int d=1;d<5;d++){int X=W(q/L+dx[d]),Y=W(q%L+dy[d]);if(n[k][X][Y]&&!s[X][Y]){s[X][Y]=1;st[m++]=X*L+Y;}}}if(c>b)b=c;}return b;}
double T_of(double mean){double lo=.05,hi=50;for(int i=0;i<60;i++){double m=(lo+hi)/2,z=0,s=0;for(int q=0;q<16;q++){double w=exp(-q/m);z+=w;s+=q*w;}(s/z<mean?lo:hi)=m;}return lo;}
int main(int c,char**v){double T=atof(v[1]);J=atoi(v[2]);int S=atoi(v[3]),mode=atoi(v[4]);mt19937 g(atoi(v[5]));if(c>6)cap=false;
 uniform_real_distribution<double>U(0,1);double z=0;for(int q=0;q<16;q++)z+=exp(-q/T);
 int disc=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++){bool in=(x-32)*(x-32)+(y-32)*(y-32)<=196&&mode==0;if(in){n[0][x][y]=1;disc++;}else for(int k=0;k<5;k++)n[k][x][y]=U(g)<(mode?(k?.055:.2):.06);
  for(int k=0;k<5;k++){double r=U(g)*z,w=0;int q=0;for(;q<15;q++){w+=exp(-q/T);if(r<w)break;}h[k][x][y]=q;}}
 static u8 n0[5][L][L],h0[5][L][L];memcpy(n0,n,sizeof n);memcpy(h0,h,sizeof h);long a[5],b[5];cons(a);printf("T0 %.2f J %d N %ld: ",T,J,a[0]);int bad=0;
 for(int s=0;s<=S;s++){if(s%(S/5)==0){cons(b);bad+=memcmp(a,b,4*sizeof(long))!=0;int N0=0;for(int x=0;x<L;x++)for(int y=0;y<L;y++)N0+=n[0][x][y];printf("[%d] rest %d of %d, T %.2f; ",s,clus(0),N0,T_of(b[4]/(5.*L*L)));}if(s<S)step();}
 if(S<=3000){for(int s=0;s<S;s++)back();printf("back exact %d ",!memcmp(n0,n,sizeof n)&&!memcmp(h0,h,sizeof h));}
 printf("conservation faults %d exchanges %ld\n",bad,ev);}
