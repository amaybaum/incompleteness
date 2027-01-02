#include <array>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <algorithm>
#include <map>
#include <set>
using namespace std; typedef signed char sc;
static const int B=17; static const int NC=B*B*B*B; // values -8..8
struct V{int a[4];}; static int code(const int*a){return ((a[0]+8)*B+(a[1]+8))*B*B+(a[2]+8)*B+(a[3]+8);} static void dec(int c,int*a){a[3]=c%B-8;c/=B;a[2]=c%B-8;c/=B;a[1]=c%B-8;c/=B;a[0]=c-8;}
static int P[8][4]; static int out_[NC]; static char used[NC]; static int Wmode=0; static bool lone1=true;
static int act(int g,int c){int a[4],b[4];dec(c,a);for(int i=0;i<4;i++)b[P[g&7][i]]=(g&8)?-a[i]:a[i];return code(b);}
static map<int,vector<int>> optc;
static vector<int>& options(int c){auto it=optc.find(c);if(it!=optc.end())return it->second;vector<int> o;int a[4];dec(c,a);int A=a[0]+a[1]+a[2]+a[3],E=0;for(int i=0;i<4;i++)E+=a[i]*a[i];
 unsigned st=0;for(int g=0;g<16;g++)if(act(g,c)==c)st|=1u<<g; int b[4];
 for(b[0]=-8;b[0]<=8;b[0]++)for(b[1]=-8;b[1]<=8;b[1]++)for(b[2]=-8;b[2]<=8;b[2]++){b[3]=A-b[0]-b[1]-b[2];if(abs(b[3])>8)continue;if(b[0]*b[0]+b[1]*b[1]+b[2]*b[2]+b[3]*b[3]!=E)continue;int k=code(b);unsigned s2=0;for(int g=0;g<16;g++)if(act(g,k)==k)s2|=1u<<g;if(s2==st)o.push_back(k);}
 return optc[c]=o;}
struct Cell{int x,y;int a[4];}; typedef vector<Cell> St; static const int dx[4]={1,-1,0,0},dy[4]={0,0,1,-1};
static long hits=0,nodes=0,undec=0,stand=0,wide=0; static int Tm=48,Wm=9; static vector<int> assigned; static St seed; static vector<array<int,5>> s0;
static vector<array<int,5>> canon(const St&s,int&mx,int&my,int&w){mx=my=1000;int Mx=-1000,My=-1000;for(auto&c:s){mx=min(mx,c.x);my=min(my,c.y);Mx=max(Mx,c.x);My=max(My,c.y);}w=max(Mx-mx,My-my);vector<array<int,5>> v;for(auto&c:s)v.push_back({(c.x-mx)*64+(c.y-my),c.a[0],c.a[1],c.a[2],c.a[3]});sort(v.begin(),v.end());return v;}
static set<vector<int>> seen; static int m0x,m0y; static int quiet=0; static bool rnd=false; static int hitlim=40;
static void assign(int c,int o){for(int g=0;g<16;g++){out_[act(g,c)]=act(g,o);used[act(g,o)]=1;}}
static void unassign(int c,int o){for(int g=0;g<16;g++){out_[act(g,c)]=-1;used[act(g,o)]=0;}}
static void go(St s,int t,int depth){nodes++;
 for(;t<Tm;t++){
  for(auto&c:s){int k=code(c.a);if(out_[k]==-1){ // undecided odd class
     auto&o=options(k); if(rnd){vector<int> f;for(int q:o)if(!used[q])f.push_back(q);if(f.empty())return;int q=f[rand()%f.size()];assign(k,q);assigned.push_back(k);go(s,t,depth+1);assigned.pop_back();unassign(k,q);return;}
     for(int q:o)if(!used[q]){assign(k,q);assigned.push_back(k);go(s,t,depth+1);assigned.pop_back();unassign(k,q);}return;}}
  St n;n.reserve(s.size()*3);for(auto&c:s){int o[4];dec(out_[code(c.a)],o);for(int i=0;i<4;i++)if(o[i]){int X=c.x+dx[i],Y=c.y+dy[i];bool f=false;for(auto&d:n)if(d.x==X&&d.y==Y){d.a[i]=o[i];f=true;break;}if(!f){Cell d;d.x=X;d.y=Y;memset(d.a,0,sizeof d.a);d.a[i]=o[i];n.push_back(d);}}}
  s.swap(n);int mx,my,w;auto v=canon(s,mx,my,w);if(w>Wm){wide++;return;}
  if(v==s0){int sx=mx-m0x,sy=my-m0y;if(sx==0&&sy==0){stand++;return;} if(abs(sx)==t+1||abs(sy)==t+1)return; hits++;
    int E=0;for(auto&c:seed)for(int i=0;i<4;i++)E+=c.a[i]*c.a[i];
    if((int)hits<=hitlim){printf("HIT E=%d T=%d shift %d,%d seed",E,t+1,sx,sy);for(auto&c:seed)printf(" (%d,%d:%d,%d,%d,%d)",c.x,c.y,c.a[0],c.a[1],c.a[2],c.a[3]);printf(" rule");for(int k:assigned){int a[4],o[4];dec(k,a);dec(out_[k],o);printf(" [%d,%d,%d,%d>%d,%d,%d,%d]",a[0],a[1],a[2],a[3],o[0],o[1],o[2],o[3]);}printf("\n");}
    return;}
 } undec++;}
