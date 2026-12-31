// All backgrounds with period lattice L (even vectors, index V), one half of space-time, q values. Filter: every single error (all sites, ticks, sizes)
// stays small: at most C1 wrong cells up to tick T1, then no growth up to T2.   usage: q V sampleN(0=all) seed
#include <bits/stdc++.h>
using namespace std; typedef unsigned char u8;
int q,V; int R(int m){return (m+1)/3;}
#ifndef BX
#define BX 200
#endif
const int B=BX; // error box
struct Lat{int a,b,c,d,e,f; vector<int> id; // cell index of (x,y,z)
  int idx(int x,int y,int z)const{ int k=floordiv(z,f); z-=k*f;x-=k*d;y-=k*e; k=floordiv(y,c); y-=k*c;x-=k*b; k=floordiv(x,a);x-=k*a; return (z*c+y)*a+x;}
  static int floordiv(int p,int q){int r=p/q; return (p%q<0)?r-1:r;}};
static const int NB[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};
struct Bg{int P;vector<vector<u8>> X;}; // X[t][cell]
vector<array<int,6>> nb; vector<int> par;
bool evolve(const vector<u8>&s,Bg&b,int Pmax){ // s holds even cells at t=0 and odd cells at t=1; both slices interleaved
  b.X.clear(); vector<u8> c=s; // c[i] for par==t%2 at tick t ; other = tick t-1.. store "current state": latest value on each cell
  // tick order: state = (even at 0, odd at 1). next: even at 2 = R(S(odd at1)) - even at 0 ...
  b.X.push_back(c); vector<u8> w=c;
  for(int t=1;t<=Pmax;t++){ for(int h=0;h<2;h++) for(int i=0;i<V;i++) if(par[i]==h){int S=0;for(int k=0;k<6;k++)S+=w[nb[i][k]]; w[i]=((R(S)-w[i])%q+q)%q;}
    if(w==s){b.P=t;return true;} b.X.push_back(w);} return false;}
// error simulation in double-step form: positions sparse
vector<int> stamp; vector<short> val; int cur=0;
struct Sim{ vector<int> cells; vector<u8> v; };
static const int OFF=B/2;
vector<int> bidx; // cell id per box position
vector<u8> E; // error value (difference) per box position
int run(const Bg&b,vector<array<int,5>> err,int T,int C,int&reach,vector<int>*cnts=nullptr){
  // err: (time slot 2k+h, x,y,z,delta): apply at half-step number tau. Returns max count or -1 if > C
  static vector<int> act; for(int i:act)E[i]=0; act.clear(); static vector<int> cand; static vector<int> st; static int sc=0; if(st.empty())st.assign(B*B*B,0);
  static const int D[6]={B*B,-B*B,B,-B,1,-1}; int mx=0; reach=0;
  int t0=err[0][0]; for(auto&e:err)t0=min(t0,e[0]);
  for(int tau=t0;tau<t0+T;tau++){ // half step tau updates cells of parity tau%2 to block tau/2 ; (value state after update)
    int h=tau&1; int k=(tau>>1)%b.P, kn=k, kp=(k+b.P-1)%b.P; // new value index: X[k] for parity h; previous same cell X[k-1]; neighbours: parity1-h: h==1? X[k] : X[k-1]
    sc++; cand.clear();
    for(int i:act) if(E[i]){ int x=i/(B*B),y=i/B%B,z=i%B; int p=(x+y+z)&1; if(p==h){ if(st[i]!=sc){st[i]=sc;cand.push_back(i);} } else for(int d:D){int j=i+d; if(st[j]!=sc){st[j]=sc;cand.push_back(j);}} }
    int hn=h?k:kp;
    static vector<pair<int,u8>> upd; upd.clear();
    for(int i:cand){ int c=bidx[i]; int S=0; for(int m=0;m<6;m++){int j=i+D[m]; S+=(b.X[hn][bidx[j]]+E[j])%q;} int old=(b.X[kp][c]+E[i])%q; int nw=((R(S)-old)%q+q)%q; upd.push_back({i,(u8)((nw-b.X[kn][c]+q)%q)}); }
    for(auto&u:upd){ if(!E[u.first]&&u.second)act.push_back(u.first); E[u.first]=u.second; }
    for(auto&e:err) if(e[0]==tau){int i=((e[1]+OFF)*B+e[2]+OFF)*B+e[3]+OFF; if(!E[i])act.push_back(i); E[i]=(E[i]+e[4])%q;}
    // compact, unique
    sc++; int n=0,cn=0; for(int i:act) if(E[i]&&st[i]!=sc){st[i]=sc;act[n++]=i;} act.resize(n); for(int i:act){cn++; int x=i/(B*B)-OFF,y=i/B%B-OFF,z=i%B-OFF; reach=max(reach,max(abs(x),max(abs(y),abs(z))));}
    if(cnts)cnts->push_back(cn); mx=max(mx,cn); if(cn>C||reach>OFF-3) return -1; }
  return mx;}
