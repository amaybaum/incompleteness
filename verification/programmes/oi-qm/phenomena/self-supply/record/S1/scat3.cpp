#include "core2.h"
#define ONE ((u64)1)
// mover put into the full state of a source at z = 64-30-p below it (upward), any column. exact return of the whole 128 window
int main(int c,char**v){
  int m=atoi(v[1]),bx=atoi(v[2]),by=atoi(v[3]),bz=atoi(v[4]); int T=1200; int stride=c>5?atoi(v[5]):1; int all=c>6;
  struct C{int sl,i,z;};std::vector<C> cs;
  for(int sl=0;sl<2;sl++)for(int x=0;x<bx;x++)for(int y=0;y<by;y++)for(int z=0;z<bz;z++) if(((x+y+z+sl)&1)==0) cs.push_back({sl,(x+(N-bx)/2)*N+y+(N-by)/2,z+62});
  std::set<St> seen; std::vector<int> id(m);for(int i=0;i<m;i++)id[i]=i; int K=cs.size();long cnt=0,ntry=0,nret=0,ncop=0,nbad=0,nn=0;
  while(1){ if(cnt++%stride==0){
    Sim S;S.init();for(int j:id){C&q=cs[j];(q.sl?S.s.b:S.s.a)[q.i]|=ONE<<q.z;}
    St ref=S.s;long lam=0,pw=128,last=0;bool per=false;
    for(int t=1;t<=T&&!S.bad;t++){S.step(0);if(S.s==ref){lam=t-last;per=true;break;}if(t==pw){ref=S.s;last=t;pw*=2;}}
    bool z=true;for(int i=0;i<N*N;i++)if(S.s.a[i]|S.s.b[i])z=false;
    if(per&&!S.bad&&!z){
      Sim R=S;St mn=S.s;for(int i=0;i<lam;i++){R.step(0);if(R.s<mn)mn=R.s;}
      if(seen.insert(mn).second){ long t0=S.t;
        for(int ic=N+1;ic<N*N-N-1;ic++){int ix=ic/N,iy=ic%N;if(iy==0||iy==N-1)continue;
          for(int p=0;p<2*lam;p++){ int zz=34-p;
            int px=ix-(N-bx)/2,py=iy-(N-by)/2; if(((px+py+zz-62+1+t0)&1)!=0)continue;
            Sim A=S,B=S; if((A.s.b[ic]>>zz&1)||(A.s.a[ic]>>(zz-1)&1))continue; B.s.b[ic]|=ONE<<zz;B.s.a[ic]|=ONE<<(zz-1);
            std::vector<std::array<int,4>> df; ntry++; bool adj=false; long back=-1;
            for(int t=0;t<600;t++){A.step(0);B.step(0);
              if(A.bad||B.bad)break; for(int q:{ic-1,ic+1,ic-N,ic+N})if((A.s.b[q]&1)||(B.s.b[q]&1)){adj=true;} if(adj)break;
              for(int i=0;i<N*N;i++){int a=A.s.b[i]>>127,b=B.s.b[i]>>127;if(a!=b)df.push_back({0,i,t,b});a=A.s.b[i]&1;b=B.s.b[i]&1;if(a!=b)df.push_back({1,i,t,b});}
              if(A.s==B.s){back=t;break;}}
            if(A.bad||B.bad||adj){nbad++;continue;}
            if(back<0){nn++;continue;}
            nret++; std::set<std::pair<int,int>> st;for(auto&d:df)st.insert({d[0],d[1]});
            // copy: at least two streams differ, not counting (down, input column) when only shifted? print everything
            if(st.size()>=2){ncop++;
              printf("P%ld seed",lam);for(int j:id)printf(" (%d;%d,%d,%d)",cs[j].sl,cs[j].i/N-(N-bx)/2,cs[j].i%N-(N-by)/2,cs[j].z-62);
              printf(" in %d,%d z %d t0 %ld back %ld :",px,py,zz-62,t0,back);for(auto&d:df)printf(" %c%d,%d@%d%c",d[0]?'d':'u',d[1]/N-(N-bx)/2,d[1]%N-(N-by)/2,d[2],d[3]?'+':'-');printf("\n");}
          }}
      }}}
    int j=m-1;while(j>=0&&id[j]==K-m+j)j--;if(j<0)break;id[j]++;for(int l=j+1;l<m;l++)id[l]=id[l-1]+1;
  }
  fprintf(stderr,"orbits %zu tries %ld bad %ld noreturn %ld return %ld copy %ld\n",seen.size(),ntry,nbad,nn,nret,ncop);
}
