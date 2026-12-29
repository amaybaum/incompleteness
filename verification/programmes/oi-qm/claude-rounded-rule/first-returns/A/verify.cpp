// independent checker: reads only the table; own geometry on an L x L torus. k=1,b=2
#include <bits/stdc++.h>
using namespace std; typedef array<int,3> A3;
int L=10; const int DX[5]={0,1,-1,0,0},DY[5]={0,0,0,1,-1},OPP[5]={0,2,1,4,3};
unordered_map<long long,vector<short>> T2,T3; long long key(const vector<pair<int,int>>&c,int E){long long k=E+20;for(size_t i=1;i<c.size();i++)k=k*1000+(c[i].first+10)*30+(c[i].second+10);return k;}
int md(int a){return ((a%L)+L)%L;} int w1(int d){d=md(d);return min(d,L-d);} int sg(int d){d=md(d);return d>L/2?d-L:d;}
int dist(int a,int b){return w1(a%L-b%L)+w1(a/L-b/L);}
int mv(int a,int v){return md(a%L+DX[v])+L*md(a/L+DY[v]);}
int B(const A3&x){return -2*((dist(x[0],x[1])==1)+(dist(x[0],x[2])==1)+(dist(x[1],x[2])==1));}
int KE(const A3&v){return (v[0]>0)+(v[1]>0)+(v[2]>0);}
// step at total energy E: returns false if (x,v) is not a state
bool step(const A3&x,const A3&v,int E,A3&o){
  bool l01=dist(x[0],x[1])<=3,l02=dist(x[0],x[2])<=3,l12=dist(x[1],x[2])<=3; int n=l01+l02+l12;
  auto look=[&](vector<int> m,int e)->bool{ int c=m.size(); vector<array<int,3>> q; int r=m[0];
    // unwrap through links
    vector<pair<int,int>> pos(c); vector<bool> d(c,false); d[0]=true; pos[0]={0,0};
    for(int s=0;s<c;s++)for(int i=0;i<c;i++)if(d[i])for(int j=0;j<c;j++)if(!d[j]&&dist(x[m[i]],x[m[j]])<=3){pos[j]={pos[i].first+sg(x[m[j]]%L-x[m[i]]%L),pos[i].second+sg(x[m[j]]/L-x[m[i]]/L)};d[j]=true;}
    for(int i=0;i<c;i++)q.push_back({pos[i].first,pos[i].second,m[i]}); sort(q.begin(),q.end());
    vector<pair<int,int>> z; int code=0; for(auto&u:q){z.push_back({u[0]-q[0][0],u[1]-q[0][1]});code=code*5+v[u[2]];}
    auto&T=c==2?T2:T3; e=min(e,c); auto it=T.find(key(z,e)); if(it==T.end())return false; int w=it->second[code]; if(w<0)return false;
    for(int i=c-1;i>=0;i--){o[q[i][2]]=w%5;w/=5;} return true;};
  if(n==0){o=v;return E>=KE(v);}
  if(n>=2)return look({0,1,2},E);
  int s=l01?2:l02?1:0; o[s]=v[s]; vector<int> m; for(int i=0;i<3;i++)if(i!=s)m.push_back(i);
  return look(m,E-(v[s]>0));}
