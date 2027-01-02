// Search over starts (C,D,M): do all 16 single flips of C on the left lead to a cut at x=-1, with the right half alive, under one common mirrored message-free drive?
#include "tet.hpp"
#include <chrono>
typedef array<uint16_t,4> S;
static S st(const S&s,u l,u r){u a=F(l,s[0]),b=F(s[0],s[1]),c=F(s[1],s[2]),d=F(s[2],s[3]),e=F(s[3],r);return {(uint16_t)E[a^b],(uint16_t)E[b^c],(uint16_t)E[c^d],(uint16_t)E[d^e]};}
typedef vector<S> T;
int main(int ac,char**av){init();int mode=atoi(av[1]);unsigned seed=atoi(av[2]);double lim=atof(av[3]);mt19937 g(seed);
 vector<u> MR(65536);for(u m=0;m<65536;m++)MR[m]=mir(m);
 auto t0=clock();map<int,long> hist;long n=0;const int W=12;
 while((clock()-t0)/(double)CLOCKS_PER_SEC<lim){n++;u C=0x9669,D=0x6ff6,M=0x1ff8;
  if(mode==0)M=SGm[g()%SGm.size()];if(mode==1){M=SGm[g()%SGm.size()];D=E[g()%512];}if(mode==2){C=g()&65535;D=E[1+g()%511];M=E[1+g()%511];}if(mode==3){M^=1u<<(g()%16);M^=1u<<(g()%16);D^=1u<<(g()%16);}
  T B;set<S> seen;S clean;bool ok=true;for(int j=-1;j<16;j++){u c=j<0?C:C^(1u<<j);S s{(uint16_t)D,(uint16_t)M,(uint16_t)MR[M],(uint16_t)MR[D]};s=st(s,c,MR[C]);if(j<0){clean=s;if(!s[0]||!s[1])ok=false;}else{if(s==clean)ok=false;if(seen.insert(s).second)B.push_back(s);}if(!ok)break;}
  if(!ok){hist[-1]++;continue;}
  int best=0,k=B.size();vector<pair<T,vector<u>>> cur{{B,{}}};
  for(int t=1;t<=4&&!cur.empty();t++){map<T,pair<int,vector<u>>> nx;
   for(auto&bp:cur)for(size_t x=0;x<SGm.size();x+= (t==1?1:1+g()%7)){u m=SGm[x];T z;z.reserve(k);int cut=0;bool dead=false;for(auto&s:bp.first){S y=st(s,m,MR[m]);if(!y[3]||!y[1]||!y[2]){dead=true;break;}cut+=!y[0];z.push_back(y);}
     if(dead)continue;auto it=nx.find(z);if(it==nx.end()){auto p=bp.second;p.push_back(m);nx.emplace(z,make_pair(cut,p));}}
   vector<tuple<int,u,const T*,const vector<u>*>> v;for(auto&p:nx)v.emplace_back(-p.second.first,g(),&p.first,&p.second.second);sort(v.begin(),v.end());
   vector<pair<T,vector<u>>> c2;for(size_t i=0;i<v.size()&&i<(size_t)W;i++)c2.push_back({*get<2>(v[i]),*get<3>(v[i])});
   if(!v.empty()){int c=-get<0>(v[0]);best=max(best,k-c==0?100:100-(k-c));
     if(c==k){printf("FOUND mode %d C %04X D %04X M %04X marks %d drives",mode,C,D,M,k);for(u d:*get<3>(v[0]))printf(" %04X",d);set<array<uint16_t,3>> h;for(auto&s:*get<2>(v[0]))h.insert({s[1],s[2],s[3]});printf(" right halves %zu:",h.size());for(auto&a:h)printf(" [%04X %04X %04X]",a[0],a[1],a[2]);puts("");fflush(stdout);break;}}
   cur.swap(c2);}
  hist[best]++;}
 printf("mode %d tried %ld ; best = 100 - uncut marks:",mode,n);for(auto&p:hist)printf(" %d:%ld",p.first,p.second);puts("");}
