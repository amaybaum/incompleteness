// Is there a balanced colouring, z-periodic with period PZ, containing a straight signal line (axis 0, four sides 1), in which no tested
// single or pair makes a growing set of wrong cells?  Lazy search with cadical; three-valued runs, so each learned clause holds for every
// completion. Growing = certain wrong cells at tick T at least G. usage: cegar2 PZ R T G TM DM seed maxsec tag
#include <bits/stdc++.h>
using namespace std; int PZ,R,T,G,TM,DM;
const char*CAD="cadical";
#ifndef WXX
#define WXX 48
#endif
const int WX=WXX,OX=WX/2; int WZ,OZ; typedef signed char sc;
inline int id(int x,int y,int z){return ((x+OX)*WX+y+OX)*WZ+z+OZ;} int DN[6];
vector<sc> tab,D; vector<int> st; int stc=0; vector<sc> s; // s[(x+OX)*WX+(y+OX)][z mod PZ] flattened
inline int pm(int z){z%=PZ;return z<0?z+PZ:z;}
vector<int> sid; // background index per cell
void mktab(){ tab.assign(531441,0); int p3[13];p3[0]=1;for(int i=1;i<13;i++)p3[i]=3*p3[i-1];
  for(int a=0;a<729;a++)for(int b=0;b<729;b++){int A[6],B[6];for(int i=0;i<6;i++){A[i]=a/p3[i]%3;B[i]=b/p3[i]%3;} bool c0=false,c1=false;
    for(int m=0;m<64;m++){bool ok=true;for(int i=0;i<6;i++)if(A[i]!=2&&A[i]!=(m>>i&1))ok=false;int q=__builtin_popcount(m);if(!ok||q<2||q>4)continue;
      for(int d=0;d<64;d++){bool ok2=true;for(int i=0;i<6;i++)if(B[i]!=2&&B[i]!=(d>>i&1)){ok2=false;break;}if(!ok2)continue;int u=__builtin_popcount(m^d);(u<2||u>4?c1:c0)=true;} }
    tab[a*729+b]=c1?(c0?2:1):0;}}
struct Ex{int x0,y0,z0,t2,x,y,z;}; vector<int> rd; int lastc; vector<int> hist;
bool run(const Ex&e,bool rec,int TT,int GG){ static vector<int> act,cand;for(int i:act)D[i]=0;act.clear();if(rec)rd.clear();hist.clear();
  int o=id(e.x0,e.y0,e.z0);D[o]=1;act.push_back(o);if(!e.t2&&(e.x||e.y||e.z)){int j=id(e.x0+e.x,e.y0+e.y,e.z0+e.z);D[j]=1;act.push_back(j);}int p0=(e.x0+e.y0+e.z0)&1; auto par=[](int i){return ((i/WZ/WX)+(i/WZ%WX)+(i%WZ)+2*OX+OZ)&1;}; lastc=1;
  for(int t=1;t<=TT;t++){int p=(p0+t)&1;stc++;cand.clear();for(int i:act)if(D[i]){if(par(i)==p){if(st[i]!=stc){st[i]=stc;cand.push_back(i);}}else for(int d:DN){int j=i+d;if(st[j]!=stc){st[j]=stc;cand.push_back(j);}}}
    static vector<pair<int,sc>> up;up.clear();for(int j:cand){int a=0,b=0;bool any=false;for(int k=5;k>=0;k--){int n=j+DN[k];a=a*3+s[sid[n]];b=b*3+D[n];if(D[n])any=true;}if(!any)continue;if(rec)for(int d:DN)rd.push_back(sid[j+d]);
      sc f=tab[a*729+b];if(!f)continue;sc q=D[j];up.push_back({j,(sc)((f==2||q==2)?2:(q^f))});}
    for(auto&u:up){if(!D[u.first])act.push_back(u.first);D[u.first]=u.second;}
    if(e.t2==t){int j=id(e.x0+e.x,e.y0+e.y,e.z0+e.z);if(D[j]!=2){if(!D[j])act.push_back(j);D[j]^=1;}}
    stc++;size_t m=0;int c=0;for(int i:act)if(D[i]&&st[i]!=stc){st[i]=stc;act[m++]=i;c+=D[i]==1;int x=i/WZ/WX,y=i/WZ%WX;if(x<3||y<3||x>WX-4||y>WX-4)return lastc=c,(c>=GG);}act.resize(m);lastc=c;hist.push_back(c);if(m>800)return c>=GG;}
  return lastc>=GG;}
