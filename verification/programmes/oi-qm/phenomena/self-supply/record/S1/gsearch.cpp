#include "core2.h"
#include <random>
#define ONE ((u64)1)
// arbitrary data in whole lanes: does the source survive untouched, and what function of raw lane cells appears in a free centre column?
std::mt19937_64 rg(5);
int main(int c,char**v){
  int m=atoi(v[1]),bx=atoi(v[2]),by=atoi(v[3]),bz=atoi(v[4]); long tot=atol(v[5]); rg.seed(atoi(v[6])); int want=atoi(v[7]);
  struct C{int sl,i,z;};std::vector<C> cs;
  for(int sl=0;sl<2;sl++)for(int x=0;x<bx;x++)for(int y=0;y<by;y++)for(int z=0;z<bz;z++) if(((x+y+z+sl)&1)==0) cs.push_back({sl,(x+(N-bx)/2)*N+y+(N-by)/2,z+62});
  std::set<St> seen;int K=cs.size();std::vector<int> id(m);std::map<std::string,int> pr;long ng[5]={0,0,0,0,0};
  for(long it=0;it<tot;it++){
    for(int i=0;i<m;i++){retry:id[i]=rg()%K;for(int l=0;l<i;l++)if(id[l]==id[i])goto retry;}
    Sim S;S.init();for(int j:id){C&q=cs[j];(q.sl?S.s.b:S.s.a)[q.i]|=ONE<<q.z;}
    St ref=S.s;long lam=0,pw=128,last=0;bool per=false;
    for(int t=1;t<=1200&&!S.bad;t++){S.step(0);if(S.s==ref){lam=t-last;per=true;break;}if(t==pw){ref=S.s;last=t;pw*=2;}}
    if(!per||S.bad)continue; bool z=true;for(int i=0;i<N*N;i++)if(S.s.a[i]|S.s.b[i])z=false; if(z)continue;
    Sim R=S;St mn=S.s;bool used[N*N]={0};for(int i=0;i<lam;i++){R.step(0);if(R.s<mn)mn=R.s;for(int q=0;q<N*N;q++)if(R.s.b[q])used[q]=true;}
    if(!seen.insert(mn).second)continue;
    std::vector<St> orb(lam);R=S;for(int i=0;i<lam;i++){R.step(0);orb[i]=R.s;}
    auto in=[&](int q){int x=q/N,y=q%N;return x>=1&&y>=1&&x<N-1&&y<N-1;};
    for(int cc=0;cc<N*N;cc++){if(!in(cc)||used[cc])continue;int d[4]={cc-1,cc+1,cc-N,cc+N};
      int nu=0;std::vector<int> fr;for(int q:d)if(in(q)){if(used[q])nu++;else fr.push_back(q);}
      if(nu==0||(int)fr.size()<want)continue;
      for(int ms=1;ms<(1<<fr.size());ms++){ if(__builtin_popcount(ms)<want)continue; std::vector<int> L;for(size_t i=0;i<fr.size();i++)if(ms>>i&1)L.push_back(fr[i]);
        bool lane[N*N]={0};for(int q:L)lane[q]=true;
        bool ok=true;std::map<std::string,int> ev;
        for(int rep=0;rep<40&&ok;rep++){ Sim B=S;B.bad=false; int dens=rep%3;
          for(int q:L){u64 r=((u64)rg()<<64)|rg(),r2=((u64)rg()<<64)|rg();if(dens<2){r&=((u64)rg()<<64)|rg();r2&=((u64)rg()<<64)|rg();}if(dens<1){r&=((u64)rg()<<64)|rg();r2&=((u64)rg()<<64)|rg();}
            u64 par=0;for(int i=0;i<128;i++)if(((q/N-(N-bx)/2)+(q%N-(N-by)/2)+(i-62)+1+S.t)%2==0)par|=ONE<<i; B.s.b[q]=r&par;B.s.a[q]=r2&~par;}
          St prev;
          for(int t=0;t<600&&ok;t++){ prev=B.s;
            B.step(0); for(int q:L){B.to[q]=B.bo[q]=0; if(B.s.b[q]>>127==0||1){int p1=((q/N-(N-bx)/2)+(q%N-(N-by)/2)+(128-62)+1+B.t)&1;if(!p1)B.to[q]=rg()&1;int p2=((q/N-(N-bx)/2)+(q%N-(N-by)/2)+(-1-62)+1+B.t)&1;if(!p2)B.bo[q]=rg()&1;}}
            const St&o=orb[t%lam];
            for(int q=0;q<N*N;q++)if(!lane[q]&&o.b[q]!=B.s.b[q]){ if(used[q]){ok=false;break;}
              u64 e=B.s.b[q];if((e&(((ONE<<24)-1)))||(e>>104)){ok=false;break;}
              for(int i=24;i<104;i++)if(e>>i&1){char bf[40];sprintf(bf,"%d,%d,%d/%ld",q/N-(N-bx)/2,q%N-(N-by)/2,i-62,(t)%lam);ev[bf]++;}}
          }}
        if(ok&&!ev.empty()){ ng[L.size()]++;
          printf("L%zu P%ld seed",L.size(),lam);for(int j:id)printf(" (%d;%d,%d,%d)",cs[j].sl,cs[j].i/N-(N-bx)/2,cs[j].i%N-(N-by)/2,cs[j].z-62);
          printf(" c %d,%d nu %d lanes",cc/N-(N-bx)/2,cc%N-(N-by)/2,nu);for(int q:L)printf(" %d,%d",q/N-(N-bx)/2,q%N-(N-by)/2);printf(" ev %zu:",ev.size());int k=0;for(auto&e:ev)if(k++<6)printf(" %s*%d",e.first.c_str(),e.second);printf("\n");}
      }}
  }
  fprintf(stderr,"orbits %zu good: 1 lane %ld, 2 lanes %ld, 3 lanes %ld\n",seen.size(),ng[1],ng[2],ng[3]);
}
