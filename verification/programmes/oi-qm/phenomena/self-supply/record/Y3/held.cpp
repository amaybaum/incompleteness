#include "eng.h"
#include <ctime>
typedef S<9,6> T; const int G=9,C0=3; // seed box starts at column 3
int I(int x,int y){return (x+C0)*G+y+C0;}
const int ZC=9;
struct M{int s,x,y,z;};
u core(const u*r){ // bits z in -ZC..ZC
  u v=0;for(int z=-ZC;z<=ZC;z++)v=v<<1|T::g(r,z);return v;}
int main(int c,char**v){ int m=atoi(v[1]),bx=atoi(v[2]),by=atoi(v[3]),bz=atoi(v[4]);double sec=atof(v[5]);std::mt19937_64 r(atoi(v[6]));int sym=atoi(v[7]);
  std::vector<M> cs;for(int s=0;s<2;s++)for(int x=0;x<bx;x++)for(int y=0;y<by;y++)for(int z=0;z<bz;z++)if(!((s+x+y+z)&1))cs.push_back({s,x,y,z-bz/2+(bz/2&1)});
  std::set<std::vector<u>> seen; clock_t t0=clock();long tries=0,et=0,nsing=0,nhit=0,nword=0; uint8_t all[G*G];memset(all,1,sizeof all);
  while((clock()-t0)/(double)CLOCKS_PER_SEC<sec){ tries++;
    std::vector<M> sd;for(int i=0;i<m;i++){M q=cs[r()%cs.size()];sd.push_back(q);if(sym&&q.x!=bx-1-q.x)sd.push_back({q.s,bx-1-q.x,q.y,q.z});}
    uint8_t act[G*G];memset(act,0,sizeof act);for(int x=0;x<bx;x++)for(int y=0;y<by;y++)act[I(x,y)]=1;
    static T st;st.clr();st.t=1;for(auto&q:sd)T::f((q.s?st.b:st.a)[I(q.x,q.y)],q.z);
    const int t1=60;while(st.t<t1)st.step(act);
    u any=0;for(int i=0;i<G*G;i++)any|=core(st.b[i])|core(st.a[i]);if(!any)continue;
    std::vector<std::vector<u>> orb;static T q;q=st;for(int k=0;k<=12;k++){std::vector<u> w;for(int x=0;x<bx;x++)for(int y=0;y<by;y++){w.push_back(core(q.a[I(x,y)]));w.push_back(core(q.b[I(x,y)]));}orb.push_back(w);q.step(act);}
    int p=0;for(int k=2;k<=12;k+=2)if(orb[k]==orb[0]){p=k;break;} if(!p)continue;
    auto mn=*std::min_element(orb.begin(),orb.begin()+p); if(!seen.insert(mn).second)continue; 
    // skip translates in z crudely
    { bool dup=false;for(int d=-4;d<=4&&!dup;d+=2)if(d){auto w=mn;for(auto&e:w)e=d>0?e<<d:e>>-d;} (void)dup;}
    et++;
    uint8_t used[G*G]={0};{int k=0;for(int x=0;x<bx;x++)for(int y=0;y<by;y++,k++)for(int j=0;j<p;j++)if(orb[j][2*k]|orb[j][2*k+1])used[I(x,y)]=1;}
    { bool fin[G*G]={0};int k=0; for(int x=0;x<bx;x++)for(int y=0;y<by;y++,k++)if(used[I(x,y)]){u o=0;for(int j=0;j<p;j++)o|=orb[j][2*k]|orb[j][2*k+1]; if(!(o&0x7u)&&!(o>>(2*ZC+1-3)))fin[I(x,y)]=1;}
      std::string str; bool any2=false; int best=0;
      for(int i=0;i<G*G;i++)if(fin[i])for(int c:{i-1,i+1,i-G,i+G}){ // contact c: other neighbours not streaming
        if(used[c]&&!fin[c])continue; int fr=0,oth=0;for(int l:{c-1,c+1,c-G,c+G})if(l!=i){ if(used[l]&&!fin[l]){oth=9;break;} if(used[l]){oth++;continue;}
           bool str_=false;for(int e:{l-1,l+1,l-G,l+G})if(e>=0&&e<G*G&&used[e]&&!fin[e])str_=true; if(!str_)fr++;}
        if(oth>=9)continue; if(fr>=2){any2=true;best=std::max(best,fr);nhit++; }}
      int nf=0;for(int i=0;i<G*G;i++)nf+=fin[i]; nsing+=nf>0; if(any2){printf("fr%d p%d seed",best,p);for(auto&q:sd)printf(" (%d;%d,%d,%d)",q.s,q.x,q.y,q.z);printf("\n");nword++;}
    } }
  fprintf(stderr,"tries %ld distinct periodic %ld single-lane ok %ld pair hits %ld word ok %ld\n",tries,et,nsing,nhit,nword);
}
