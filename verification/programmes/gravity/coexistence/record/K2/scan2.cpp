#include "core.h"
int main(int ac,char**av){q=atoi(av[1]);V=atoi(av[2]);long N=atol(av[3]);mt19937_64 rng(atoi(av[4]));int Pmax=ac>5?atoi(av[5]):24;double tl=ac>6?atof(av[6]):50;int DT=9,D=4;map<string,int> reps;long dup=0;long PM=ac>7?atol(av[7]):4000,sig=0,pg=0,still=0,cand=0;
  E.assign(B*B*B,0);bidx.assign(B*B*B,0); auto T0=clock(); long tot=0,surv=0;map<string,array<long,1>> seen;
  vector<Lat> lats; for(int a=1;a<=V;a++)if(V%a==0)for(int c=1;c<=V/a;c++)if(V/a%c==0){int f=V/a/c;for(int b=0;b<a;b++)for(int d=0;d<a;d++)for(int e=0;e<c;e++) if(a%2==0&&(b+c)%2==0&&(d+e+f)%2==0)lats.push_back({a,b,c,d,e,f});}
  shuffle(lats.begin(),lats.end(),rng); int done=0;
  for(auto&L:lats){ if((clock()-T0)/1e6>tl)break; done++;
    nb.assign(V,{});par.assign(V,0); for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++){int i=(z*L.c+y)*L.a+x;par[i]=(x+y+z)&1;for(int k=0;k<6;k++)nb[i][k]=L.idx(x+NB[k][0],y+NB[k][1],z+NB[k][2]);}
    for(int x=0;x<B;x++)for(int y=0;y<B;y++)for(int z=0;z<B;z++)bidx[(x*B+y)*B+z]=L.idx(x-OFF,y-OFF,z-OFF);
    vector<array<int,3>> rep(V);for(int z=0;z<L.f;z++)for(int y=0;y<L.c;y++)for(int x=0;x<L.a;x++)rep[(z*L.c+y)*L.a+x]={x,y,z};
    double total=pow(q,V); long M=(N==0||N>=total)?(long)total:N; bool all=M==(long)total;
    unordered_set<string> visited;
    for(long m=0;m<M;m++){ vector<u8> s(V); if(all){long r=m;for(int i=0;i<V;i++){s[i]=r%q;r/=q;}}else for(int i=0;i<V;i++)s[i]=rng()%q;
      if(all&&visited.count(string(s.begin(),s.end())))continue;
      tot++; Bg b; if(!evolve(s,b,Pmax))continue; if(all&&V<=16)for(auto&x:b.X)visited.insert(string(x.begin(),x.end()));
      // silent?
      bool sil=true; for(int t=0;t<b.P&&sil;t++)for(int i=0;i<V&&sil;i++){int S=0;for(int k=0;k<6;k++)S+=par[i]?b.X[t][nb[i][k]]:b.X[(t+b.P-1)%b.P][nb[i][k]]; if(S%3)sil=false;}
      if(sil)continue;
      bool ok=true;int far=0;string prof; for(int stage=0;stage<2&&ok;stage++){prof="";vector<string> ps;for(int t=0;t<b.P&&ok;t++)for(int i=0;i<V&&ok;i++)for(int dl=1;dl<q&&ok;dl++){int rc;vector<int>cn; int T=stage?80:16,C=stage?40:12; // half ticks
          int r=run(b,{{2*t+par[i],rep[i][0]-0,rep[i][1],rep[i][2],dl}},T,C,rc,&cn); if(r<0){ok=false;break;} if(stage){int A=*max_element(cn.begin()+20,cn.begin()+40),Bm=*max_element(cn.begin()+60,cn.end()); if(Bm>A+2){ok=false;break;} far=max(far,rc);ps.push_back(to_string(Bm)+(rc>20?"L":"s"));}}
        if(stage){sort(ps.begin(),ps.end());for(size_t i=0;i<ps.size();){size_t j=i;while(j<ps.size()&&ps[j]==ps[i])j++;prof+=ps[i]+"x"+to_string((double)(j-i)/ps.size()).substr(0,5)+" ";i=j;}}}
      if(!ok)continue; surv++; if(far>20)sig++; { map<int,int> hh; for(int t=0;t<b.P;t++)for(int i=0;i<V;i++){int S=0;for(int k=0;k<6;k++)S+=par[i]?b.X[t][nb[i][k]]:b.X[(t+b.P-1)%b.P][nb[i][k]];hh[S*100+b.X[t][i]]++;} string kk=prof+to_string(b.P);for(auto&u:hh)kk+=","+to_string(u.first)+":"+to_string(u.second); if(far<=20 && ++reps[kk]>3){dup++;continue;} }
      // all pairs inside L1 distance D, half-tick offsets 0..DT, random order, stop at first growing pair; classify whether some pair travels
      vector<array<int,8>> Pq;for(int t=0;t<b.P;t++)for(int i=0;i<V;i++)for(int d1=1;d1<q;d1++)for(int dt=0;dt<=DT;dt++)for(int x=-D;x<=D;x++)for(int y=-D+abs(x);y<=D-abs(x);y++)for(int z=-D+abs(x)+abs(y);z<=D-abs(x)-abs(y);z++){if(((x+y+z+dt)&1)||(dt==0&&(x<0||(x==0&&(y<0||(y==0&&z<=0))))))continue;for(int d2=1;d2<q;d2++)Pq.push_back({t,i,d1,dt,x,y,z,d2});}
      shuffle(Pq.begin(),Pq.end(),rng); bool gr=false;long np=0;int pfar=far; for(auto&p:Pq){ if(np++>=PM)break; auto&r=rep[p[1]];int t0=2*p[0]+par[p[1]];int rc;vector<int>cn;int m=run(b,{{t0,r[0],r[1],r[2],p[2]},{t0+p[3],r[0]+p[4],r[1]+p[5],r[2]+p[6],p[7]}},75,60,rc,&cn); pfar=max(pfar,rc); if(m<0){gr=true;break;} int A=*max_element(cn.begin()+25,cn.begin()+38),Bm=*max_element(cn.begin()+60,cn.end()); if(Bm>A+4){gr=true;break;}}
      if(gr){pg++;continue;} if(pfar<=20){still++;continue;}
      printf("CAND far %d pairs %ld singles %s| P%d | %d %d %d %d %d %d ",far,np,prof.c_str(),b.P,L.a,L.b,L.c,L.d,L.e,L.f);for(int i=0;i<V;i++)printf("%d",s[i]);puts("");fflush(stdout); cand++;
    }}
  printf("q %d V %d lattices %d of %zu, patterns %ld, singles bounded %ld (signals from singles %ld), some pair grows %ld, all pairs stay local %ld, repeats of a kind skipped %ld, CAND %ld, %.0fs\n",q,V,done,lats.size(),tot,surv,sig,pg,still,dup,cand,(clock()-T0)/1e6);}
