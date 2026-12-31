// All singles and pairs on a z-uniform (or z-periodic) balanced colouring; static law: a cell flips iff its perturbed neighbour sum is outside 2..4.
// usage: cand FILE LX LY PZ T TM DM [triples n seed]; file: PZ blocks of LX rows of LY digits. first cell: all cells of the period.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; int LX,LY,PZ; vector<int> c; inline int md(int a,int m){a%=m;return a<0?a+m:a;}
inline int col(int x,int y,int z){return c[(md(z,PZ)*LX+md(x,LX))*LY+md(y,LY)];}
const int N[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};
struct H{static const int M=1<<16;vector<ll>k;vector<char>v;vector<int>u;H():k(M,-1),v(M,0){} int s(ll q){int i=(unsigned long long)q*0x9E3779B97F4A7C15ull>>48;while(k[i]!=-1&&k[i]!=q)i=(i+1)&(M-1);return i;} char get(ll q){int i=s(q);return k[i]==q?v[i]:0;} void set(ll q,char w){int i=s(q);if(k[i]==-1){k[i]=q;u.push_back(i);}v[i]=w;} void clr(){for(int i:u){k[i]=-1;v[i]=0;}u.clear();}}D;
inline ll K(int x,int y,int z){return ((ll)(x+2000)<<24)|((ll)(y+2000)<<12)|(z+2000);} inline void U(ll k,int&x,int&y,int&z){z=(k&4095)-2000;y=((k>>12)&4095)-2000;x=(k>>24)-2000;}
struct E{int t,x,y,z;}; int farxy,farz;
int sim0(const vector<E>&er,int T,vector<int>&h){h.clear();D.clr();vector<ll> act,cand;farxy=farz=0;int p0=(er[0].x+er[0].y+er[0].z)&1; // parity p0 updated at even ticks
 for(int t=0;t<=T;t++){int p=(p0+t)&1;cand.clear();for(ll k:act){int x,y,z;U(k,x,y,z);if(((x+y+z)&1)==p)cand.push_back(k);else for(auto&n:N)cand.push_back(K(x+n[0],y+n[1],z+n[2]));}
  sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());vector<ll> fl;
  for(ll k:cand){int x,y,z;U(k,x,y,z);int S=0;for(auto&n:N)S+=col(x+n[0],y+n[1],z+n[2])^D.get(K(x+n[0],y+n[1],z+n[2]));if(S<2||S>4)fl.push_back(k);}
  for(ll k:fl)D.set(k,D.get(k)^1);for(auto&e:er)if(e.t==t){ll k=K(e.x,e.y,e.z);D.set(k,D.get(k)^1);cand.push_back(k);}
  for(ll k:cand)act.push_back(k);sort(act.begin(),act.end());act.erase(unique(act.begin(),act.end()),act.end());size_t m=0;for(ll k:act)if(D.get(k)){act[m++]=k;int x,y,z;U(k,x,y,z);farxy=max(farxy,max(abs(x-er[0].x),abs(y-er[0].y)));farz=max(farz,abs(z-er[0].z));}act.resize(m);h.push_back(m);if(m>1500||D.u.size()>50000)return -1;}
 return h.back();}

struct Run{vector<ll> act,cand,fl;int p0;void start(const E&e){D.clr();act.clear();p0=(e.x+e.y+e.z+e.t)&1;}
 void tick(int t,const vector<E>&er){int p=(p0+t)&1;cand.clear();for(ll k:act){int x,y,z;U(k,x,y,z);if(((x+y+z)&1)==p)cand.push_back(k);else for(auto&n:N)cand.push_back(K(x+n[0],y+n[1],z+n[2]));}
  sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());fl.clear();
  for(ll k:cand){int x,y,z;U(k,x,y,z);int S=0;for(auto&n:N)S+=col(x+n[0],y+n[1],z+n[2])^D.get(K(x+n[0],y+n[1],z+n[2]));if(S<2||S>4)fl.push_back(k);}
  for(ll k:fl)D.set(k,D.get(k)^1);for(auto&e:er)if(e.t==t){ll k=K(e.x,e.y,e.z);D.set(k,D.get(k)^1);cand.push_back(k);}
  for(ll k:cand)act.push_back(k);sort(act.begin(),act.end());act.erase(unique(act.begin(),act.end()),act.end());size_t m=0;for(ll k:act)if(D.get(k))act[m++]=k;act.resize(m);}};
