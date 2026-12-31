// All singles and pairs on a z-uniform (or z-periodic) balanced colouring; static law: a cell flips iff its perturbed neighbour sum is outside 2..4.
// usage: cand FILE LX LY PZ T TM DM [triples n seed]; file: PZ blocks of LX rows of LY digits. first cell: all cells of the period.
#include <bits/stdc++.h>
using namespace std; typedef long long ll; int LX,LY,PZ; vector<int> c; inline int md(int a,int m){a%=m;return a<0?a+m:a;}
inline int col(int x,int y,int z){return c[(md(z,PZ)*LX+md(x,LX))*LY+md(y,LY)];}
const int N[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};
struct H{static const int M=1<<16;vector<ll>k;vector<char>v;vector<int>u;H():k(M,-1),v(M,0){} int s(ll q){int i=(unsigned long long)q*0x9E3779B97F4A7C15ull>>48;while(k[i]!=-1&&k[i]!=q)i=(i+1)&(M-1);return i;} char get(ll q){int i=s(q);return k[i]==q?v[i]:0;} void set(ll q,char w){int i=s(q);if(k[i]==-1){k[i]=q;u.push_back(i);}v[i]=w;} void clr(){for(int i:u){k[i]=-1;v[i]=0;}u.clear();}}D;
inline ll K(int x,int y,int z){return ((ll)(x+2000)<<24)|((ll)(y+2000)<<12)|(z+2000);} inline void U(ll k,int&x,int&y,int&z){z=(k&4095)-2000;y=((k>>12)&4095)-2000;x=(k>>24)-2000;}
struct E{int t,x,y,z;}; int farxy,farz;
int sim(const vector<E>&er,int T,vector<int>&h){h.clear();D.clr();vector<ll> act,cand;farxy=farz=0;int p0=(er[0].x+er[0].y+er[0].z)&1; // parity p0 updated at even ticks
 for(int t=0;t<=T;t++){int p=(p0+t)&1;cand.clear();for(ll k:act){int x,y,z;U(k,x,y,z);if(((x+y+z)&1)==p)cand.push_back(k);else for(auto&n:N)cand.push_back(K(x+n[0],y+n[1],z+n[2]));}
  sort(cand.begin(),cand.end());cand.erase(unique(cand.begin(),cand.end()),cand.end());vector<ll> fl;
  for(ll k:cand){int x,y,z;U(k,x,y,z);int S=0;for(auto&n:N)S+=col(x+n[0],y+n[1],z+n[2])^D.get(K(x+n[0],y+n[1],z+n[2]));if(S<2||S>4)fl.push_back(k);}
  for(ll k:fl)D.set(k,D.get(k)^1);for(auto&e:er)if(e.t==t){ll k=K(e.x,e.y,e.z);D.set(k,D.get(k)^1);cand.push_back(k);}
  for(ll k:cand)act.push_back(k);sort(act.begin(),act.end());act.erase(unique(act.begin(),act.end()),act.end());size_t m=0;for(ll k:act)if(D.get(k)){act[m++]=k;int x,y,z;U(k,x,y,z);farxy=max(farxy,max(abs(x-er[0].x),abs(y-er[0].y)));farz=max(farz,abs(z-er[0].z));}act.resize(m);h.push_back(m);if(m>1500||D.u.size()>50000)return -1;}
 return h.back();}
int main(int ac,char**av){ifstream f(av[1]);LX=atoi(av[2]);LY=atoi(av[3]);PZ=atoi(av[4]);int T=atoi(av[5]),TM=atoi(av[6]),DM=atoi(av[7]);string l;while(f>>l)for(char q:l)c.push_back(q-'0');
 for(int z=0;z<2*PZ;z++)for(int x=0;x<LX;x++)for(int y=0;y<LY;y++){int S=0;for(auto&n:N)S+=col(x+n[0],y+n[1],z+n[2]);if(S<2||S>4){puts("not balanced");return 1;}}
 auto mx=[](vector<int>&h,int a,int b){int r=0;for(int i=a;i<b&&i<(int)h.size();i++)r=max(r,h[i]);return r;}; vector<int> h; int single=0,travel=0; map<string,int> kinds; ll np=0,gr=0;int big=0,fxy=0;
 for(int z=0;z<PZ;z++)for(int x=0;x<LX;x++){for(int y=0;y<LY;y++){int r=sim({{0,x,y,z}},T,h);bool tr=max(farxy,farz)>T/4;single=max(single,r<0?9999:mx(h,0,T+1));travel+=tr;printf("%s%d:%d%s ",col(x,y,z)?"#":".",(int)h.back(),farz>T/4?1:0,farxy>T/4?"P":"");}puts("");}
 printf("singles: largest number wrong %d, travelling from %d of %d cells\n",single,travel,LX*LY*PZ);fflush(stdout);
 if(ac>8){int n=atoi(av[8]);mt19937_64 g(atoi(av[9]));int gg=0,big3=0;for(int i=0;i<n;i++){E a{0,(int)(g()%LX),(int)(g()%LY),(int)(g()%PZ)};vector<E> er={a};while(er.size()<3){int dx=(int)(g()%(2*DM+1))-DM,dy=(int)(g()%(2*DM+1))-DM,dz=(int)(g()%(2*DM+1))-DM,t=g()%(TM+1);if((dx+dy+dz+t)&1)continue;er.push_back({t,a.x+dx,a.y+dy,a.z+dz});}int r=sim(er,T,h);bool b=r<0||mx(h,5*T/6,T+1)>mx(h,T/3,T/2)+4;gg+=b;big3=max(big3,r<0?9999:mx(h,T/2,T+1));if(b&&gg<4){printf("triple grows:");for(auto&e:er)printf(" (%d;%d,%d,%d)",e.t,e.x,e.y,e.z);printf(" -> %d\n",r);}}
  printf("random triples %d (window %d ticks, %d steps): growing %d, largest %d\n",n,TM,DM,gg,big3);return 0;}
 for(int z0=0;z0<PZ;z0++)for(int x0=0;x0<LX;x0++)for(int y0=0;y0<LY;y0++)for(int t=0;t<=TM;t++)for(int x=-DM;x<=DM;x++)for(int y=-DM;y<=DM;y++)for(int z=-DM;z<=DM;z++){if(abs(x)+abs(y)+abs(z)>DM||((x+y+z+t)&1)||(!t&&!x&&!y&&!z))continue;np++;int r=sim({{0,x0,y0,z0},{t,x0+x,y0+y,z0+z}},T,h);bool b=r<0||mx(h,5*T/6,T+1)>mx(h,T/3,T/2)+4;if(b){gr++;if(gr<6)printf("grows: first (%d,%d,%d), +%d (%d,%d,%d): %d %d %d\n",x0,y0,z0,t,x,y,z,mx(h,T/3,T/2),mx(h,5*T/6,T+1),r);}else{big=max(big,mx(h,T/2,T+1));} fxy=max(fxy,farxy);}
 printf("pairs %lld (first cell all %d of a period, up to %d ticks, %d steps apart), %d ticks: growing %lld; else largest number wrong in second half %d; farthest sideways %d\n",np,LX*LY*PZ,TM,DM,T,gr,big,fxy);}
