// Independent finite enumeration from the two Dec 28 comparison notes.
// Standalone. Build and run in a directory where the output filenames are free.
#include <algorithm>
#include <array>
#include <cassert>
#include <map>
#include <set>
#include <sstream>
#include <tuple>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
#ifdef NDEBUG
#error Keep checks enabled (compile without -DNDEBUG)
#endif
using namespace std;

#define PROPERTIES(X) \
 X(cycle) X(spatialSome) X(spatialAll) X(prec) X(precOpen) X(relay) X(longDelay) X(longPlus1) X(atLeast2) X(width1) X(width1Long) \
 X(leftToRight) X(rightToLeft) X(longLR) X(longRL) \
 X(adjUntilRead) X(adjUntilReadLong) X(readerCurrent) X(readerCurrentLong) \
 X(sourceCurrent) X(sourceCurrentLong) X(clean) X(cleanLong) X(one) X(oneLong) \
 X(strongNoPrec) X(strongPrec) X(strongPrecLR) X(strongPrecRL) X(strongPrecOpen) \
 X(strongPrecDirect) X(strongPrecBoth) X(strongPrecMin2) X(strongPrecMin1) \
 X(strongAllowPrev) X(strongAllowPrevOutside) X(strongAllowPrevAtK) X(strongNoClean) X(strongNoOne) \
 X(currentOnly) X(currentOnlyLong)
