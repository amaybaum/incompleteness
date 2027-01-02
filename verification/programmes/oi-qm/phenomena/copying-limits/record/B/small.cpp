// Exhaustive small carriers under (H). Outside of the carrier: known and quiet (closed boxes) .
// every H law (which slot known, its value), every tick, every part P and its complement, arbitrary decoder.
#include <bits/stdc++.h>
using namespace std; typedef vector<vector<int>> G;
int q; bool add_; 
int R(int m){return add_? m%q : ((m+1)/3)%q;}
G box(int a,int b,int c){int n=a*b*c;G g(n);auto id=[&](int x,int y,int z){return x+a*(y+b*z);};
 for(int z=0;z<c;z++)for(int y=0;y<b;y++)for(int x=0;x<a;x++){int i=id(x,y,z);
  if(x)g[i].push_back(id(x-1,y,z));if(x<a-1)g[i].push_back(id(x+1,y,z));if(y)g[i].push_back(id(x,y-1,z));if(y<b-1)g[i].push_back(id(x,y+1,z));if(z)g[i].push_back(id(x,y,z-1));if(z<c-1)g[i].push_back(id(x,y,z+1));}
 return g;}
int main(int argc,char**argv){ // q rule(a|r) a b c S T kn  (kn=1: both slots known)
 q=atoi(argv[1]);add_=argv[2][0]=='a';int a=atoi(argv[3]),b=atoi(argv[4]),c=atoi(argv[5]),S=atoi(argv[6]),T=atoi(argv[7]);bool kn=argc>8&&atoi(argv[8]);
 G g=box(a,b,c);int n=g.size();if(argc>9){g.assign(n,{});for(int i=0;i<n;i++)g[i]={(i+1)%n,(i+n-1)%n};}
 int nl=kn?q*q:2*q;long laws=1;for(int i=1;i<n;i++)laws*=nl;
 long nr=1;if(!kn)for(int i=1;i<n;i++)nr*=q;int Q2=q*q;
 map<pair<int,int>,long> cnt;map<pair<int,int>,string> ex;long full=0,ncom=0,cases=0;int tfull=99,tnc=99;string exf,exn;int minexf=99,minexn=99;
 vector<uint32_t> st(nr*Q2);
 // functions: partition code of the Q2 states, canonical labels; linear lines l_v for q prime
 vector<vector<int>> lines;for(int u=0;u<q;u++)lines.push_back({1,u});lines.push_back({0,1}); // u*p.. f=v0*p+v1*c
 auto detline=[&](const vector<int>&lab,int k){for(int s=0;s<Q2;s++)for(int r=0;r<s;r++)if(lab[s]==lab[r]){auto f=[&](int x){return (lines[k][0]*(x/q)+lines[k][1]*(x%q))%q;};if(f(s)!=f(r))return false;}return true;};
 vector<int> P(n),C(n),N(n);
 for(long L=0;L<laws;L++){vector<int> ty(n),va(n);long l=L;string d;int nex=0;
  for(int i=0;i<n;i++)if(i!=S){int e=l%nl;l/=nl;ty[i]=e/q;va[i]=e%q;}
  for(int i=0;i<n;i++){if(i==S)d+="S ";else if(kn)d+=to_string(ty[i])+to_string(va[i])+" ";else d+=(ty[i]?"c=":"p=")+to_string(va[i])+" ";nex+=(i!=S)&&va[i];if(kn&&i!=S)nex+=ty[i]>0;}
  vector<vector<uint32_t>> all(T+1,vector<uint32_t>(nr*Q2));
  for(int s=0;s<Q2;s++)for(long r=0;r<nr;r++){long rr=r;for(int i=0;i<n;i++){if(i==S){P[i]=s/q;C[i]=s%q;}else if(kn){P[i]=ty[i];C[i]=va[i];}else{int x=rr%q;rr/=q;if(ty[i]){C[i]=va[i];P[i]=x;}else{P[i]=va[i];C[i]=x;}}}
   for(int t=0;t<=T;t++){uint32_t k=0;for(int i=0;i<n;i++)k|=(P[i]*q+C[i])<<(4*i);all[t][s*nr+r]=k;
    for(int i=0;i<n;i++){int m=0;for(int j:g[i])m+=C[j];N[i]=((R(m)-P[i])%q+q)%q;}P=C;C=N;}}
  for(int t=1;t<=T;t++){vector<vector<int>> labs(1<<n);
   for(int part=1;part<(1<<n)-1;part++){uint32_t mk=0;for(int i=0;i<n;i++)if(part>>i&1)mk|=15u<<(4*i);
    // components of confusability
    static vector<pair<uint32_t,int>> v;v.clear();for(int s=0;s<Q2;s++)for(long r=0;r<nr;r++)v.push_back({all[t][s*nr+r]&mk,s});
    sort(v.begin(),v.end());vector<int> lab(Q2);iota(lab.begin(),lab.end(),0);
    for(size_t i=1;i<v.size();i++)if(v[i].first==v[i-1].first&&lab[v[i].second]!=lab[v[i-1].second]){int x=lab[v[i].second],y=lab[v[i-1].second];if(x<y)swap(x,y);for(int&z:lab)if(z==x)z=y;}
    labs[part]=lab;}
   for(int part=1;part<(1<<n)-1;part++){cases++;auto&A=labs[part],&B=labs[(1<<n)-1-part];auto cls=[&](const vector<int>&l){return (int)set<int>(l.begin(),l.end()).size();};
     int ka=cls(A),kb=cls(B);cnt[{ka,kb}]++;
     if(ka==Q2&&kb==Q2){full++;if(t<tfull||(t==tfull&&nex<minexf)){tfull=t;minexf=nex;exf="t="+to_string(t)+" law "+d+" part "+bitset<8>(part).to_string();}}
     bool nc=false;for(size_t i=0;i<lines.size()&&!nc;i++)if(ka>1&&kb>1&&detline(A,i))for(size_t j=0;j<lines.size();j++)if(j!=i&&detline(B,j)){nc=true;break;}
     if(nc){ncom++;if(t<tnc||(t==tnc&&nex<minexn)){tnc=t;minexn=nex;exn="t="+to_string(t)+" law "+d+" part "+bitset<8>(part).to_string();}}
   }}
 }
 printf("q=%d %s box %dx%dx%d S=%d T=%d %s%s laws=%ld cases=%ld | noncommuting pairs: %ld  full/full: %ld\n",q,add_?"additive":"rounded",a,b,c,S,T,kn?"KNOWN":"(H)",argc>9?" RING":"",laws,cases,ncom,full);
 printf("   class counts (functions values fixed by part, by complement):");for(auto&x:cnt)if(x.first.first>=x.first.second)printf(" (%d,%d):%ld",x.first.first,x.first.second,x.second);puts("");
 if(ncom)printf("   first noncommuting: %s\n",exn.c_str());if(full)printf("   first full: %s\n",exf.c_str());
}
