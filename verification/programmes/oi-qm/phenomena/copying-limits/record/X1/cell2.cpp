// Source = one complete cell (p,c) in a row of n cells, quiet outside. Apparatus cells: every coset law of one cell (4 points, 6 lines incl. p+c, 1 free) = 11 options.
// all ticks of the full period (cap), all cuts, any decoder. usage: cell2 n add cap onlylines(1: exactly one known line per cell)
#include <bits/stdc++.h>
using namespace std; typedef unsigned U;
int main(int a,char**v){int n=atoi(v[1]),add=atoi(v[2]),cap=atoi(v[3]),lines=atoi(v[4]);
 // cell state s=p+2c ; options as masks of allowed s
 vector<int> opt; vector<int> isMixed; auto addo=[&](int m,int x){opt.push_back(m);isMixed.push_back(x);};
 if(!lines){for(int s=0;s<4;s++)addo(1<<s,0);} addo(0b0101,0);addo(0b1010,0);addo(0b0011,0);addo(0b1100,0);addo(0b1001,1);addo(0b0110,1); if(!lines)addo(15,0);
 U N=1u<<n;vector<U> f(N);for(U c=0;c<N;c++){U o=0;for(int i=0;i<n;i++){int m=(i?c>>(i-1)&1:0)+(i<n-1?c>>(i+1)&1:0);o|=(U)(add?m&1:(m+1)/3&1)<<i;}f[c]=o;}
 long cnt[2][9]={};long two[2]={};string ex[2][9];long laws=0,capped=0;
 for(int S=0;S<=(n-1)/2;S++){long tot=1;for(int i=1;i<n;i++)tot*=opt.size();
  for(long L=0;L<tot;L++){long z=L;vector<int> m(n);bool mix=false;string nm;for(int i=0;i<n;i++){if(i==S){m[i]=15;nm+="S ";continue;}int k=z%opt.size();z/=opt.size();m[i]=opt[k];mix|=isMixed[k];nm+=to_string(m[i])+" ";}
   vector<array<U,2>> w{{0,0}};vector<int> s{0};
   for(int i=0;i<n;i++){vector<array<U,2>> w2;vector<int> s2;for(size_t e=0;e<w.size();e++)for(int q=0;q<4;q++)if(m[i]>>q&1){w2.push_back({w[e][0]|(U)(q&1)<<i,w[e][1]|(U)(q>>1)<<i});s2.push_back(i==S?q:s[e]);}w=w2;s=s2;}
   auto w0=w;int got=0;bool t2=false,cl=false;static vector<unsigned char> A(1<<20);
   for(int t=1;t<=cap;t++){for(auto&x:w){U o=f[x[1]]^x[0];x[0]=x[1];x[1]=o;}
    auto det=[&](U P){for(auto&x:w)A[(x[0]&P)|(x[1]&P)<<n]=0;for(size_t e=0;e<w.size();e++)A[(w[e][0]&P)|(w[e][1]&P)<<n]|=1<<s[e];int g=7;
      for(auto&x:w){int M=A[(x[0]&P)|(x[1]&P)<<n];if((M&0b1010)&&(M&0b0101))g&=~2;if((M&0b1100)&&(M&0b0011))g&=~1;if((M&0b1001)&&(M&0b0110))g&=~4;}return g;}; // 1:c 2:p 4:parity
    for(U P=1;P<N/2;P++){int p=det(P);if(!p)continue;int q=det((N-1)&~P);int b=p&q;got|=b==7?15:b;if(p&&q&&(p!=q||p==7))t2=true;}
    if(w==w0){cl=true;break;} }
   if(!cl)capped++; laws++;int b=got&8?8:got&7;cnt[mix][b]++;two[mix]+=t2;if(ex[mix][b].empty())ex[mix][b]="S="+to_string(S)+": "+nm;}}
 const char*nmz[9]={"none","c","p","c,p","parity","c,parity","p,parity","c,p,parity, never jointly","complete"};
 printf("row %d %s %s: laws %ld, not full period %ld\n",n,add?"additive":"rounded",lines?"one known line per cell":"all cell laws",laws,capped);
 for(int k=0;k<2;k++){printf(" %s: two different functions at once in disjoint parts: %ld laws\n",k?"with p+c lines (worlds correlated)":"worlds independent",two[k]);for(int b=0;b<9;b++)if(cnt[k][b])printf("   %-28s %7ld  e.g. %s\n",nmz[b],cnt[k][b],ex[k][b].c_str());}}
