// as prep.cpp, but the right half must also be usable for ever (use3.bits)
#include "tet.hpp"
typedef array<uint16_t,4> S; static vector<ul> G(1u<<21);static vector<u> inv(65536,0);
static S st(const S&s,u l,u r){u a=F(l,s[0]),b=F(s[0],s[1]),c=F(s[1],s[2]),d=F(s[2],s[3]),e=F(s[3],r);return {(uint16_t)E[a^b],(uint16_t)E[b^c],(uint16_t)E[c^d],(uint16_t)E[d^e]};}
static bool ug(const S&s){size_t k=(size_t)inv[s[1]]<<18|inv[s[2]]<<9|inv[s[3]];return G[k>>6]>>(k&63)&1;}
typedef vector<S> T;
int main(int ac,char**av){init();for(u q=0;q<512;q++)inv[E[q]]=q;FILE*f=fopen("use3.bits","rb");size_t rd=fread(G.data(),8,G.size(),f);(void)rd;fclose(f);
 int mode=atoi(av[1]);mt19937 g(atoi(av[2]));double lim=atof(av[3]);vector<u> MR(65536);for(u m=0;m<65536;m++)MR[m]=mir(m);
 auto t0=clock();map<int,long> hist,cuts;long n=0;const int W=14;int found=0;
 while((clock()-t0)/(double)CLOCKS_PER_SEC<lim){n++;u C=0x9669,D=0x6ff6,M=0x1ff8;
  if(mode==0)M=g()&65535;if(mode==1){M=g()&65535;D=g()&65535;}if(mode==2){C=g()&65535;D=g()&65535;M=g()&65535;}if(mode==3){int k=1+g()%4;while(k--)(g()%2?M:D)^=1u<<(g()%16);}
  T B;set<S> seen;S clean;bool ok=true;for(int j=-1;j<16;j++){u c=j<0?C:C^(1u<<j);S s{(uint16_t)D,(uint16_t)M,(uint16_t)MR[M],(uint16_t)MR[D]};s=st(s,c,MR[C]);if(j<0){clean=s;if(!s[0]||!s[1])ok=false;}else{if(s==clean)ok=false;if(seen.insert(s).second)B.push_back(s);}if(!ok)break;}
  if(!ok){hist[-1]++;continue;}
  int best=0,bc=0,k=B.size();vector<pair<T,vector<u>>> cur{{B,{}}};
  for(int t=1;t<=5&&!cur.empty();t++){map<T,pair<int,vector<u>>> nx;
   for(auto&bp:cur)for(size_t x=t==1?0:g()%9;x<SGm.size();x+=(t==1?1:1+g()%9)){u m=SGm[x];T z;z.reserve(k);int sc=0,ct=0,go=0;bool dead=false;for(auto&s:bp.first){S y=st(s,m,MR[m]);if(!y[3]||!y[1]||!y[2]){dead=true;break;}bool c=!y[0],h=ug(y);ct+=c;go+=c&&h;sc+=2*(c&&h)+h;z.push_back(y);}
     if(dead)continue;bc=max(bc,ct);if(go>best)best=go;if(nx.find(z)==nx.end()){auto p=bp.second;p.push_back(m);
       if(go==k&&found<400){found++;printf("FOUND mode %d C %04X D %04X M %04X marks %d drives",mode,C,D,M,k);for(u d:p)printf(" %04X",d);set<array<uint16_t,3>> h;for(auto&s:z)h.insert({s[1],s[2],s[3]});printf(" halves %zu:",h.size());for(auto&a:h)printf(" [%04X %04X %04X]",a[0],a[1],a[2]);puts("");fflush(stdout);}
       nx.emplace(z,make_pair(sc,p));}}
   vector<tuple<int,u,const T*,const vector<u>*>> v;for(auto&p:nx)v.emplace_back(-p.second.first,g(),&p.first,&p.second.second);sort(v.begin(),v.end());
   vector<pair<T,vector<u>>> c2;for(size_t i=0;i<v.size()&&i<(size_t)W;i++)c2.push_back({*get<2>(v[i]),*get<3>(v[i])});cur.swap(c2);}
  hist[best]++;cuts[bc]++;}
 printf("mode %d tried %ld ; marks cut AND healthy half usable:",mode,n);for(auto&p:hist)printf(" %d:%ld",p.first,p.second);printf(" | cut only:");for(auto&p:cuts)printf(" %d:%ld",p.first,p.second);puts("");}
