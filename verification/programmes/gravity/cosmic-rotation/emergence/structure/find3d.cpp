// Find exact periodic integer solutions of the rounded rule on a P^3 torus by annealing.
// class s: static          |S X-6X|<=1
// class 4: X,Y,-X,-Y       |S X|<=1, |S Y|<=1   (independent slices)
// class 6: X,Y,Y-X,...     |S Z-3Z|<=1 for Z=X,Y,Y-X
// class 3: X,Y,-X-Y        |S Z+3Z|<=1 for Z=X,Y,X+Y
// residue balance is a target too (weight w on squared deviation of counts)
#include <cstdio>
#include <cstdlib>
#include <cmath>
#include <vector>
#include <random>
using namespace std;
int P;int id(int x,int y,int z){return(((x+P)%P)*P+(y+P)%P)*P+(z+P)%P;}
int main(int n,char**v){char cl=v[1][0];P=atoi(v[2]);int m=atoi(v[3]);int seed=atoi(v[4]);double w=atof(v[5]);int sweeps=atoi(v[6]);
 int V=P*P*P;mt19937_64 g(seed);uniform_real_distribution<double>u(0,1);
 int k=cl=='s'?-6:cl=='4'?0:cl=='6'?-3:3;int nz=cl=='s'?1:cl=='4'?2:3;
 vector<vector<int>>X(2,vector<int>(V)),L(3,vector<int>(V));vector<vector<int>>nb(V);
 for(int x=0;x<P;x++)for(int y=0;y<P;y++)for(int z=0;z<P;z++)nb[id(x,y,z)]={id(x+1,y,z),id(x-1,y,z),id(x,y+1,z),id(x,y-1,z),id(x,y,z+1),id(x,y,z-1)};
 for(auto&a:X)for(auto&t:a)t=(int)(g()%(2*m+1))-m;
 auto coef=[&](int c,int s){return c<2?(c==s?1:0):(cl=='6'?(s?1:-1):1);};
 for(int c=0;c<nz;c++)for(int i=0;i<V;i++){long s=0;for(int e=0;e<2;e++){int q=coef(c,e);if(q){s+=q*k*X[e][i];for(int j:nb[i])s+=q*X[e][j];}}L[c][i]=s;}
 long cnt[3][3]={};auto en=[&](int l){int a=abs(l);return a>1?(double)(a-1)*(a-1):0.;};double E=0;
 auto rs=[&](int l){return((l%3)+3)%3;};
 for(int c=0;c<nz;c++)for(int l:L[c]){E+=en(l);cnt[c][rs(l)]++;}
 auto bal=[&](){double b=0;for(int c=0;c<nz;c++)for(int r=0;r<3;r++)b+=pow(cnt[c][r]-V/3.,2);return w*b/V;};
 int ns=cl=='s'?1:2;double Tm;
 for(int sw=0;sw<sweeps&&E>0;sw++){Tm=1.5*pow(0.02,(double)sw/sweeps);
  for(int r=0;r<V*ns;r++){int e=g()%ns,i=g()%V,d=g()%2?1:-1;if(abs(X[e][i]+d)>m)continue;double b0=bal(),dE=0;
   for(int c=0;c<nz;c++){int q=coef(c,e)*d;if(!q)continue;auto f=[&](int j,int dl){int&l=L[c][j];dE-=en(l);cnt[c][rs(l)]--;l+=dl;dE+=en(l);cnt[c][rs(l)]++;};f(i,k*q);for(int j:nb[i])f(j,q);}
   X[e][i]+=d;double D=dE+bal()-b0;
   if(D<=0||u(g)<exp(-D/Tm)){E+=dE;}
   else{X[e][i]-=d;for(int c=0;c<nz;c++){int q=-coef(c,e)*d;if(!q)continue;auto f=[&](int j,int dl){int&l=L[c][j];cnt[c][rs(l)]--;l+=dl;cnt[c][rs(l)]++;};f(i,k*q);for(int j:nb[i])f(j,q);}}
  }}
 fprintf(stderr,"class %c P=%d m=%d seed=%d: violations E=%g residues",cl,P,m,seed,E);for(int c=0;c<nz;c++)fprintf(stderr," [%.3f %.3f %.3f]",cnt[c][0]/(double)V,cnt[c][1]/(double)V,cnt[c][2]/(double)V);fprintf(stderr,"\n");
 if(E>0)return 1;int C=atoi(v[7]);printf("%d %d %d\n",P,P,P);
 for(int i=0;i<V;i++)printf("%d ",C+X[0][i]);puts("");for(int i=0;i<V;i++)printf("%d ",C+(cl=='s'?X[0][i]:X[1][i]));puts("");}
