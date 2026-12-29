// own check: args L r s variant cross maxsweeps seed ; own layout: faces f[plane][site], 64 copies per word
#include <bits/stdc++.h>
typedef unsigned long long W; using namespace std; int L,V; vector<W> f[6]; int up[4][5000],dn[4][5000]; mt19937_64 R; int id[4][4]; int pm[6]={0,0,0,1,1,2},pn[6]={1,2,3,2,3,3};
template<class F> void noise(double p,F g){ if(p<=0)return; double lg=log1p(-p); uniform_real_distribution<double>U(0,1); double k=-1; for(;;){k+=1+floor(log(1-U(R))/lg); if(k>=V*64.0)break; long i=k; g(i>>6,1ull<<(i&63));} }
void all(double p){ for(int a=0;a<6;a++) noise(p,[&](int x,W w){f[a][x]^=w;}); }
W edge(int k,int x){ W t=0; for(int r=0;r<4;r++) if(r!=k){ auto&g=f[id[k][r]]; t^=g[x]^g[dn[r][x]]; } return t; }
void faces(int a,int b,int c,int x,int var,W**z){ // six faces of the cube a,b,c with low corner x
  W*y[6]={&f[id[a][b]][x],&f[id[a][c]][x],&f[id[b][c]][x],&f[id[a][b]][up[c][x]],&f[id[a][c]][up[b][x]],&f[id[b][c]][up[a][x]]};
  int o[3][6]={{0,1,2,3,4,5},{0,3,1,4,2,5},{4,0,5,3,2,1}}; for(int i=0;i<6;i++)z[i]=y[o[var%3][i]]; }
void sweep(double r,double s,int var){ static vector<W> A,B; A.resize(V);B.resize(V);
 for(int q=0;q<6;q++){ int m=pm[q],n=pn[q],o[2],c=0; for(int k=0;k<4;k++)if(k!=m&&k!=n)o[c++]=k;
  if(r>0)all(6*r); for(int x=0;x<V;x++)A[x]=edge(m,x);
  if(r>0){ all(5*r); for(int u=0;u<2;u++)for(int j=1;j<=5;j++)noise(r,[&](int x,W w){ int k=o[u]; int c0=var>=3?dn[k][x]:x; W*z[6]; faces(m,n,k,c0,var,z); for(int i=j;i<6;i++)*z[i]^=w; }); }
  for(int x=0;x<V;x++)B[x]=edge(n,x); if(r>0)all(5*r);
  noise(6*r+s,[&](int x,W w){A[x]^=w;}); noise(6*r+s,[&](int x,W w){B[x]^=w;});
  for(int x=0;x<V;x++)f[q][x]^=A[x]&B[x]; noise(2*r,[&](int x,W w){f[q][x]^=w;}); } }
W lost(){ vector<W> K[6]; for(int a=0;a<6;a++)K[a]=f[a]; for(int i=0;i<4*L;i++)sweep(0,0,0); W bad=0; for(int k=0;k<4;k++)for(int x=0;x<V;x++)bad|=edge(k,x);
 int P[4]={1,L,L*L,L*L*L}; for(int a=0;a<6;a++){W t=0;for(int x=0;x<V;x++)if((x/P[pm[a]])%L==0&&(x/P[pn[a]])%L==0)t^=f[a][x];bad|=t;f[a]=K[a];} return bad; }
int main(int c,char**v){ L=atoi(v[1]);double r=atof(v[2]),s=atof(v[3]);int var=atoi(v[4]);double cr=atof(v[5]);long mx=atol(v[6]);R.seed(atoi(v[7]));V=L*L*L*L;int P[4]={1,L,L*L,L*L*L};
 for(int a=0;a<6;a++){id[pm[a]][pn[a]]=id[pn[a]][pm[a]]=a;f[a].assign(V,0);} for(int k=0;k<4;k++)for(int x=0;x<V;x++){int q=(x/P[k])%L;up[k][x]=x+((q+1)%L-q)*P[k];dn[k][x]=x+((q+L-1)%L-q)*P[k];}
 bool ok=1; for(int var=0;var<3;var++){ W*z[6];faces(0,2,3,7,var,z);set<W*>S(z,z+6);ok&=S.size()==6;for(auto p:z)*p^=~0ull;for(int k=0;k<4;k++)for(int x=0;x<V;x++)ok&=edge(k,x)==0;for(auto p:z)*p^=~0ull;}
 for(int j=1;j<6;j++){W*z[6];faces(0,1,3,9,var,z);for(int i=j;i<6;i++)*z[i]^=~0ull;sweep(0,0,0);sweep(0,0,0);sweep(0,0,0);for(int k=0;k<4;k++)for(int x=0;x<V;x++)ok&=edge(k,x)==0;ok&=lost()==0;for(int a=0;a<6;a++)f[a].assign(V,0);}
 for(int x=0;x<V;x++)if((x/P[1])%L==1&&(x/P[3])%L==2)f[id[0][2]][x]=~0ull;ok&=lost()==~0ull;for(int a=0;a<6;a++)f[a].assign(V,0);
 // a straight strip of width 1 (two straight loops): stuck?
 for(int i=0;i<L;i++)f[0][i*P[0]]=~0ull; bool stuck=lost()!=0;for(int a=0;a<6;a++)f[a].assign(V,0);
 double S=s+cr*r*L; long loss=0,t=0;while(t<mx&&loss<300){for(int i=0;i<10;i++)sweep(r,S,var);t+=10;W l=lost();loss+=__builtin_popcountll(l);for(auto&g:f)for(auto&y:g)y&=~l;}
 printf("L=%d r=%g extra sign noise %g variant %d: life %.0f sweeps (%ld losses in %ld); geometry %s; strip of %d faces stuck without noise: %s\n",L,r,S,var,64.*t/max(loss,1L),loss,64*t,ok?"ok":"FAILED",L,stuck?"yes":"no");}
