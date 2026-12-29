// For each start: recognised flips -> healthy halves (wall|s0,s1,s2|drive). Find one common drive that merges them, then two equal-length words with the output 0/1 at the same tick returning to the same state.
#include "tet.hpp"
typedef array<uint16_t,3> H3; static vector<ul> G(1u<<21);static bool ug(u a,u b,u c){size_t k=(size_t)a<<18|b<<9|c;return G[k>>6]>>(k&63)&1;}
static u rf(u m,int t){u r=0;for(int j=0;j<16;j++)if(m>>j&1){int y=j/4,z=j%4;if(t&1)y=3-y;if(t&2)z=3-z;r|=1u<<(4*y+z);}return r;}
int main(){init();FILE*f=fopen("use3.bits","rb");size_t rd=fread(G.data(),8,G.size(),f);(void)rd;fclose(f);
 ifstream in("best.txt");string line;int no=0;while(getline(in,line)){no++;stringstream ss(line);string w;int type;u C,D,M;ss>>w>>w>>w>>type>>w>>hex>>C>>w>>D>>w>>M>>w;vector<u> dr;u d;while(ss>>d)dr.push_back(d);
  // simulate, square masks
  vector<int> rec;set<H3> hs;u Mr=rf(M,type),Dr=rf(D,type),Cr=rf(C,type);int T0=-1;
  for(int t0=1;t0<=(int)dr.size();t0++){vector<int> r2;set<H3> h2;for(int j=0;j<16;j++){array<u,4> s{D,M,Mr,Dr};u l=C^(1u<<j),r=Cr;for(int t=0;t<=t0;t++){u a=F(l,s[0]),b=F(s[0],s[1]),c=F(s[1],s[2]),e=F(s[2],s[3]),g=F(s[3],r);u q0=a^b,q1=b^c,q2=c^e,q3=e^g;s={E[q0],E[q1],E[q2],E[q3]};if(t<t0){l=dr[t];r=rf(dr[t],type);}if(t==t0&&!q0&&q1&&q2&&q3&&ug(q1,q2,q3)){r2.push_back(j);h2.insert({(uint16_t)q1,(uint16_t)q2,(uint16_t)q3});}}}if(r2.size()>=rec.size()){rec=r2;hs=h2;T0=t0;}}
  // belief search, drives given in the right arm's own coordinates
  auto step=[&](const set<H3>&b,u m,set<H3>&o){o.clear();for(auto&h:b){u a=F(E[h[0]],E[h[1]]),c=F(E[h[1]],E[h[2]]),g=F(E[h[2]],m);u x=a,y=a^c,z=c^g;if(!x||!y||!z||!ug(x,y,z))return false;o.insert({(uint16_t)x,(uint16_t)y,(uint16_t)z});}return true;};
  vector<pair<set<H3>,vector<u>>> cur{{hs,{}}};set<set<H3>> seen{hs};bool ok=false;pair<set<H3>,vector<u>> one;size_t mn=hs.size();
  for(int t=0;t<9&&!ok;t++){vector<pair<set<H3>,vector<u>>> nx;set<H3> o;for(auto&b:cur){if(b.first.size()==1){one=b;ok=true;break;}for(u m:SGm)if(step(b.first,m,o)&&seen.insert(o).second){auto p=b.second;p.push_back(m);nx.push_back({o,p});mn=min(mn,o.size());}}if(ok)break;sort(nx.begin(),nx.end(),[](auto&a,auto&b){return a.first.size()<b.first.size();});if(nx.size()>400)nx.resize(400);cur.swap(nx);if(cur.empty())break;}
  printf("start %d type %d C %04X D %04X M %04X t0 %d recognised flips %zu halves %zu smallest common set %zu",no,type,C,D,M,T0,rec.size(),hs.size(),mn);
  if(!ok){puts(" : no common code found");continue;}
  // words from states reachable: search base state x and period P, offset
  auto succ=[&](H3 h){map<H3,u> r;set<H3> o;for(u m:SGm)if(step({h},m,o))r.emplace(*o.begin(),m);return r;};
  map<H3,map<H3,u>> memo;auto sc=[&](const H3&h)->map<H3,u>&{auto it=memo.find(h);if(it==memo.end())it=memo.emplace(h,succ(h)).first;return it->second;};
  deque<pair<H3,vector<u>>> q{{*one.first.begin(),one.second}};set<H3> sn{q[0].first};bool done=false;while(!q.empty()&&!done&&sn.size()<4000){auto [h,p]=q.front();q.pop_front();
    for(int P=2;P<=6&&!done;P++){ // layers from h
      vector<map<pair<H3,int>,pair<pair<H3,int>,u>>> L(P+1); for(int R0=0;R0<P&&!done;R0++){for(auto&l:L)l.clear();L[0][{h,2}]={{h,2},0};for(int t=0;t<P;t++)for(auto&kv:L[t]){auto k=kv.first;int b=k.second;if(t==R0)b=F(E[k.first[0]],E[k.first[1]])>>4&1;for(auto&s:sc(k.first))L[t+1].emplace(make_pair(s.first,b),make_pair(k,s.second));}
        // L keys after reading hold b; before reading 2
        if(L[P].count({h,0})&&L[P].count({h,1})){printf(" : COMMON CODE\n  FLIPS");for(int j:rec)printf(" %d",j);printf("\n  IDLE");for(int t=0;t<T0;t++)printf(" %04X",dr[t]);printf(" |");for(u m:p)printf(" %04X",m);printf("\n  PERIOD %d READ %d STATE %04X %04X %04X\n",P,R0,E[h[0]],E[h[1]],E[h[2]]);for(int b=0;b<2;b++){vector<u> w;pair<H3,int> k{h,b};for(int t=P;t>0;t--){auto&e=L[t][k];w.push_back(e.second);k=e.first;}reverse(w.begin(),w.end());printf("  WORD%d",b);for(u m:w)printf(" %04X",m);puts("");}done=true;}}}
    if(!done)for(auto&s:sc(h))if(sn.insert(s.first).second){auto p2=p;p2.push_back(s.second);q.push_back({s.first,p2});}}
  if(!done)puts(" : merged, no words found");fflush(stdout);}
}
