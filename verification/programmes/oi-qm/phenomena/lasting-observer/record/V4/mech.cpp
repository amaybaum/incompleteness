#include "bundle.cpp"
// mechanism and writing. modes:
// half   : only the lower half of the bundle is filled at the start; density by eighths of the height
// same   : two different fillings, same errors: do they become equal? (worlds k and k+256)
// write  : bit 0, then m movers sent in on lane(s); share of worlds active afterwards (no errors)
// erase  : bit 1 (random filling), then a random train of movers on all lanes for S ticks; share empty afterwards (no errors)
struct R{mt19937_64 r;};
int main(int c,char**v){string mode=v[1];BG b=rd(v[2]);mt19937_64 r(atoll(v[3]));Dev D(b,3);D.clean();int H=D.h;auto rv=[&](){V a;for(int k=0;k<8;k++)((U*)&a)[k]=r();return a;};vector<int>k;
 auto on=[&](double th){D.count(k);double f=0;for(int x:k)f+=x>=th*2*D.n&&x>0;return f/512;};
 auto prof=[&](long T){vector<double>p(8,0);vector<int>m(8,0);for(int i=0;i<D.N;i++)if(D.dev[i])m[D.c[i][2]*8/H]++;for(long s=0;s<64;s++){D.step();for(int i=0;i<D.N;i++)if(D.dev[i]){V a=D.mw(i);for(int q=0;q<8;q++)p[D.c[i][2]*8/H]+=__builtin_popcountll(((U*)&a)[q]);}}for(int j=0;j<8;j++)printf(" %.3f",p[j]/64/512/m[j]);puts("");};
 if(mode=="half"){double d=atof(v[4]);double part=atof(v[5]);for(int i=0;i<D.N;i++)if(D.dev[i]&&D.c[i][2]<H*part){D.o[i]=rv();D.w[i]=rv();}Noise q(d/2,r());long t=0;for(double T:{0.,0.05,0.5,1.,2.,4.}){while(t<T/d){D.step();q.hit(D);t++;}printf("%s d=%g lower %.2f filled, t*d=%.2f:",v[2]+6,d,part,T);prof(0);}}
 if(mode=="same"){double d=atof(v[4]);for(int i=0;i<D.N;i++)if(D.dev[i]){D.o[i]=rv();D.w[i]=rv();}Noise q(d/2,r());long t=0;for(double T:{0.,0.1,0.5,1.,2.,3.,4.,6.}){while(t<T/d){D.step();
     // same errors for world j and j+256: draw on 256 worlds
     double L=512.*D.noisy.size();while(q.next<L){U z=(U)q.next;int w=z&511;if(w<256){D.flip(D.w,D.noisy[z>>9],w);D.flip(D.w,D.noisy[z>>9],w+256);}q.next+=1+q.gap();}q.next-=L;t++;}
    double diff=0;int eq=0;vector<int>e(256,0);double dens=0;for(int i=0;i<D.N;i++)if(D.dev[i])for(V a:{D.mw(i),D.mo(i)})for(int k=0;k<4;k++){U x=((U*)&a)[k]^((U*)&a)[k+4];dens+=__builtin_popcountll(((U*)&a)[k]);while(x){e[k*64+__builtin_ctzll(x)]++;x&=x-1;}}for(int x:e){diff+=x;eq+=x==0;}printf("%s d=%g same errors, different fillings, t*d=%.2f: share of slots that differ %.3f (independent would give %.3f), equal %d/256\n",v[2]+6,d,T,diff/256/2/D.n,2*(dens/256/2/D.n)*(1-dens/256/2/D.n),eq);}}
 if(mode=="write"||mode=="erase"){int S=atoi(v[4]);double rate=atof(v[5]);int lanes=atoi(v[6]);if(mode=="erase")for(int i=0;i<D.N;i++)if(D.dev[i]){D.o[i]=rv();D.w[i]=rv();}
  for(int t=0;t<20*H;t++)D.step();double f0=on(0);
  // inject: a mover entering on lane e: mark at the end cell at tick t in w (and nothing behind it): in the outflow law the pair (o: end, w: inner) moves inwards
  vector<V>pend(D.end.size(),_mm512_setzero_si512());for(int t=0;t<S;t++){vector<V>nw(D.end.size());for(size_t e=0;e<D.end.size();e++){V a=_mm512_setzero_si512();if((int)e<lanes)for(int k=0;k<8;k++){U m=0;for(int q=0;q<64;q++)if((r()>>11)*0x1p-53<rate)m|=1ULL<<q;((U*)&a)[k]=m;}nw[e]=a;}
    D.step();for(size_t e=0;e<D.end.size();e++){int i=D.end[e].first;D.w[i]=_mm512_xor_si512(D.w[i],nw[e]);}}
  for(int t=0;t<20*H;t++)D.step();double f1=on(0),f2=on(0.1);D.count(k);double m=0;for(int x:k)m+=x;printf("%s %s signals for %d ticks, rate %.3f on %d lanes: anything wrong before %.3f, after %.3f, read as 1 %.3f, mean wrong %.3f\n",mode.c_str(),v[2]+6,S,rate,lanes,f0,f1,f2,m/512/2/D.n);}
}
