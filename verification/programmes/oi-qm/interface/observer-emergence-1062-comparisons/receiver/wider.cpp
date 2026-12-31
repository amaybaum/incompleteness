// c++ -std=c++17 -O3 wider.cpp -o wider && ./wider
#include <array>
#include <cassert>
#include <iostream>
#include <set>
#include <vector>
#include <algorithm>
using namespace std;
#ifdef NDEBUG
#error Build with assertions enabled
#endif
constexpr int D=186,C=495,E=341,A[]={273,84},B[]={68,257},L=4096;
unsigned short F[L][L];
vector<int> poss[L];
int emit(int a) {
  int x=0;
  for(int i=0;i<12;i++)if(a>>i &1)x^=51<<(4*(i/3)+i%3);
  return x;
}
void check(int N) {
  vector<int> d(N),e(N);
  for(int i=0;i<N;i++){
    int x=emit(i);poss[i].clear();
    for(int j=0;j<12;j++){
      int s=x>>(4*(j/3)+j%3);
      if((s&33)==33)d[i]|=1<<j;
      if((s&18)==18)e[i]|=1<<j;
    }
  }
  set<int> s0,s1,s2;
  for(int i=0;i<N;i++){
    vector<bool> used(N);
    for(int j=0;j<N;j++){
      int f=F[i][j]=(d[i]&e[j])|(e[i]&d[j]);
      if(!used[f]){poss[i].push_back(f);used[f]=true;}
    }
    if(F[i][D]==D)s0.insert(i);
    if(F[i][C]==E)s1.insert(i);
    if(F[i][B[0]]==A[1] && F[i][B[1]]==A[0])s2.insert(i);
  }
  cout<<N<<" masks. Candidates "<<s0.size()<<" "<<s1.size()<<" "<<s2.size()<<endl;
  using R=array<int,6>;
  set<R> rows;
  for(int u:s2)for(int v=0;v<N;v++){
    int h=F[u][v],p=h^A[1],q=h^A[0];
    if(F[p][A[1]]||F[q][A[0]])continue;
    for(int k:poss[v]){
      int z=h^k,r=F[p][z],s=F[q][z];
      if(s0.count(r)&&s0.count(s))rows.insert({u,h,p,q,r,s});
    }
  }
  set<int> start;
  for(auto a:rows){start.insert(a[4]);start.insert(a[5]);}
  assert(rows.size()==(N==512?9:50));assert(start==set<int>(A,A+2));
  cout<<"Future rows "<<rows.size()<<", starts "<<start.size()<<endl;
  {
    set<array<int,4>> past;
    for(int y:start)for(int z=0;z<N;z++){
      int t=F[y][z],y1=t^D;
      if(!s1.count(y1))continue;
      for(int k:poss[z]){
        int z1=t^k,g=F[y1][z1],y2=g^E;
        if(!s2.count(y2))continue;
        for(int l:poss[z1])past.insert({y,y1,y2,F[y2][g^l]});
      }
    }
    set<int> nxt;
    set<array<int,8>> joint;
    for(auto a:rows)for(auto b:past)if(a[0]==b[2]&&a[1]==b[3]){
      joint.insert({b[0],b[1],a[0],a[1],a[2],a[3],a[4],a[5]});
      nxt.insert(a[4]);nxt.insert(a[5]);
    }
    cout<<"Past tuples "<<past.size()<<", joined "<<joint.size()<<", next starts "<<nxt.size()<<endl;
    int j=0;for(auto a:joint)if(j++<10){for(int k=0;k<8;k++)cout<<(k?" ":"")<<a[k];cout<<endl;}
    set<array<int,8>> expected;for(int m:A)expected.insert({m,D,C,E,B[1],B[0],A[0],A[1]});
    assert(joint==expected && nxt==start);
  }
}
int main(){check(512);check(4096);}
