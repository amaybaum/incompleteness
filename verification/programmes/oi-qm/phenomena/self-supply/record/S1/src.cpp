#include "core.h"
// enumerate seeds with m marks in box, find exact period of the near window
#include <unordered_map>
int main(int c,char**v){
  int m=atoi(v[1]),bx=atoi(v[2]),by=atoi(v[3]),bz=atoi(v[4]); int T=c>5?atoi(v[5]):1500;
  struct C{int sl,i,z;};std::vector<C> cs;
  for(int sl=0;sl<2;sl++)for(int x=0;x<bx;x++)for(int y=0;y<by;y++)for(int z=0;z<bz;z++) if(((x+y+z+sl)&1)==0) cs.push_back({sl,(x+(N-bx)/2)*N+y+(N-by)/2,z+30});
  std::map<std::string,int> seen; int nq=0,nbad=0,nund=0,nper=0;
  std::vector<int> id(m);for(int i=0;i<m;i++)id[i]=i; int K=cs.size();
  while(1){
    Sim S;S.init();for(int j:id){C&q=cs[j];(q.sl?S.s.b:S.s.a)[q.i]|=1ull<<q.z;}
    // Brent
    St ref=S.s;long lam=0,pw=64,last=0;bool per=false;
    for(int t=1;t<=T&&!S.bad;t++){S.step(0);if(S.s==ref){lam=t-last;per=true;break;}if(t==pw){ref=S.s;last=t;pw*=2;}}
    if(S.bad)nbad++;else if(!per)nund++;else{
      bool z=true;for(int i=0;i<N*N;i++)if(S.s.a[i]|S.s.b[i])z=false;
      if(z)nq++;else{nper++;
        // canonical: min over phases, shifts
        std::string best;St st=S.s;Sim R=S;std::map<int,int> ups,dns;
        for(int t=0;t<lam;t++){
          std::string k;int lo=64,mx=9,my=9;
          for(int i=0;i<N*N;i++)if(R.s.a[i]|R.s.b[i]){mx=std::min(mx,i/N);my=std::min(my,i%N);}
          char buf[64];for(int i=0;i<N*N;i++)if(R.s.a[i]|R.s.b[i]){sprintf(buf,"%d,%d:%llx/%llx ",i/N-mx,i%N-my,(unsigned long long)(R.s.a[i]>>16&0xffffffff),(unsigned long long)(R.s.b[i]>>16&0xffffffff));k+=buf;}
          if(best.empty()||k<best)best=k;
          R.step(0);
          for(int i=0;i<N*N;i++){ups[i]+=R.s.b[i]>>63;dns[i]+=R.s.b[i]&1;}
        }
        if(seen[best]++==0){
          printf("P%ld seed",lam);for(int j:id)printf(" (%d;%d,%d,%d)",cs[j].sl,cs[j].i/N-(N-bx)/2,cs[j].i%N-(N-by)/2,cs[j].z-30);
          printf(" up");for(auto&p:ups)if(p.second)printf(" %d,%d*%d",p.first/N-(N-bx)/2,p.first%N-(N-by)/2,p.second);
          printf(" dn");for(auto&p:dns)if(p.second)printf(" %d,%d*%d",p.first/N-(N-bx)/2,p.first%N-(N-by)/2,p.second);
          printf("\n");fflush(stdout);}
      }}
    int j=m-1;while(j>=0&&id[j]==K-m+j)j--;if(j<0)break;id[j]++;for(int l=j+1;l<m;l++)id[l]=id[l-1]+1;
  }
  fprintf(stderr,"cells %d clears %d bad %d undecided %d periodic %d orbits %zu\n",K,nq,nbad,nund,nper,seen.size());
}
