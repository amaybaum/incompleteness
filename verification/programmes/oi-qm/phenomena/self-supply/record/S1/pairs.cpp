#include "core2.h"
#include <random>
#define ONE ((u64)1)
// two unknown movers from below in two lanes that no downward signal ever touches; exact return; is some output a nonlinear function of both bits?
std::mt19937_64 rg(5);
typedef std::vector<std::array<int,3>> D; // dir*100+col, t, (toggle)
int main(int c,char**v){
  int m=atoi(v[1]),bx=atoi(v[2]),by=atoi(v[3]),bz=atoi(v[4]); long tot=atol(v[5]); rg.seed(atoi(v[6]));
  struct C{int sl,i,z;};std::vector<C> cs;
  for(int sl=0;sl<2;sl++)for(int x=0;x<bx;x++)for(int y=0;y<by;y++)for(int z=0;z<bz;z++) if(((x+y+z+sl)&1)==0) cs.push_back({sl,(x+(N-bx)/2)*N+y+(N-by)/2,z+62});
  std::set<St> seen;int K=cs.size();std::vector<int> id(m);long nl=0,npair=0,nor=0;
  for(long it=0;it<tot;it++){
    for(int i=0;i<m;i++){retry:id[i]=rg()%K;for(int l=0;l<i;l++)if(id[l]==id[i])goto retry;}
    Sim S;S.init();for(int j:id){C&q=cs[j];(q.sl?S.s.b:S.s.a)[q.i]|=ONE<<q.z;}
    St ref=S.s;long lam=0,pw=128,last=0;bool per=false;
    for(int t=1;t<=1200&&!S.bad;t++){S.step(0);if(S.s==ref){lam=t-last;per=true;break;}if(t==pw){ref=S.s;last=t;pw*=2;}}
    if(!per||S.bad)continue; bool z=true;for(int i=0;i<N*N;i++)if(S.s.a[i]|S.s.b[i])z=false; if(z)continue;
    Sim R=S;St mn=S.s;bool dnc[N*N]={0},used[N*N]={0};for(int i=0;i<lam;i++){R.step(0);if(R.s<mn)mn=R.s;for(int q=0;q<N*N;q++){if(R.s.b[q]&1)dnc[q]=true;if(R.s.b[q])used[q]=true;}}
    if(!seen.insert(mn).second)continue;
    const int TT=420; std::vector<St> A(TT);R=S;for(int i=0;i<TT;i++){R.step(0);A[i]=R.s;}
    std::vector<int> L;for(int x=1;x<N-1;x++)for(int y=1;y<N-1;y++){int q=x*N+y;if(!dnc[q]&&!dnc[q-1]&&!dnc[q+1]&&!dnc[q-N]&&!dnc[q+N]&&(used[q]||used[q-1]||used[q+1]||used[q-N]||used[q+N]||x>1&&used[q-N]))L.push_back(q);}
    if(L.empty())continue; nor++;
    auto run=[&](std::vector<std::pair<int,int>> in,D&d)->bool{ Sim B=S;d.clear();
      for(auto&p:in){B.s.b[p.first]|=ONE<<p.second;B.s.a[p.first]|=ONE<<(p.second-1);}
      for(int t=0;t<TT;t++){B.step(0);if(B.bad)return false;for(auto&p:in){int q=p.first;if((B.s.b[q]|B.s.b[q-1]|B.s.b[q+1]|B.s.b[q-N]|B.s.b[q+N])&1)return false;}
        for(int i=0;i<N*N;i++){if((A[t].b[i]^B.s.b[i])>>127)d.push_back({i,t,1});if((A[t].b[i]^B.s.b[i])&1)d.push_back({1000+i,t,1});}
        if(B.s==A[t])return true;}
      return false;};
    struct E{int q,z;D d;};std::vector<E> es;
    for(int q:L)for(int p=0;p<std::min(lam,(long)60);p++){int zz=38-p%36; if(p>=36)break; if(((q/N-(N-bx)/2)+(q%N-(N-by)/2)+(zz-62)+1+S.t)&1)continue;E e;e.q=q;e.z=zz;if(run({{q,zz}},e.d))es.push_back(e);}
    for(size_t i=0;i<es.size();i++)for(size_t j=i+1;j<es.size();j++){ if(es[i].q==es[j].q||std::abs(es[i].z-es[j].z)>12)continue; int di=std::abs(es[i].q-es[j].q);if(di==1||di==N)continue;
      npair++;D d;if(!run({{es[i].q,es[i].z},{es[j].q,es[j].z}},d))continue;
      std::set<std::pair<int,int>> x;for(auto*w:{&es[i].d,&es[j].d,&d})for(auto&a:*w){auto k=std::make_pair(a[0],a[1]);if(!x.insert(k).second)x.erase(k);}
      if(!x.empty()){nl++;printf("P%ld seed",lam);for(int k:id)printf(" (%d;%d,%d,%d)",cs[k].sl,cs[k].i/N-(N-bx)/2,cs[k].i%N-(N-by)/2,cs[k].z-62);
        printf(" t0 %ld in %d,%d z%d + %d,%d z%d n %zu %zu %zu |",S.t,es[i].q/N-(N-bx)/2,es[i].q%N-(N-by)/2,es[i].z-62,es[j].q/N-(N-bx)/2,es[j].q%N-(N-by)/2,es[j].z-62,es[i].d.size(),es[j].d.size(),d.size());
        int k=0;for(auto&a:x)if(k++<8){int q=a.first%1000;printf(" %c%d,%d@%d",a.first>=1000?'d':'u',q/N-(N-bx)/2,q%N-(N-by)/2,a.second);}printf("\n");}
    }
  }
  fprintf(stderr,"orbits %zu usable %ld pairs %ld nonlinear %ld\n",seen.size(),nor,npair,nl);
}
