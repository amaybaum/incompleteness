// two cells, 15 averages q=4a+b (1=x,2=p,3=y). Contact = signed permutation: old value at q moves to T[q] with sign s[q].
#include <bits/stdc++.h>
using namespace std; typedef unsigned long long u64;
int T[16],Tp[16]; bool usedv[16]; int bad[1<<15>>0]; vector<int> lines; long nodes=0; 
int sw(int q){return (q&3)*4+q/4;} int h(int a){return a==1?2:a==2?1:a;}
int H1(int q){return h(q/4)*4+(q&3);} int H2(int q){return (q/4)*4+h(q&3);}
int bit(int q){return 1<<(q-1);}
static int stampv[1<<15],stampc=0; vector<int> st;
bool closure(){ // supports only, partial T
  stampc++; st.clear(); for(int l:lines){st.push_back(l);stampv[l]=stampc;}
  for(size_t i=0;i<st.size();i++){int m=st[i];
    for(int g=0;g<4;g++){int r=0;bool ok=true;for(int k=m;k;k&=k-1){int q=__builtin_ctz(k)+1;int t=g==0?H1(q):g==1?H2(q):g==2?T[q]:(T[sw(q)]?sw(T[sw(q)]):0);if(!t){ok=false;break;}r|=bit(t);}
      if(!ok||stampv[r]==stampc)continue; if(bad[r])return false; stampv[r]=stampc;st.push_back(r);}}
  return true;}
vector<array<int,16>> sup; int ord[12]={8,2,10,12,3,15,6,9,14,11,7,13};
void dfs(int k){nodes++;if(k==12){array<int,16>a;for(int i=0;i<16;i++)a[i]=T[i];sup.push_back(a);return;}
  int q=ord[k];for(int t=1;t<16;t++)if(!usedv[t]){T[q]=t;usedv[t]=1;if(closure())dfs(k+1);usedv[t]=0;T[q]=0;}}
// signed: family (support, parity of the product of the three signs)
bool sclosure(const array<int,16>&P,int neg,int eps){static int sv[1<<16],sc=0;sc++;vector<int> s;for(int l:lines){s.push_back(l);sv[l]=sc;}
  for(size_t i=0;i<s.size();i++){int m=s[i]&32767,par=s[i]>>15;for(int g=0;g<4;g++){int r=0,p=par;for(int k=m;k;k&=k-1){int q=__builtin_ctz(k)+1,t;
      if(g==0){t=H1(q);if(eps&&q/4==3)p^=1;}else if(g==1){t=H2(q);if(eps&&(q&3)==3)p^=1;}else if(g==2){t=P[q];p^=neg>>q&1;}else{t=sw(P[sw(q)]);p^=neg>>sw(q)&1;}r|=bit(t);}
      int c=r|p<<15;if(sv[c]==sc)continue;if(p&&find(lines.begin(),lines.end(),r)!=lines.end())return false;sv[c]=sc;s.push_back(c);}}
  return true;}
// n-cell explicit states: pos,neg masks over 4^n; returns 1 ok, 0 impossible, -1 cap
int ncheck(int n,const array<int,16>&P,int neg,int eps,size_t cap,size_t&cnt){int N=1<<2*n;typedef pair<u64,u64> S;
  struct Hs{size_t operator()(const S&a)const{return a.first*0x9E3779B97F4A7C15ull^(a.second*0xC2B2AE3D27D4EB4Full>>7);}};
  vector<pair<vector<int>,vector<int>>> G;for(int i=0;i<n;i++){vector<int>p(N),s(N);for(int q=0;q<N;q++){int a=q>>2*i&3;p[q]=q^(a<<2*i)^(h(a)<<2*i);s[q]=eps&&a==3;}G.push_back({p,s});}
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){vector<int>p(N),s(N);for(int q=0;q<N;q++){int a=q>>2*i&3,b=q>>2*j&3,c=4*a+b,t=c?P[c]:0;p[q]=(q&~(3<<2*i)&~(3<<2*j))|(t/4)<<2*i|(t&3)<<2*j;s[q]=neg>>c&1;}G.push_back({p,s});}
  // full questions: list of 2^n sub-questions
  vector<vector<int>> F;int M=1;for(int i=0;i<n;i++)M*=3;for(int f=0;f<M;f++){vector<int>v(1<<n);int g=f;vector<int>a(n);for(int i=0;i<n;i++){a[i]=g%3+1;g/=3;}for(int u=0;u<1<<n;u++){int q=0;for(int i=0;i<n;i++)if(u>>i&1)q|=a[i]<<2*i;v[u]=q;}F.push_back(v);}
  auto valid=[&](const S&s){for(auto&v:F){int w[8];for(int u=0;u<1<<n;u++)w[u]=(s.first>>v[u]&1)-(s.second>>v[u]&1);for(int i=0;i<n;i++)for(int u=0;u<1<<n;u++)if(!(u>>i&1)){int a=w[u],b=w[u|1<<i];w[u]=a+b;w[u|1<<i]=a-b;}for(int u=0;u<1<<n;u++)if(w[u]<0)return false;}return true;};
  unordered_set<S,Hs> seen;vector<S> Q;for(auto&v:F)for(int c=0;c<1<<n;c++){S s{0,0};for(int u=0;u<1<<n;u++)(__builtin_parity(u&c)?s.second:s.first)|=1ull<<v[u];if(seen.insert(s).second)Q.push_back(s);}
  for(size_t i=0;i<Q.size();i++){if(!valid(Q[i])){cnt=Q.size();return 0;}if(Q.size()>cap){cnt=Q.size();return -1;}S s=Q[i];
    for(auto&g:G){S r{0,0};for(u64 m=s.first;m;m&=m-1){int q=__builtin_ctzll(m);(g.second[q]?r.second:r.first)|=1ull<<g.first[q];}for(u64 m=s.second;m;m&=m-1){int q=__builtin_ctzll(m);(g.second[q]?r.first:r.second)|=1ull<<g.first[q];}if(seen.insert(r).second)Q.push_back(r);}}
  cnt=Q.size();return 1;}
int om(int a,int b){return a&&b&&a!=b;}

int main(int c,char**v){int n=atoi(v[1]);size_t cap=atol(v[2]);for(int a=1;a<4;a++)for(int b=1;b<4;b++)lines.push_back(bit(4*a)|bit(b)|bit(4*a+b));
 ifstream f("found.txt");string l;map<string,int> R;ofstream o("found"+string(v[1])+".txt");
 while(getline(f,l)){stringstream s(l);int e,L,S,C,z;s>>e>>L>>S>>C>>z;array<int,16>P{};int neg=0;for(int q=1;q<16;q++){int x;s>>x;P[q]=abs(x);if(x<0)neg|=1<<q;}
  size_t cnt=0;int r=ncheck(n,P,neg,e,cap,cnt);string k=string(L?"linear ":"nonlinear ")+(S?"sympl ":"nonsympl ")+(C?"ORDINARY ":"")+(e?"turn- ":"turn+ ")+(z?"Z1 ":"")+"-> "+(r==0?"impossible":r==1?"ok states "+to_string(cnt):"cap");R[k]++;o<<r<<" "<<cnt<<" "<<l<<"\n";}
 for(auto&x:R)printf("%5d %s\n",x.second,x.first.c_str());}
