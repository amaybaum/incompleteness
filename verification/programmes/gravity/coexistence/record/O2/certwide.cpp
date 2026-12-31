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
int main(int ac,char**av){ // certwide FILE LX LY MODE ...   A TM DZ DS : near pairs;  B x0 y0 TM DZ DS : first cell fixed (a line cell), second before or after;  T n TM DM seed : random triples;  X t x y z ... : one error set
 ifstream f(av[1]);LX=atoi(av[2]);LY=atoi(av[3]);PZ=1;string l;while(f>>l)for(char q:l)c.push_back(q-'0');const int Tm=getenv("TMAX")?atoi(getenv("TMAX")):40000;char mo=av[4][0];auto A=[&](int i){return atoi(av[i]);};
 ll n=0,cnt[3]={0,0,0};int mp=0,mc=0,mw=0,ms=0,sh=0;set<int> P;auto one=[&](const vector<E>&er){n++;int r=certify(er,Tm);cnt[r]++;if(!r){mp=max(mp,per);P.insert(per);mc=max(mc,core);mw=max(mw,mxw);ms=max(ms,side);}else if(sh++<6||mo=='X'){printf("%s:",r==1?"GROWS FOR EVER":"undecided");for(auto&e:er)printf(" (%d;%d,%d,%d)",e.t,e.x,e.y,e.z);if(r==1)printf(" returns after %d ticks, runners sent %d",per,emit);puts("");}};
 if(mo=='A'){int TM=A(5),DZ=A(6),DS=A(7);for(int x=0;x<LX;x++)for(int y=0;y<LY;y++)for(int t=0;t<=TM;t++)for(int dx=-DS;dx<=DS;dx++)for(int dy=-DS+abs(dx);dy<=DS-abs(dx);dy++)for(int dz=0;dz<=DZ;dz++)if(((dx+dy+dz+t)&1)==0&&(t||dx||dy||dz))one({{0,x,y,0},{t,x+dx,y+dy,dz}});}
 if(mo=='B'){int x=A(5),y=A(6),TM=A(7),DZ=A(8),DS=A(9);for(int t=-TM;t<=TM;t++)for(int dx=-DS;dx<=DS;dx++)for(int dy=-DS+abs(dx);dy<=DS-abs(dx);dy++)for(int dz=0;dz<=DZ;dz++)if(((dx+dy+dz+t)&1)==0&&(t||dx||dy||dz))one({{t<0?-t:0,x,y,0},{t<0?0:t,x+dx,y+dy,dz}});}
 if(mo=='T'){mt19937_64 g(A(8));int TM=A(6),DM=A(7);for(int i=0;i<A(5);i++){vector<E> er={{0,(int)(g()%LX),(int)(g()%LY),0}};while(er.size()<3){int dx=(int)(g()%(2*DM+1))-DM,dy=(int)(g()%(2*DM+1))-DM,dz=(int)(g()%(2*DM+1))-DM,t=g()%(TM+1);if(!((dx+dy+dz+t)&1))er.push_back({t,er[0].x+dx,er[0].y+dy,dz});}one(er);}}
 if(mo=='X'){vector<E> er;for(int i=5;i+3<ac;i+=4)er.push_back({A(i),A(i+1),A(i+2),A(i+3)});one(er);}
 printf("%s %s: error sets %lld; bounded for ever %lld, growing for ever %lld, undecided %lld; longest period %d (%zu different), largest lasting core %d, largest number wrong %d, sideways %d\n",av[1],av[4],n,cnt[0],cnt[1],cnt[2],mp,P.size(),mc,mw,ms);}