static int slots[64][3],ns; static long seeds=0; static int part=0,nparts=1;
static void runseed(vector<int>&val){St s;for(int i=0;i<ns;i++)if(val[i]){bool f=false;for(auto&c:s)if(c.x==slots[i][0]&&c.y==slots[i][1]){c.a[slots[i][2]]=val[i];f=true;}if(!f){Cell c;c.x=slots[i][0];c.y=slots[i][1];memset(c.a,0,sizeof c.a);c.a[slots[i][2]]=val[i];s.push_back(c);}}
 seeds++;seed=s;int w;s0=canon(s,m0x,m0y,w);go(s,0,0);}
static int N3;static int slotimg[8][64];
static bool minimal(vector<int>&val){for(int g=1;g<16;g++){int cmp=0;static int im[64];for(int i=0;i<ns;i++)im[slotimg[g&7][i]]=(g&8)?-val[i]:val[i];for(int i=0;i<ns;i++){if(im[i]!=val[i]){cmp=im[i]>val[i]?1:-1;break;}}if(cmp>0)return false;}return true;}
static void enumr(int i,int E,vector<int>&val){if(E==0){if(minimal(val)){if(seeds%nparts==part)runseed(val);else seeds++;}return;}if(i==ns)return;enumr(i+1,E,val);for(int a=1;a*a<=E;a++)for(int g=-1;g<=1;g+=2){val[i]=g*a;enumr(i+1,E-a*a,val);val[i]=0;}}
int main(int ac,char**av){int E=atoi(av[1]);int par=atoi(av[2]);Wmode=atoi(av[3]);long nr=atol(av[4]);part=atoi(av[5]);nparts=atoi(av[6]);if(ac>7)hitlim=atoi(av[7]);
 // symmetries: images of directions
 int n=0;for(int sw=0;sw<2;sw++)for(int fx=0;fx<2;fx++)for(int fy=0;fy<2;fy++){for(int c=0;c<4;c++){int X=dx[c],Y=dy[c];if(fx)X=-X;if(fy)Y=-Y;if(sw)swap(X,Y);for(int d=0;d<4;d++)if(dx[d]==X&&dy[d]==Y)P[n][c]=d;}n++;}
 for(int k=0;k<NC;k++){int a[4],o[4];dec(k,a);int A=a[0]+a[1]+a[2]+a[3];out_[k]=-1;if(A%2==0){bool ok=true;for(int i=0;i<4;i++){o[i]=A/2-a[i^1];if(abs(o[i])>8)ok=false;}out_[k]=ok?code(o):-2;}else if(Wmode==1){for(int i=0;i<4;i++)o[i]=-a[i^1];out_[k]=code(o);}}
 if(Wmode==0){int a[4]={1,0,0,0},o[4]={0,1,0,0};assign(code(a),code(o));}
 if(Wmode==3){for(int k=0;k<NC;k++)if(out_[k]==-1){int a[4],o[4];dec(k,a);int e=0;for(int i=0;i<4;i++)e+=a[i]*a[i];for(int i=0;i<4;i++)o[i]=e==1?a[i^1]:a[i];out_[k]=code(o);}Tm=60;Wm=12;}
 if(Wmode==2){int a[4]={1,0,0,0},o[4]={1,0,0,0};assign(code(a),code(o));}
 ns=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if((i+j)%2==par)for(int c=0;c<4;c++){slots[ns][0]=i;slots[ns][1]=j;slots[ns][2]=c;ns++;}
 n=0;for(int sw=0;sw<2;sw++)for(int fx=0;fx<2;fx++)for(int fy=0;fy<2;fy++,n++)for(int i=0;i<ns;i++){int X=slots[i][0]-1,Y=slots[i][1]-1;if(fx)X=-X;if(fy)Y=-Y;if(sw)swap(X,Y);X++;Y++;int c=P[n][slots[i][2]];for(int k=0;k<ns;k++)if(slots[k][0]==X&&slots[k][1]==Y&&slots[k][2]==c)slotimg[n][i]=k;}
 vector<int> val(ns,0);
 if(nr==0)enumr(0,E,val);else{srand(12345+part);rnd=true;for(long q=0;q<nr;q++){fill(val.begin(),val.end(),0);int e=7+rand()%10;while(e>0){int i=rand()%ns;if(val[i])continue;int a=(e>=4&&rand()%4==0)?2:1;if(e>=9&&rand()%12==0)a=3;val[i]=(rand()%2)?a:-a;e-=a*a;int cnt=0;for(int z:val)cnt+=z!=0;if(cnt>=ns)break;}runseed(val);}}
 printf("E=%d class %d mode %d random %ld part %d/%d: starts %ld branches %ld | hits %ld standing %ld too wide %ld undecided at %d: %ld\n",E,par,Wmode,nr,part,nparts,seeds,nodes,hits,stand,wide,Tm,undec);}