#define ENUM(x) x,
enum Prop {PROPERTIES(ENUM) COUNT};
#undef ENUM
#define NAME(x) #x,
const char *labels[] = {PROPERTIES(NAME)};
#undef NAME
using Flags = array<bool,COUNT>;
struct Case {
  Flags has{};
  int protectedStates=0, cycles=0, attracted=0, cycleStates=0, periodMax=0;
  int delayMax=0, marginMax=0;
  int relays=0, delayed=0, strong=0;
};
struct Sample {
  int g,f,n,L,x,y,k,w,dir,d;
  bool precursor, clean, one;
  int enter=-1, from=-1;
  string text(int z) const {
    if(z<0) return "-";
    string s;
    for(int i=0;i<n;i++) s+=char('0'+((z>>i)&1));
    return s;
  }
  void print(ostream& os,const string& kind) const {
    auto word = [&](int z) {
      return z<0?string("-"):(g?text(z>>n)+"/":"")+text(z);
    };
    os<<kind<<" f="<<f<<" g="<<g<<" n="<<n<<" L="<<L<<" dir="<<(dir>0?"LR":"RL")
      <<" k="<<k<<" w="<<w<<" d="<<d<<" one="<<one<<" clean="<<clean<<" prec="<<precursor
      <<" A="<<word(x)<<" B="<<word(y);
    if(precursor) os<<" edge="<<word(from)<<"->"<<word(enter);
    os<<"\n";
  }
};
constexpr int MAX=1<<14;
struct Graph {
  int n, m, mask, f, g, size;
  bool layered, showedHidden=false;
  int peeled[MAX], queue[MAX];
  bool accounted[MAX];
  int succ[MAX], indeg[MAX], seen[MAX], extra[MAX], inFrom[MAX], inLast[MAX];
  int c[MAX], length;
  long long comparisons=0, transitions=0, exported=0;
  Case res;
  ofstream &examples,&witnesses;
  array<array<bool,COUNT>,3> first{};
  array<bool,4096> found{};
  Sample longest[3]{};
  Graph(ofstream& file,ofstream& w): examples(file), witnesses(w) {}
  // Word bit i is site i, read spatially from left to right, regardless of orientation.
  // Ordinary states store only the current word. Gated states, even for g=0,
  // store z = previous * 2^n + current.
  void construct(){
    fill(indeg,indeg+size,0);
    fill(seen,seen+size,-1);
    fill(extra,extra+size,0);
    fill(inLast,inLast+size,0);
    fill(inFrom,inFrom+size,-1);
    const int high=m/2;
    for(int x=0;x<m;x++){
      int a=0,b=0,u=0,v=0;
      // Evaluate both 00 and 11 exteriors, retaining the separate endpoint changes.
      for(int i=0;i<n;i++){
        int l=i==0?0:(x>>(i-1))&1, h=(x>>i)&1, r=i+1==n?0:(x>>(i+1))&1;
        int j=4*l+2*h+r, q=2*l+r;
        a|=((f>>j)&1)<<i;
        b|=((g>>q)&1)<<i;
        if(i==0||i+1==n){
          j^=i==0?4:1;
          q^=i==0?2:1;
        }
        u|=((f>>j)&1)<<i;
        v|=((g>>q)&1)<<i;
      }
      int carry=layered?x*m:0;
      for(int p=0; p<(layered?m:1); p++){
        int z=p*m+x, y=carry+(a^(p&b)), delta=(a^u)^(p&(b^v));
        transitions++;
        if(delta==0){
          succ[z]=y;
          indeg[y]++;
          if(indeg[y]==1)inFrom[y]=z;
          inLast[y]=z;
          res.protectedStates++;
        } else {
          // Relaxed test only. An unprotected last predecessor with chosen exterior.
          succ[z]=-1;
          extra[y]++;
          if(delta&1) extra[y^1]++;
          if(delta&high) extra[y^high]++;
          if(delta==(high|1)) extra[y^delta]++;
        }
      }
    }
  }
  // Cross-check every state using a 16-entry single-cell lookup for the
  // previous bit and current triple. Vary exterior inputs at each end.
  void verifyEdges(){
    int lut[16];
    for(int j=0;j<16;j++){
      int triple=j&7, pair=(triple>>2)*2+(triple&1);
      lut[j]=((f>>triple)&1)^((j>>3)&(g>>pair));
    }
    fill(peeled,peeled+size,0);
    fill(accounted,accounted+size,false);
    for(int z=0;z<size;z++){
      int x=z%m, p=z/m;
      // q shifts the neighborhood so local left neighbor is the low bit.
      int q=x<<1, out=0;
      auto idx=[&](int i){
        int t=(q>>i)&7;
        return 8*((p>>i)&1)+4*(t&1)+(t&2)+(t>>2);
      };
      bool ok=lut[idx(0)]==lut[idx(0)+4] && lut[idx(n-1)]==lut[idx(n-1)+1];
      if(ok){
        for(int i=0;i<n;i++) out+=lut[idx(i)]<<i;
        int y=out+(layered?(x<<n):0);
        assert(succ[z]==y);
        peeled[y]++;
      } else assert(succ[z]==-1);
    }
    for(int z=0;z<size;z++)assert(peeled[z]==indeg[z]);
    int head=0, tail=0;
    for(int z=0;z<size;z++)if(!peeled[z])queue[tail++]=z;
    while(head<tail){
      int y=succ[queue[head++]];
      if(y>=0 && --peeled[y]==0)queue[tail++]=y;
    }
    // Exactly the cycle vertices remain, one incoming cycle edge each.
  }
  int diff(int i,int j) const {return c[i]^c[j];}
  // Test a given orientation. The adjacent differing source site is forced
  // by the outermost initial difference facing the reader and effect.
  void checkPair(int a,int b,int dir,bool currentOnly,int enter,int from){
    int t0=diff(a,b), ux=t0&mask, up=t0>>n;
    int changed=currentOnly?ux:ux|up;
    if(!ux) return;
    int k=dir>0?n-1:0;
    while(!(changed&(1<<k)))k-=dir;
    int adj=1<<k;
    if(!(ux&adj)) return;
    int free=dir==1?n-1-k:k;
    if(free<2) return;
    int source=dir==1?(2*adj-1):(mask^(adj-1)), reader=0;
    bool prec=enter>=0;
    // The value for the relaxed test is set on this cycle, separately from res.
    bool anyPrec=cycleOpen;
    const int family=g==0?0:(g==15?1:2);
    const bool onlyCurrent=ux==adj, single=onlyCurrent && !up;
    for(int w=1; w<free; w++){
      reader|=1<<(k+dir*w);
      int effect=mask^source^reader;
      int i=a,j=b;
      bool allCurrent=true,allSource=true,confined=true;
      // At a full-period return t=L the initial R equality would break retention.
      for(int t=1;t<length;t++){
        if(++i==length)i=0;
        if(++j==length)j=0;
        int dz=diff(i,j), dx=dz&mask, du=dx|(dz>>n);
        int test=currentOnly?dx:du;
        if(test&effect){
          int d=t-1;
          if(currentOnly && d<w && !showedHidden){
            showedHidden=true;
            Sample s{g,f,n,length,c[a],c[b],k,w,dir,d,prec,confined,single,enter,from};
            s.print(examples,"diagnosticCurrentOnlyEarly");
          }
          if(currentOnly && d==0) break;
          if(!currentOnly) assert(d>=w); // no signal faster than one cell per update
          bool lng=d>w;
          auto& flags=res.has;
          if(currentOnly){
            flags[Prop::currentOnly]=true;
            flags[currentOnlyLong]|=lng;
            break;
          }
          res.delayMax=max(res.delayMax,d);
          res.marginMax=max(res.marginMax,d-w);
          flags[relay]=true;
          flags[longDelay]|=lng;
          flags[longPlus1]|=d>=w+2;
          flags[atLeast2]|=d>=2;
          flags[width1]|=w==1;
          flags[width1Long]|=w==1 && lng;
          flags[dir>0?leftToRight:rightToLeft]=true;
          flags[dir>0?longLR:longRL]|=lng;
          flags[adjUntilRead]|=!(dx&adj);
          flags[adjUntilReadLong]|=lng && !(dx&adj);
          flags[readerCurrent]|=allCurrent;
          flags[readerCurrentLong]|=lng && allCurrent;
          flags[sourceCurrent]|=allSource;
          flags[sourceCurrentLong]|=lng && allSource;
          flags[clean]|=confined && d>=2;
          flags[cleanLong]|=lng && confined;
          flags[one]|=single;
          flags[oneLong]|=lng && single;
          bool strong=lng && single && confined;
          flags[strongNoPrec]|=strong;
          flags[strongPrec]|=strong&&prec;
          flags[dir>0?strongPrecLR:strongPrecRL]|=strong&&prec;
          flags[strongPrecOpen]|=strong&&anyPrec;
          flags[strongPrecDirect]|=strong&&(indeg[c[a]]>1||indeg[c[b]]>1);
          flags[strongPrecBoth]|=strong&&(indeg[c[a]]>1&&indeg[c[b]]>1);
          flags[strongPrecMin2]|=d>=2&&prec&&single&&confined;
          flags[strongPrecMin1]|=prec&&single&&confined;
          flags[strongAllowPrev]|=lng&&prec&&onlyCurrent&&confined;
          flags[strongAllowPrevOutside]|=lng&&prec&&onlyCurrent&&confined&&!(up&adj);
          flags[strongAllowPrevAtK]|=lng&&prec&&onlyCurrent&&confined&&!(up&~adj);
          flags[strongNoClean]|=lng&&prec&&single;
          flags[strongNoOne]|=lng&&prec&&confined;
          Sample s{g,f,n,length,c[a],c[b],k,w,dir,d,prec,confined,single,enter,from};
          res.relays++;
          exported++;
          res.delayed+=lng;
          res.strong+=strong&&prec;
          witnesses<<f<<","<<g<<","<<n<<","<<length<<","<<(dir>0?"LR":"RL")<<","<<k<<","<<w<<","<<d
            <<","<<c[a]<<","<<c[b]<<","<<(length+b-a)<<","<<from<<","<<enter<<","<<single<<","<<confined
            <<","<<int(strong&&prec)<<","<<(layered?"gated":"ordinary")<<"\n";
          if(longest[family].d<d) longest[family]=s;
          if(strong&&prec&&!found[g*256+f]){
            found[g*256+f]=true;
            s.print(examples,"strongPrec");
          }
          auto show=[&](Prop prop,bool cond) {
            if(cond&&!first[family][prop]){
              first[family][prop]=true;
              s.print(examples,labels[prop]);
            }
          };
          show(relay,true);
          show(longDelay,lng);
          show(strongNoPrec,strong&&!prec);
          show(strongPrecMin2,d>=2&&!lng&&prec&&single&&confined);
          show(strongPrecMin1,d==1&&prec&&single);
          show(strongAllowPrev,lng&&prec&&onlyCurrent&&!single&&confined);
          show(strongNoClean,lng&&prec&&single&&!confined);
          show(strongNoOne,lng&&prec&&!onlyCurrent&&confined);
          break;
        }
        if((dx&adj)||!(test&reader)) break;
        allCurrent=allCurrent&&bool(dx&reader);
        allSource=allSource&&!(dx&source);
        if(t>=2) confined=confined&&!(du&source);
      }
    }
  }
  // Independent role-first check. Explicitly try every split in both
  // orientations and every phase pair, without inferring k or early-failing.
  void verifyRoles(bool hasPrec, int oldR, int oldD, int oldS){
    int nr=0, nd=0, ns=0;
    int both=layered?m+1:1;
    for(int dir: {1,-1}) for(int s=1;s<=n-2;s++) for(int w=1;w<n-s;w++){
      int k=dir>0?s-1:n-s, R=0,E=0;
      for(int pos=0;pos<n;pos++){
        int bit=1<<(dir>0?pos:n-pos-1);
        if(pos>=s+w)E+=bit;
        else if(pos>=s)R+=bit;
      }
      R*=both; E*=both;
      for(int a=0;a<length;a++)for(int b=0;b<a;b++){
        int z0=diff(a,b);
        if((z0&(R|E)) || !(z0&(1<<k)))continue;
        bool hold=true, isolated=true;
        for(int t=1;t<length;t++){
          int z=diff((a+t)%length,(b+t)%length);
          if(z&E){
            if(hold && t>1){
              nr++;
              if(t-1>w){
                nd++;
                if(hasPrec && isolated && z0==(1<<k))ns++;
              }
            }
            break;
          }
          if(!(z&R) || (z&(1<<k)))hold=false;
          if(t>=2 && (z&~R))isolated=false;
        }
      }
    }
    assert(nr==res.relays-oldR && nd==res.delayed-oldD && ns==res.strong-oldS);
  }
  bool cycleOpen=false;
  void processCycle(){
    bool some=false, all=true;
    for(int i=0;i<length;i++){
      assert(peeled[c[i]]==1 && !accounted[c[i]]);
      accounted[c[i]]=true;
      bool mixed=(c[i]&mask)!=0 && (c[i]&mask)!=mask;
      some|=mixed;
      all&=mixed;
    }
    if(length<=1)return;
    res.has[spatialSome]|=some;
    res.has[spatialAll]|=all;
    res.has[cycle]=true;
    res.periodMax=max(res.periodMax,length);
    res.cycles++;
    res.cycleStates+=length;
    int enter=-1,from=-1;
    cycleOpen=false;
    for(int i=0;i<length;i++){
      int z=c[i];
      if(indeg[z]>1){
        enter=z;
        cycleOpen=true;
        from=inFrom[z]==c[(i+length-1)%length]?inLast[z]:inFrom[z];
        assert(succ[from]==z && from!=c[(i+length-1)%length]);
      }
      if(extra[z]>0) cycleOpen=true;
    }
    bool hasPrec=enter>=0;
    if(g==15)assert(!cycleOpen);
    res.has[prec]|=hasPrec;
    res.has[precOpen]|=cycleOpen;
    res.attracted+=hasPrec;
    int oldR=res.relays,oldD=res.delayed,oldS=res.strong;
    for(int a=0;a<length;a++) for(int b=0;b<a;b++){
      comparisons++;
      for(int dir: {1,-1}){
        checkPair(a,b,dir,false,enter,from);
        checkPair(a,b,dir,true,enter,from);
      }
    }
    verifyRoles(hasPrec,oldR,oldD,oldS);
  }
  Case evaluate(int ff,int gg,int nn,bool lag){
    n=nn;
    m=1<<n;
    mask=m-1;
    g=gg;
    f=ff;
    layered=lag;
    size=layered?m*m:m;
    res=Case{};
    construct();
    verifyEdges();
    for(int z=0;z<size;z++) if(seen[z]<0){
      int y=z;
      while(y>=0&&seen[y]<0){
        seen[y]=z;
        y=succ[y];
      }
      if(y>=0&&seen[y]==z){
        length=0;
        int t=y;
        do {
          c[length++]=t;
          t=succ[t];
        } while(t!=y);
        processCycle();
      }
    }
    for(int z=0;z<size;z++)assert(peeled[z]==int(accounted[z]));
    assert(res.has[relay]==(res.relays>0) && res.has[longDelay]==(res.delayed>0)
      && res.has[strongPrec]==(res.strong>0));
    return res;
  }
};
static Case results[4096][13];
static Case zeroLag[256][8];
static ofstream examples("examples.txt");
static ofstream witnesses("witnesses.csv");
static Graph graph(examples,witnesses);
static int bitmirror(int x,int bits){
  int y=0;
  for(int i=0;i<bits;i++)y|=((x>>i)&1)<<(bits-1-i);
  return y;
}
static int reflected(int law){
  int f=law%256,g=law/256,ff=0,gg=0;
  for(int i=0;i<8;i++)ff|=((f>>i)&1)<<bitmirror(i,3);
  for(int i=0;i<4;i++)gg|=((g>>i)&1)<<bitmirror(i,2);
  return gg*256+ff;
}
static int conjugateLaw(int law){
  int f=law%256,g=law/256,ff=255^bitmirror(f,8),gg=bitmirror(g,4);
  for(int i=0;i<8;i++)ff^=((gg>>(2*(i>>2)+(i&1)))&1)<<i;
  return gg*256+ff;
}
static void symmetric(const Case& a, Case b, bool swapDir){
  if(swapDir){
    swap(b.has[leftToRight],b.has[rightToLeft]);
    swap(b.has[longLR],b.has[longRL]);
    swap(b.has[strongPrecLR],b.has[strongPrecRL]);
  }
  assert(a.has==b.has&&a.protectedStates==b.protectedStates&&a.cycles==b.cycles&&
         a.attracted==b.attracted&&a.cycleStates==b.cycleStates&&a.periodMax==b.periodMax&&
         a.delayMax==b.delayMax&&a.marginMax==b.marginMax&&a.relays==b.relays&&
         a.delayed==b.delayed&&a.strong==b.strong);
}
// Use the same protected graph for the separately specified 7-site fixed-end
// subset of f=35,g=15. Bit pair 11 is excluded from the five interior sites.
static void fixedEnds(){
  assert(graph.f==35 && graph.g==15 && graph.n==7 && graph.layered);
  const int ends=65;
  array<bool,16384> seen{};
  map<int,int> periods;
  int size=0;
  auto subset=[&](int z){
    return z>=0 && ((z&127)&(z>>7))==ends;
  };
  for(int z=0;z<16384;z++)if(subset(z)){
    size++;
    assert(subset(graph.succ[z]));
    if(!seen[z]){
      int l=0,x=z;
      do {
        assert(!seen[x]);
        seen[x]=true;
        x=graph.succ[x];
        l++;
      }while(x!=z);
      periods[l]++;
    }
  }
  cout<<"f=35 g=15 n=7 fixed-end size="<<size<<" period:orbit-count";
  for(auto p:periods)cout<<" "<<p.first<<":"<<p.second;
  cout<<"\n";
}
static Case& getCase(int law,int n,bool lag){
  if(law<256 && lag) return zeroLag[law][n];
  return results[law][n];
}
struct Group { const char* name; int first,last,nmax; bool lag; };
const Group groups[]={
  {"ordinary3-7",0,255,7,false},{"ordinary3-12",0,255,12,false},
  {"reversible3-7",3840,4095,7,true},{"partial3-7",256,3839,7,true},
  {"g0lag3-7",0,255,7,true},{"gates3-7",0,4095,7,true}
};
static int countLaws(Group q,int lo,int hi,int h){
  int count=0;
  for(int law=q.first;law<=q.last;law++){
    for(int n=lo;n<=hi;n++)if(getCase(law,n,q.lag).has[h]){
      count++;
      break;
    }
  }
  return count;
}
// Read the serialized positive certificates back independently. No use of
// Graph, its lookup tables, its phase arrays, or its bit masks for the roles.
static void replayCertificates(){
  ifstream input("witnesses.csv");
  string line;
  getline(input,line);
  map<tuple<int,int,bool>,array<int,3>> tallies;
  set<array<int,8>> keys;
  while(getline(input,line)){
    replace(line.begin(),line.end(),',',' ');
    istringstream row(line);
    int f,g,n,L,k,w,d,A,B,offset,from,entry,single,confined,strong;
    string dir,model;
    row>>f>>g>>n>>L>>dir>>k>>w>>d>>A>>B>>offset>>from>>entry>>single>>confined>>strong>>model;
    assert(row && (model=="ordinary"||model=="gated") && (dir=="LR"||dir=="RL"));
    bool lag=(model=="gated");
    int step=dir=="LR"?1:-1, law=256*g+f, m=1<<n;
    assert(n>=3 && n<=(lag?7:12) && L>d+1 && d>=w && w>0);
    assert(k>=0 && k<n && k+(w+1)*step>=0 && k+(w+1)*step<n);
    assert(0<offset && offset<L && 0<=A && A<(lag?m*m:m) && A!=B);
    assert(keys.insert({int(lag),law,n,min(A,B),max(A,B),step,k,w}).second);
    auto move=[&](int z){
      int y=-1;
      for(int boundary=0;boundary<4;boundary++){
        int out=lag?(z%m)*m:0;
        for(int j=0;j<n;j++){
          int l=j?(z>>(j-1))&1:boundary&1;
          int c=(z>>j)&1;
          int r=j+1<n?(z>>(j+1))&1:boundary>>1;
          int previous=(z>>(n+j))&1;
          int now=((f>>(4*l+2*c+r))&1)^((g>>(2*l+r))&previous);
          out+=now<<j;
        }
        if(y>=0)assert(out==y);
        y=out;
      }
      return y;
    };
    vector<int> orbit;
    int x=A;
    for(int t=0;t<L;t++){
      if(t)assert(x!=A);
      orbit.push_back(x);
      x=move(x);
    }
    assert(x==A && orbit[offset]==B);
    if(from>=0){
      assert(move(from)==entry && find(orbit.begin(),orbit.end(),entry)!=orbit.end()
             && find(orbit.begin(),orbit.end(),from)==orbit.end());
    } else assert(from==-1 && entry==-1);
    bool isolated=true;
    for(int t=0;t<=d+1;t++){
      int z=orbit[t]^orbit[(offset+t)%L];
      bool R=false,E=false,S=false;
      for(int j=0;j<n;j++){
        bool altered=((z>>j)&1) || ((z>>(n+j))&1);
        int distance=(j-k)*step;
        if(distance<=0) S|=altered;
        else if(distance<=w) R|=altered;
        else E|=altered;
      }
      bool adj=(z>>k)&1;
      if(t==0)assert(!R && !E && adj);
      else if(t<=d){
        assert(R && !E && !adj);
        if(t>=2)isolated&=!S;
      } else assert(E);
    }
    assert(single==((A^B)==(1<<k)) && confined==isolated);
    assert(strong==(d>w && single && confined && from>=0));
    auto& a=tallies[{law,n,lag}];
    a[0]++;
    a[1]+=d>w;
    a[2]+=strong;
  }
  assert(input.eof());
  for(bool lag:{false,true})for(int law=0;law<(lag?4096:256);law++)for(int n=3;n<=(lag?7:12);n++){
    auto& r=getCase(law,n,lag);
    auto& a=tallies[{law,n,lag}];
    assert(r.relays==a[0] && r.delayed==a[1] && r.strong==a[2]);
  }
  cout<<"Distinct witness keys, four-exterior orbit replays and per-case export totals passed for "
      <<keys.size()<<" rows.\n";
}
int main(){
  ofstream table("cases.csv");
  assert(table && examples && witnesses);
  table<<"model,f,g,n,protectedStates,cycles,cyclesWithPrecursor,cycleStates,periodMax,delayMax,marginMax,relayCount,longCount,strongCount";
  for(auto key:labels)table<<","<<key;
  table<<"\n";
  witnesses<<"f,g,n,L,dir,k,w,d,A,B,offset,offcycle,entry,one,confined,strong,model\n";
  int cases=0;
  for(bool lag:{false,true}){
    for(int law=0;law<(lag?4096:256);law++){
      int f=law%256,g=law/256;
      for(int n=3;n<=(lag?7:12);n++){
        cases++;
        Case r=graph.evaluate(f,g,n,lag);
        getCase(law,n,lag)=r;
        if(lag && f==35 && g==15 && n==7)fixedEnds();
        table<<(lag?"gated":"ordinary")<<","<<f<<","<<g<<","<<n<<","<<r.protectedStates
             <<","<<r.cycles<<","<<r.attracted<<","<<r.cycleStates<<","<<r.periodMax
             <<","<<r.delayMax<<","<<r.marginMax<<","<<r.relays<<","<<r.delayed<<","<<r.strong;
        for(bool v:r.has)table<<","<<int(v);
        table<<"\n";
      }
    }
    cout<<(lag?"plus gated":"ordinary")<<" cumulative cases="<<cases<<" states="<<graph.transitions
        <<" unorderedPhasePairs="<<graph.comparisons<<"\n";
    for(int law=0;law<(lag?4096:256);law++)for(int n=3;n<=(lag?7:12);n++){
      auto& r=getCase(law,n,lag);
      symmetric(r,getCase(reflected(law),n,lag),true);
      symmetric(r,getCase(conjugateLaw(law),n,lag),false);
      if(lag&&law<256){
        auto& ordinary=getCase(law,n,false);
        assert(r.cycles==ordinary.cycles && r.cycleStates==ordinary.cycleStates &&
               r.periodMax==ordinary.periodMax && r.attracted==r.cycles &&
               r.protectedStates==ordinary.protectedStates*(1<<n));
      }
    }
  }
  cout<<"All edge, peeling, role-first, reflection, color conjugation, g=0 projection and g=15 isolation checks passed.\n";
  long long rows=0;
  cout<<"model rows longRows strongRows maxDelay maxMargin lawsAtMaxDelay(f,g)\n";
  for(auto q:groups){
    int total=0,delays=0,strong=0,longest=0,margin=0;
    set<int> maximal;
    for(int law=q.first;law<=q.last;law++)for(int n=3;n<=q.nmax;n++){
      auto& r=getCase(law,n,q.lag);
      total+=r.relays;
      delays+=r.delayed;
      strong+=r.strong;
      if(r.delayMax>longest){
        longest=r.delayMax;
        maximal.clear();
      }
      if(r.delayMax>0 && r.delayMax==longest)maximal.insert(law);
      margin=max(margin,r.marginMax);
    }
    if(q.nmax==12 || (q.lag&&q.first==0&&q.last==4095))rows+=total;
    cout<<q.name<<" "<<total<<" "<<delays<<" "<<strong<<" "<<longest<<" "<<margin;
    for(int law:maximal)cout<<" ("<<law%256<<","<<law/256<<")";
    cout<<"\n";
  }
  assert(rows==graph.exported);
  cout<<"witnesses.csv data rows="<<rows<<"\n";
  cout<<"property";
  for(auto q:groups)cout<<" "<<q.name;
  cout<<"\n";
  for(int h=0;h<COUNT;h++){
    cout<<labels[h];
    for(auto q:groups)cout<<" "<<countLaws(q,3,q.nmax,h);
    cout<<"\n";
  }
  cout<<"\nmodel n cycle prec relay longDelay strongPrec (at n alone, then cumulative 3 through n)\n";
  for(auto q:groups)for(int n=3;n<=q.nmax;n++){
    cout<<q.name<<" "<<n;
    for(int lo:{n,3}){
      cout<<" |";
      for(Prop h:{cycle,prec,relay,longDelay,strongPrec})cout<<" "<<countLaws(q,lo,n,h);
    }
    cout<<"\n";
  }
  for(auto& s:graph.longest)if(s.d>0)s.print(examples,"longest");
  for(int g=-2;g<=15;g++)for(Prop prop:{cycle,prec,precOpen,relay,longDelay,strongPrec}){
    int hi=g==-1?12:7;
    if(g<0)cout<<"ordinary "<<labels[prop]<<" 3-"<<hi;
    else cout<<"g="<<g<<" "<<labels[prop]<<" 3-7";
    for(int f=0;f<256;f++)for(int n=3;n<=hi;n++){
      if(getCase(max(0,g)*256+f,n,g>=0).has[prop]){
        cout<<" "<<f;
        break;
      }
    }
    cout<<"\n";
  }
  witnesses.close();
  table.close();
  examples.close();
  assert(table && examples && witnesses);
  replayCertificates();
}
