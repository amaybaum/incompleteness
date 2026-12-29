#include <bits/stdc++.h>
using namespace std; typedef vector<int> V; typedef vector<float> F;
mt19937 g(1);
V store(string k,int N,int seed){int S=1<<N;V P(S);auto b=[&](int s,int i,int n){return (s>>((i%n+n)%n))&1;};
 if(k=="RAND"){iota(P.begin(),P.end(),0);mt19937 h(seed);shuffle(P.begin(),P.end(),h);return P;}
 for(int s=0;s<S;s++){ if(k=="LIN"){int w=(s&1)^b(s,1,N)^b(s,3,N)^b(s,N-2,N);P[s]=(s>>1)|(w<<(N-1));}
  if(k=="CA2"){int n=N/2,a=s&((1<<n)-1),c=s>>n,f=0;for(int i=0;i<n;i++)f|=(b(c,i-1,n)^(b(c,i,n)|b(c,i+1,n)))<<i;P[s]=c|((a^f)<<n);}}
 return P;}
// joint index: s + (o<<N); local index l = w + 2*o
struct Prob{int N,k;V P;bool kick;vector<V> acts;};
void kickacts(vector<V>&A){ // o = c + 2x + 4p
 vector<array<int,4>> loc; // maps on (x,p) as table of 4
 for(int m=0;m<16;m++){int a=m&1,b=m>>1&1,c=m>>2&1,d=m>>3&1;if(((a*d)^(b*c))!=1)continue;for(int sh=0;sh<4;sh++){array<int,4>t;for(int v=0;v<4;v++){int x=v&1,p=v>>1;t[v]=(((a*x)^(b*p))|(((c*x)^(d*p))<<1))^sh;}loc.push_back(t);}}
 set<V> S;for(auto&t0:loc)for(auto&t1:loc)for(int fl=0;fl<2;fl++)for(int con=0;con<2;con++){V a(16);for(int l=0;l<16;l++){int w=l&1,c=l>>1&1,v=l>>2;v=(c?t1:t0)[v];c^=fl;int x=v&1,p=v>>1;if(con){c^=x;swap(p,w);}a[l]=w|c<<1|x<<2|p<<3;}S.insert(a);}
 A.assign(S.begin(),S.end());}
float best(Prob&R,int T,int starts,vector<V>&keep){int N=R.N,S=1<<N,O=1<<R.k,L=2*O;float top=0;
 F init(S*O,0.f);if(R.kick)for(int s=0;s<S;s++)for(int p=0;p<2;p++)init[s+((4*p)<<N)]=.5f/S;else for(int s=0;s<S;s++)init[s]=1.f/S;
 F fin(S*O,0.f);for(int s=0;s<S;s++)for(int o=0;o<O;o++){int w=s&1;fin[s+(o<<N)]=R.kick?((o>>1&1)==0&&(o&1)==w):((o&1)==w);}
 vector<F> B(T+1,F(S*O)),A(T+1,F(S*O));
 for(int st=0;st<starts;st++){vector<V> a(T,V(L));bool warm=st==0&&!keep.empty();
  for(int t=0;t<T;t++){if(warm&&t>=T-(int)keep.size()){a[t]=keep[t-(T-keep.size())];continue;}
   if(warm){iota(a[t].begin(),a[t].end(),0);continue;}
   if(R.kick)a[t]=R.acts[g()%R.acts.size()];else{iota(a[t].begin(),a[t].end(),0);shuffle(a[t].begin(),a[t].end(),g);}}
  auto fw=[&](int t){auto&X=A[t];auto&Y=A[t+1];for(int s=0;s<S;s++)for(int o=0;o<O;o++){int l=a[t][(s&1)|o<<1];Y[R.P[(s&~1)|(l&1)]+((l>>1)<<N)]=X[s+(o<<N)];}};
  auto bw=[&](int t){auto&X=B[t+1];auto&Y=B[t];for(int s=0;s<S;s++)for(int o=0;o<O;o++){int l=a[t][(s&1)|o<<1];Y[s+(o<<N)]=X[R.P[(s&~1)|(l&1)]+((l>>1)<<N)];}};
  auto opt=[&](int t){vector<double> M(L*L,0.);auto&X=A[t];auto&Y=B[t+1];
   for(int s=0;s<S;s+=2){float in[16],ou[16];for(int l=0;l<L;l++){in[l]=X[(s|(l&1))+((l>>1)<<N)];ou[l]=Y[R.P[s|(l&1)]+((l>>1)<<N)];}for(int i=0;i<L;i++)if(in[i])for(int j=0;j<L;j++)M[i*L+j]+=in[i]*ou[j];}
   if(R.kick){double bb=-1;for(auto&c:R.acts){double v=0;for(int i=0;i<L;i++)v+=M[i*L+c[i]];if(v>bb+1e-9){bb=v;a[t]=c;}}return bb;}
   if(L==4){V c={0,1,2,3},q=a[t];double bb=0;for(int i=0;i<4;i++)bb+=M[i*4+q[i]];do{double v=0;for(int i=0;i<4;i++)v+=M[i*4+c[i]];if(v>bb+1e-9){bb=v;q=c;}}while(next_permutation(c.begin(),c.end()));a[t]=q;return bb;}
   vector<double> d(1<<L,-1);V from(1<<L);d[0]=0;for(int m=0;m+1<(1<<L);m++)if(d[m]>=0){int i=__builtin_popcount(m);for(int j=0;j<L;j++)if(!(m>>j&1)){double v=d[m]+M[i*L+j];if(v>d[m|1<<j]){d[m|1<<j]=v;from[m|1<<j]=j;}}}
   for(int m=(1<<L)-1,i=L-1;i>=0;i--){a[t][i]=from[m];m^=1<<from[m];}return d[(1<<L)-1];};
  A[0]=init;B[T]=fin;double last=0,v=0;for(int t=T-1;t>=0;t--)bw(t);
  for(int sw=0;sw<12;sw++){for(int t=0;t<T;t++){v=opt(t);fw(t);}for(int t=T-1;t>=0;t--){v=opt(t);bw(t);}if(v<last+1e-5)break;last=v;}
  if(2*v-1>top){top=2*v-1;keep=a;}
 }return top;}
