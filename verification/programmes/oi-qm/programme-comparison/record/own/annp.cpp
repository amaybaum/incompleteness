#include "tet.hpp"
typedef array<uint16_t,4> Q; // square masks of x=-1,0,1,2
static vector<ul> G(1u<<21);static inline bool ug(u a,u b,u c){size_t k=(size_t)a<<18|b<<9|c;return G[k>>6]>>(k&63)&1;}
static u rf(u m,int t){u r=0;for(int j=0;j<16;j++)if(m>>j&1){int y=j/4,z=j%4;if(t&1)y=3-y;if(t&2)z=3-z;r|=1u<<(4*y+z);}return r;}
struct B{array<Q,16> s;int k;vector<u> p;};
int main(int ac,char**av){init();FILE*f=fopen("use3.bits","rb");size_t rd=fread(G.data(),8,G.size(),f);(void)rd;fclose(f);
 int type=atoi(av[1]);mt19937 g(atoi(av[2])+100*type);double lim=atof(av[3]);vector<u> MR(65536);for(u m=0;m<65536;m++)MR[m]=rf(m,type);
 int ns=SGm.size();vector<array<u,4>> dr(ns);for(int i=0;i<ns;i++){u m=SGm[i],r=MR[m];dr[i]={U[m],V[m],U[r],V[r]};}
 auto t0=clock();auto el=[&]{return (clock()-t0)/(double)CLOCKS_PER_SEC;};long ev=0;map<int,long> hist;int bestAll=0;
 auto eval=[&](u C,u D,u M,int&cu,vector<u>&path,int&K)->double{B b;b.k=0;set<Q> seen;u Mr=MR[M],Dr=MR[D],Cr=MR[C];u fdm=F(D,M),fmm=F(M,Mr),fmd=F(Mr,Dr),fdc=F(Dr,Cr),clean=F(C,D);
   if(!(fdm^clean)||!(fdm^fmm))return -1;for(int j=0;j<16;j++){u x=F(C^(1u<<j),D);if(x==clean)return -1;Q q{(uint16_t)(x^fdm),(uint16_t)(fdm^fmm),(uint16_t)(fmm^fmd),(uint16_t)(fmd^fdc)};if(seen.insert(q).second)b.s[b.k++]=q;}K=b.k;
   ev++;double best=0;cu=0;vector<B> cur{b};const int W=5;
   for(int t=1;t<=5;t++){vector<tuple<int,ul,int,int>> top;for(size_t w=0;w<cur.size();w++){B&c=cur[w];u e0[16],e3[16],a01[16],a12[16],a23[16];for(int j=0;j<c.k;j++){auto&q=c.s[j];e0[j]=E[q[0]];e3[j]=E[q[3]];a01[j]=F(e0[j],E[q[1]]);a12[j]=F(E[q[1]],E[q[2]]);a23[j]=F(E[q[2]],e3[j]);}
     int stp=t==1?1:3;for(int i=t==1?0:g()%3;i<ns;i+=stp){auto&d=dr[i];int sc=0,ok=0;ul h=1469598103934665603ull;bool dead=false;for(int j=0;j<c.k;j++){u l=(d[0]&V[e0[j]])|(d[1]&U[e0[j]]),r=(d[2]&V[e3[j]])|(d[3]&U[e3[j]]);u n0=l^a01[j],n3=a23[j]^r,n1=a01[j]^a12[j],n2=a12[j]^a23[j];if(!n3||!n1||!n2){dead=true;break;}bool us=ug(n1,n2,n3);bool ct=!n0;ok+=us&&ct;sc+=(us&&ct?6:0)+(us?2:0)+(ct?1:0);h=(h^n0)*1099511628211ull;h=(h^n3)*1099511628211ull;}
       if(dead)continue;double v=(double)sc/c.k;if(v>best){best=v;path=c.p;path.push_back(SGm[i]);}cu=max(cu,ok*100/c.k);
       if(ok==c.k){path=c.p;path.push_back(SGm[i]);cu=100;return 100;}
       if(top.size()<(size_t)W*3||sc>get<0>(top.back())){bool dup=false;for(auto&x:top)if(get<1>(x)==(h^w*0))dup=true;if(!dup){top.emplace_back(sc,h,w,i);sort(top.begin(),top.end(),[](auto&a,auto&b){return get<0>(a)>get<0>(b);});if(top.size()>(size_t)W*3)top.pop_back();}}}}
     vector<B> nx;for(size_t z=0;z<top.size()&&nx.size()<(size_t)W;z++){B&c=cur[get<2>(top[z])];auto&d=dr[get<3>(top[z])];B n;n.k=c.k;n.p=c.p;n.p.push_back(SGm[get<3>(top[z])]);for(int j=0;j<c.k;j++){auto&q=c.s[j];u e0=E[q[0]],e3=E[q[3]],l=(d[0]&V[e0])|(d[1]&U[e0]),r=(d[2]&V[e3])|(d[3]&U[e3]),a=F(e0,E[q[1]]),b2=F(E[q[1]],E[q[2]]),c3=F(E[q[2]],e3);n.s[j]={(uint16_t)(l^a),(uint16_t)(a^b2),(uint16_t)(b2^c3),(uint16_t)(c3^r)};}nx.push_back(n);}
     cur.swap(nx);if(cur.empty())break;}
   return best;};
 while(el()<lim){u C=(g()%4)?0x9669:0x6996,D=0,M=0;double v=-1;int cu=0,K=0;vector<u> p;for(int z=0;z<200000&&v<0;z++){D=g()%3?0x6ff6:g()&65535;if(g()%2)D|=g()&65535;M=g()&65535;v=eval(C,D,M,cu,p,K);}
  if(v<0)continue;double T=0.6;int stale=0;int bc=cu;while(el()<lim&&stale<260){u D2=D,M2=M,C2=C;int k=1+g()%3;while(k--){int w=g()%8;if(w<5)M2^=1u<<(g()%16);else if(w<7)D2^=1u<<(g()%16);else C2^=1u<<(g()%16);}int c2,K2;vector<u> p2;double v2=eval(C2,D2,M2,c2,p2,K2);if(v2<0){stale+=(g()%20==0);continue;}
    if(v2>=100){printf("FOUND type %d C %04X D %04X M %04X marks %d drives",type,C2,D2,M2,K2);for(u d:p2)printf(" %04X",d);puts("");fflush(stdout);hist[100]++;stale=999;break;}
    if(v2>v||exp((v2-v)/T)>(g()%10000)/10000.0){if(v2>v)stale=0;C=C2;D=D2;M=M2;v=v2;cu=c2;}else stale++;bc=max(bc,c2);T=max(0.05,T*0.99);}
  if(bc>=60){vector<u> pp;int c3,K3;eval(C,D,M,c3,pp,K3);if(c3>=60){printf("BEST %d%% type %d C %04X D %04X M %04X drives",c3,type,C,D,M);for(u d:pp)printf(" %04X",d);puts("");}}hist[bc/10*10]++;bestAll=max(bestAll,bc);}
 printf("type %d evaluations %ld best share of damage marks with cut and usable half %d%% ; runs by best:",type,ev,bestAll);for(auto&h:hist)printf(" %d%%:%ld",h.first,h.second);puts("");}