int main(int ac,char**av){ // cegar3 PZ LX LY SH T G TM DM seed maxsec tag [noline] : torus (LX,0,0),(SH,LY,0),(0,0,PZ); PZ may be odd only if 1
 PZ=atoi(av[1]);int LX=atoi(av[2]),LY=atoi(av[3]),SH=atoi(av[4]);T=atoi(av[5]);G=atoi(av[6]);TM=atoi(av[7]);DM=atoi(av[8]);mt19937 rng(atoi(av[9]));double tl=atof(av[10]);string tag=av[11];
 OZ=getenv("OZ")?atoi(getenv("OZ")):300;WZ=2*OZ;DN[0]=WX*WZ;DN[1]=-DN[0];DN[2]=WZ;DN[3]=-WZ;DN[4]=1;DN[5]=-1;mktab();size_t NN=(size_t)WX*WX*WZ;D.assign(NN,0);st.assign(NN,0);sid.assign(NN,0);
 auto fd=[](int a,int b){int r=a/b;return a%b<0?r-1:r;};bool patch=getenv("PATCH");int PK=getenv("PK")?atoi(getenv("PK")):25;int RR=getenv("RR")?atoi(getenv("RR")):99;auto c2=[&](int x,int y){if(patch){x+=LX/2;y+=LY/2;if(x<0||y<0||x>=LX||y>=LY)return LX*LY;return x*LY+y;}int k=fd(y,LY);y-=k*LY;x-=k*SH;x-=LX*fd(x,LX);return x*LY+y;};int V=LX*LY*PZ;auto bi=[&](int x,int y,int z){return c2(x,y)*PZ+pm(z);};
 for(int x=0;x<WX;x++)for(int y=0;y<WX;y++)for(int z=0;z<WZ;z++)sid[(x*WX+y)*WZ+z]=bi(x-OX,y-OX,z-OZ);
 s.assign(V+PZ,2);const int N[6][3]={{1,0,0},{-1,0,0},{0,1,0},{0,-1,0},{0,0,1},{0,0,-1}};vector<vector<int>> cl;
 for(int x=0;x<LX;x++)for(int y=0;y<LY;y++)for(int z=0;z<PZ;z++)for(int k=0;k<6;k++)for(int sg:{1,-1}){set<int> c;int X0=patch?x-LX/2:x,Y0=patch?y-LY/2:y;int out=0;for(int j=0;j<6;j++)if(j!=k){int b=bi(X0+N[j][0],Y0+N[j][1],z+N[j][2]);if(b>=V)out=1;c.insert(sg*(b+1));}if(!out)cl.push_back(vector<int>(c.begin(),c.end()));}
 if(getenv("STAIR")){set<int> on;int m=max(LX,LY)+2;for(int k=-m;k<=m;k++){on.insert(bi(k,k,0));on.insert(bi(k+1,k,0));}for(int i:on)if(i<V){cl.push_back({-(i+1)});}for(int k=-m;k<=m;k++)for(int h=0;h<2;h++)for(auto&d:N){int b=bi(k+h+d[0],k+d[1],d[2]);if(b<V&&!on.count(b))cl.push_back({b+1});}}
 else if(ac<=12)for(int z=0;z<PZ;z++){cl.push_back({-(bi(0,0,z)+1)});for(int k=0;k<4;k++)cl.push_back({bi(N[k][0],N[k][1],z)+1});}
 vector<Ex> ex;for(int x0=0;x0<LX;x0++)for(int y0=0;y0<LY;y0++)for(int z0=0;z0<PZ;z0++){ex.push_back({x0,y0,z0,0,0,0,0});for(int t=0;t<=TM;t++)for(int x=-DM;x<=DM;x++)for(int y=-DM;y<=DM;y++)for(int z=-DM;z<=DM;z++)if(abs(x)+abs(y)+abs(z)<=DM&&((x+y+z+t)&1)==0&&(t||x||y||z))ex.push_back({x0,y0,z0,t,x,y,z});}
 for(auto&e:ex){if(patch){e.x0-=LX/2;e.y0-=LY/2;}else{if(e.x0>LX/2)e.x0-=LX;if(e.y0>LY/2)e.y0-=LY;}} if(patch){vector<Ex> q;for(auto&e:ex)if(max(abs(e.x0),abs(e.y0))<=RR)q.push_back(e);ex=q;}
 auto now=[]{return chrono::duration<double>(chrono::steady_clock::now().time_since_epoch()).count();};double T0=now();set<vector<int>> seen;string dir="./",fn=dir+"tmp_"+tag+".cnf";int it=0,ng=0;FILE*lg=getenv("LG")?fopen((dir+"ng_"+tag+".txt").c_str(),"w"):0;
 while(now()-T0<tl){it++;FILE*f=fopen(fn.c_str(),"w");fprintf(f,"p cnf %d %zu\n",V,cl.size());for(auto&c:cl){for(int l:c)fprintf(f,"%d ",l);fputs("0\n",f);}fclose(f);
  char cmd[600];snprintf(cmd,600,"%s -q -t 100 --seed=%d %s",CAD,(int)(rng()%100000),fn.c_str());FILE*p=popen(cmd,"r");char buf[8192];string res;fill(s.begin(),s.end(),2);
  while(fgets(buf,8192,p)){if(buf[0]=='s')res=buf;if(buf[0]=='v'){char*q=buf+1;int l,n;while(sscanf(q,"%d%n",&l,&n)==1){q+=n;if(l)s[abs(l)-1]=l>0;}}}pclose(p);
  if(res.find("UNSAT")!=string::npos){printf("UNSAT: torus %d %d sh %d PZ %d; rounds %d learned %d clauses %zu %.0fs\n",LX,LY,SH,PZ,it,ng,cl.size(),now()-T0);return 0;}
  if(res.find("SATIS")==string::npos){printf("solver undecided %d %d\n",LX,LY);return 0;}
  vector<sc> full=s;shuffle(ex.begin(),ex.end(),rng);stable_sort(ex.begin(),ex.end(),[](const Ex&a,const Ex&b){auto k=[](const Ex&e){return (e.t2||e.x||e.y||e.z)*2+(e.x0||e.y0);};return k(a)<k(b);});int got=0;double ts=now();vector<tuple<int,Ex,vector<int>>> batch;
  for(auto&e:ex){if(got>=PK||(got&&now()-ts>3))break;s=full;if(!run(e,false,T,G))continue;run(e,true,T,G);vector<int> r=rd;sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());vector<int> kp=r;
   {fill(s.begin(),s.end(),2);for(int i:r)s[i]=full[i];vector<int> o;for(int i:r)if(full[i]!=2)o.push_back(i);shuffle(o.begin(),o.end(),rng);if(run(e,false,T,G)){kp.clear();for(int i:o){sc v=s[i];s[i]=2;if(!run(e,false,T,G)){s[i]=v;kp.push_back(i);}}}}
   batch.push_back({(int)kp.size(),e,kp});got++;}
  size_t mn=1e9;for(auto&b:batch)mn=min(mn,(size_t)get<0>(b));sort(batch.begin(),batch.end(),[](auto&a,auto&b){return get<0>(a)<get<0>(b);});int used=0;
  for(auto&bb:batch){if(get<0>(bb)>mn+3||used>=PK/2)break;used++;Ex e=get<1>(bb);vector<int> kp=get<2>(bb);ng++;if(lg){fprintf(lg,"%zu : first=(%d,%d,%d) t2=%d u=(%d,%d,%d) :",kp.size(),e.x0,e.y0,e.z0,e.t2,e.x,e.y,e.z);for(int i:kp)fprintf(lg," (%d,%d,%d)=%d",i/PZ/LY-(patch?LX/2:0),i/PZ%LY-(patch?LY/2:0),i%PZ,full[i]);fputs("\n",lg);fflush(lg);}for(int g=0;g<16;g++){if((g&4)&&(LX!=LY||SH))continue;if((g&3)&&(g&3)!=3&&SH)continue;for(int dz=0;dz<PZ;dz++)for(int cx=patch?-LX:0;cx<LX;cx++)for(int cy=patch?-LY:0;cy<LY;cy++)for(int fl=0;fl<(PZ%2?2:4);fl++){vector<int> c;bool okc=true;
     for(int i:kp){int z=i%PZ,xy=i/PZ,x=xy/LY,y=xy%LY,v=full[i];if(patch){x-=LX/2;y-=LY/2;}if(g&1)x=-x;if(g&2)y=-y;if(g&4)swap(x,y);if(g&8)z=-z;x+=cx;y+=cy;z+=dz;int b=bi(x,y,z);if(b>=V){okc=false;break;}if(PZ%2)v^=fl;else v^=((x+y+pm(z))&1)?(fl&1):(fl>>1&1);c.push_back(v?-(b+1):b+1);}
     if(!okc)continue;sort(c.begin(),c.end());c.erase(unique(c.begin(),c.end()),c.end());if(seen.insert(c).second)cl.push_back(c);}}}
  if(getenv("VB")&&it%20==1){printf("round %d learned %d clauses %zu %.0fs\n",it,ng,cl.size(),now()-T0);fflush(stdout);}
  if(!got){s=full;printf("CANDIDATE torus %d %d sh %d PZ %d (all %zu tests pass; rounds %d, %.0fs)\n",LX,LY,SH,PZ,ex.size(),it,now()-T0);for(int z=0;z<PZ;z++){for(int x=0;x<LX;x++){for(int y=0;y<LY;y++)printf("%d",s[patch?(x*LY+y)*PZ+z:bi(x,y,z)]);puts("");}puts("");}return 0;}}
 printf("time out torus %d %d sh %d PZ %d rounds %d learned %d clauses %zu\n",LX,LY,SH,PZ,it,ng,cl.size());}