int main(int c,char**v){int argc_=c;string mode=v[1];
 if(mode=="exact"){ // G1, all plans, sets as bit strings, N<=6; last contact solved in closed form
  int N=atoi(v[3]),D=atoi(v[4]);V P=store(v[2],N,atoi(v[5]));int S=1<<N;typedef bitset<128> Bs;typedef hash<Bs> HH;unordered_set<Bs,HH> cur(16);Bs b0;for(int s=0;s<S;s++)b0[s]=1;cur.insert(b0);
  vector<V> ac;V p={0,1,2,3};do{ac.push_back(p);}while(next_permutation(p.begin(),p.end()));
  printf("exact %s N%d seed %s:",v[2],N,v[5]);
  for(int t=0;t<=D;t++){int bs=0;for(auto&b:cur){int n[2][2]={};for(int s=0;s<S;s++)for(int o=0;o<2;o++)n[o][s&1]+=b[s+o*S];bs=max(bs,max(n[0][0],n[0][1])+max(n[1][0],n[1][1]));}
   printf(" T%d %.3f(%zu)",t,2.*bs/S-1,cur.size());fflush(stdout);if(t==D||cur.size()>700000)break;
   unordered_set<Bs,HH> nx(16);for(auto&b:cur)for(auto&q:ac){Bs n;for(int s=0;s<S;s++)for(int o=0;o<2;o++)if(b[s+o*S]){int l=q[(s&1)|o<<1];n[P[(s&~1)|(l&1)]+(l>>1)*S]=1;}Bs m=(n>>S)|(n<<S);if(S<64){Bs k;for(int i=0;i<2*S;i++)k[i]=m[i];m=k;}
     {const unsigned long long*x=(const unsigned long long*)&m,*y=(const unsigned long long*)&n;if(x[0]<y[0]||(x[0]==y[0]&&x[1]<y[1]))n=m;}nx.insert(n);}cur.swap(nx);}
  puts("");return 0;}
 Prob R;R.N=atoi(v[3]);R.kick=mode=="K";R.k=mode=="K"?3:mode=="G2"?2:1;R.P=store(v[2],R.N,atoi(v[4]));if(R.kick)kickacts(R.acts);
 int starts=atoi(v[5]);double lim=atof(v[6]);printf("%s %s N%d seed %s:",v[1],v[2],R.N,v[4]);vector<V> keep;
 if(argc_>7){int cap=atoi(v[7]);int S=1<<R.N;V x(S);iota(x.begin(),x.end(),0);double rec=0,top=0,l4=0,l2=0;auto t0=clock();int L=2<<R.k;
  for(int T=1;T<=cap;T++){int eq=0;for(int s=0;s<S;s++){x[s]=R.P[x[s]];eq+=((x[s]^s)&1)==0;}double c=fabs(2.*eq/S-1);
   if(c<rec*0.8||c<0.05)continue;rec=max(rec,c);vector<V> a(T,V(L));for(auto&q:a)iota(q.begin(),q.end(),0);swap(a[0][1],a[0][3]);if(2*eq<S)swap(a[0][0],a[0][2]),swap(a[0][1],a[0][3]);
   float b=best(R,T,1,a);if(b>top+.004){top=b;printf(" %d:%.2f(wait %.2f)",T,b,c);fflush(stdout);}if(!l4&&b>=.25-1e-4)l4=T;if(!l2&&b>=.5-1e-4){l2=T;break;}if((clock()-t0)/1e6>lim){printf(" stopped at %d",T);break;}}
  printf(" | from wait: life(1/4) %g life(1/2) %g\n",l4,l2);return 0;}
 double l4=0,l2=0;auto t0=clock();
 for(int T=1;T<=2000;T=max(T+1,int(T*1.13))){float a=best(R,T,starts,keep);printf(" %d:%.2f",T,a);fflush(stdout);if(!l4&&a>=.25-1e-4)l4=T;if(!l2&&a>=.5-1e-4){l2=T;break;}if((clock()-t0)/1e6>lim)break;}
 printf(" | life(1/4) %g life(1/2) %g\n",l4,l2);}