int main(int c,char**a){ ifstream f(a[1]); string ln; while(getline(f,ln)){ if(ln.empty())continue; stringstream s(ln);int n;s>>n;vector<pair<int,int>> z(n);for(auto&p:z)s>>p.first>>p.second;int E;string i,o;s>>E>>i>>o;
   int ci=0,co=0;for(char h:i)ci=ci*5+h-'0';for(char h:o)co=co*5+h-'0'; auto&t=(n==2?T2:T3)[key(z,E)]; if(t.empty())t.assign(n==2?25:125,-1); t[ci]=co;}
 long st=0,bad[7]={0},lk=0,br=0,fo=0,br0=0,nf=0,bx[4]={0}; set<string> show; long bkin=0; map<int,array<long,3>> byE;
 set<vector<int>> cfg; for(int i=1;i<L*L;i++)for(int j=i+1;j<L*L;j++){ // canonical up to translation
   vector<int> best; int p[3]={0,i,j}; for(int r=0;r<3;r++){vector<int>q;for(int s=0;s<3;s++)q.push_back(md(p[s]%L-p[r]%L)+L*md(p[s]/L-p[r]/L));sort(q.begin(),q.end());if(best.empty()||q<best)best=q;} cfg.insert(best);}
 for(auto&q:cfg){A3 x={q[0],q[1],q[2]}; bool lkd=(dist(x[0],x[1])<=3)||(dist(x[0],x[2])<=3)||(dist(x[1],x[2])<=3);
  for(int E=-4;E<=5;E++){ set<A3> im; for(int m=0;m<125;m++){A3 v={m/25,m/5%5,m%5},o; if(!step(x,v,E,o))continue; st++;
    int h=E-KE(v)-B(x); if(h<0)bad[0]++;
    A3 y,pre; for(int i=0;i<3;i++){y[i]=mv(x[i],o[i]);pre[i]=mv(x[i],OPP[v[i]]);}
    if(y[0]==y[1]||y[0]==y[2]||y[1]==y[2]){bad[1]++;continue;}
    int px=0,py=0;for(int i=0;i<3;i++){px+=DX[v[i]]-DX[o[i]];py+=DY[v[i]]-DY[o[i]];} if(px||py)bad[2]++;
    int h2=E-KE(o)-B(y); if(h2<0)bad[3]++;
    A3 o2; if(!step(y,o,E,o2))bad[4]++;
    if(!im.insert(o).second)bad[5]++;
    A3 ro={OPP[o[0]],OPP[o[1]],OPP[o[2]]},rv; if(!step(x,ro,E,rv)||OPP[rv[0]]!=v[0]||OPP[rv[1]]!=v[1]||OPP[rv[2]]!=v[2])bad[6]++;
    if(lkd)lk++; int d=B(y)-B(x); if(d>0){br++;if(h==0){br0++; if(show.size()<400){ostringstream s;s<<"x=";for(int i=0;i<3;i++)s<<"("<<sg(x[i]%L)<<","<<sg(x[i]/L)<<")";s<<" v="<<v[0]<<v[1]<<v[2]<<" -> "<<o[0]<<o[1]<<o[2]<<" K "<<KE(v)<<"->"<<KE(o)<<" B "<<B(x)<<"->"<<B(y)<<" h 0->"<<h2;show.insert(s.str());}}} if(d<0)fo++; if(o!=v)nf++; if(E==0||1){byE[E][0]++;byE[E][1]+=d>0;byE[E][2]+=d<0;}
  }}}
 printf("%s: configs %zu states %ld (group of 2 or 3 linked: %ld)\n heat<0 before %ld, cell clash %ld, momentum %ld, heat<0 after %ld, image not a state %ld, two-to-one %ld, reversal %ld\n",a[1],cfg.size(),st,lk,bad[0],bad[1],bad[2],bad[3],bad[4],bad[5],bad[6]);
 printf(" bond-breaking %ld (from zero heat %ld), bond-forming %ld, velocity changed %ld\n",br,br0,fo,nf);
 for(auto&e:byE)printf("  E=%d states %ld break %ld form %ld\n",e.first,e.second[0],e.second[1],e.second[2]);
 int cnt=0;for(auto&s:show)if(cnt++<12)puts(s.c_str());
 if(c>2){ L=16; mt19937 r(1); long ret=0,cret=0,runs=0,chg=0,mx=0,changedruns=0,ct=0; while(runs<200){ A3 x,v,o; int p0=r()%256;x[0]=p0; for(int i=1;i<3;i++)x[i]=md(p0%L+(int)(r()%5)-2)+L*md(p0/L+(int)(r()%5)-2); if(x[0]==x[1]||x[0]==x[2]||x[1]==x[2])continue; for(int i=0;i<3;i++)v[i]=r()%5; int E=KE(v)+B(x)+r()%4; if(!step(x,v,E,o))continue; runs++;
   A3 X=x,W=v; long c0=chg; bool ok=true; for(int t=0;t<400;t++){ if(!step(X,W,E,o)){ok=false;break;} A3 Y;for(int i=0;i<3;i++)Y[i]=mv(X[i],o[i]); chg+=B(Y)!=B(X); X=Y;W=o;} changedruns+=chg>c0;
   auto back=[&](A3 X,A3 W){ for(int i=0;i<3;i++){X[i]=mv(X[i],OPP[W[i]]);W[i]=OPP[W[i]];} for(int t=0;t<400;t++){A3 o; if(!step(X,W,E,o))return false; for(int i=0;i<3;i++)X[i]=mv(X[i],o[i]); W=o;} // now at x0-v0
      for(int i=0;i<3;i++)if(X[i]!=mv(x[i],OPP[v[i]])||W[i]!=OPP[v[i]])return false; return true;};
   if(ok&&back(X,W))ret++; A3 W2=W; int i=r()%3; W2[i]=(W2[i]+1+r()%4)%5; if(back(X,W2))cret++; }
  printf("dynamics: runs %ld returned exactly %ld; with one velocity altered %ld; bond changes %ld in %ld runs\n",runs,ret,cret,chg,changedruns);}
}