inline int zz(ll k){return (int)(k&4095)-2000;}
int per,cert_t,core,mxw,side,emit,nr;Run R; // emit: runners sent per period (0 = bounded for ever)
// Exact certificate. (1) Cells beyond a gap > 6 in z that form the same set two ticks later, moved outwards by 2, run away for ever (nothing is faster
// than one cell per tick, the colouring does not depend on z): they are taken out. (2) The rest is followed until it returns exactly (Brent).
void strip(vector<ll>&S){ // S: state two ticks ago, R.act: now
 for(int sg:{1,-1}){vector<int> z;for(ll k:S)z.push_back(sg*zz(k));sort(z.begin(),z.end());z.erase(unique(z.begin(),z.end()),z.end());if(z.empty())return;
  for(size_t i=0;i<z.size();i++){if(i&&z[i]-z[i-1]<=6)continue;int lo=z[i];vector<ll> A,B;for(ll k:S)if(sg*zz(k)>=lo)A.push_back(k+2*sg);for(ll k:R.act)if(sg*zz(k)>=lo-2)B.push_back(k);
   if(A.empty()||A!=B)continue; if(i==0&&false)continue;for(ll k:B)D.set(k,0);vector<ll> n;for(ll k:R.act)if(sg*zz(k)<lo-2)n.push_back(k);R.act=n;nr++;emit++;break;}}}
int certify(const vector<E>&er,int Tmax){int tl=0;for(auto&e:er)tl=max(tl,e.t);R.start(er[0]);mxw=side=nr=emit=0;int t=0;for(;t<=tl+1;t++){R.tick(t,er);mxw=max(mxw,(int)R.act.size());}
 vector<ll> S,A=R.act;int pw=2,lam=0;emit=0;cert_t=t; auto sd=[&]{for(ll k:R.act){int x,y,z;U(k,x,y,z);side=max(side,max(abs(x-er[0].x),abs(y-er[0].y)));}};
 while(t<Tmax){S=R.act;R.tick(t++,er);sd();R.tick(t++,er);sd();mxw=max(mxw,(int)R.act.size());if(R.act.size()>1200||D.u.size()>60000)return 2;strip(S);lam+=2;
  if(R.act==A){per=lam;core=A.size();cert_t=t-lam;return emit?1:0;} if(lam>=pw){A=R.act;pw=max(pw*2,16);lam=0;emit=0;}}
 return 2;}
int main(int ac,char**av){ // reach FILE LX LY DS DZ : do the windows of certwide cover all pairs? influence set W(e) of every single error (runners on the hit line apart)
 ifstream f(av[1]);LX=atoi(av[2]);LY=atoi(av[3]);int DS=atoi(av[4]),DZ=atoi(av[5]),DL=atoi(av[6]);PZ=1;string l;while(f>>l)for(char q:l)c.push_back(q-'0');
 vector<set<array<int,3>>> W(LX*LY);vector<int> line(LX*LY,0);int settle=0,pm=0,h=0,w=0;
 for(int x=0;x<LX;x++)for(int y=0;y<LY;y++){int i=x*LY+y;vector<E> er={{0,x,y,0}};certify(er,40000);int p=per,t0=cert_t;settle=max(settle,t0);pm=max(pm,p);line[i]=nr>0;
   if(line[i]){ if(core){puts("line error leaves a core");return 1;} // check: at every tick only cells of the hit column wrong
     R.start(er[0]);for(int t=0;t<60;t++){R.tick(t,er);for(ll k:R.act){int a,b,z;U(k,a,b,z);if(a!=x||b!=y){puts("line error leaves its column");return 1;}}}W[i].insert({x,y,0});continue;}
   R.start(er[0]);for(int t=0;t<=t0+p+2;t++){R.tick(t,er);for(ll k:R.act){int a,b,z;U(k,a,b,z);W[i].insert({a,b,z});h=max(h,abs(z));w=max(w,abs(a-x)+abs(b-y));}}}
 printf("singles: settled by tick %d, longest period %d, influence at most %d sideways (L1), %d in z; line cells:",settle,pm,w,h);for(int i=0;i<LX*LY;i++)if(line[i])printf(" (%d,%d)",i/LY,i%LY);puts("");
 int m1=0,z1=0,m2=0,m3=99;for(int i=0;i<LX*LY;i++)for(int j=0;j<LX*LY;j++)for(int sx=-3;sx<=3;sx++)for(int sy=-3;sy<=3;sy++){int dx=j/LY+sx*LX-i/LY,dy=j%LY+sy*LY-i%LY,d=abs(dx)+abs(dy);
   if(line[i]&&line[j]){if(d)m3=min(m3,d);continue;}
   for(auto&a:W[i])for(auto&b:W[j]){int e=abs(a[0]-b[0]-sx*LX)+abs(a[1]-b[1]-sy*LY);if(line[i]||line[j]){if(e<=2)m2=max(m2,d);}else if(e<=2){m1=max(m1,d);z1=max(z1,abs(a[2]-b[2])+2-e);}}}
 printf("two errors off the lines can meet only if at most %d sideways and %d in z (window %d, %d); line error and other error only if at most %d sideways (window %d); two different lines at least %d apart\n",m1,z1,DS,DZ,m2,DL,m3);
 puts(m1<=DS&&z1<=DZ&&m2<=DL&&m3>=3?"COVERED":"NOT COVERED");}
