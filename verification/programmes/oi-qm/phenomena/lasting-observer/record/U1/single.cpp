// every single error in the clean device: when is the device clean again? also all pairs of hits in one spot of the bundle
#include <array>
#include <fstream>
#include "net2.h"
int main(int c,char**v){std::ifstream f(v[1]);BG b;b.read(f);Net w;w.init(b,1,4,0,1);int n=w.noisy.size();long worst=0;int stuck=0;
 for(int s=0;s<n;s+=64){Net q=w;q.step();for(int j=0;j<64&&s+j<n;j++)q.B[q.noisy[s+j]]^=1ULL<<j;long last=0;u any=0;for(int t=1;t<=4*b.h+200;t++){q.step();any=0;for(int i:q.noisy)any|=q.mark(i)|q.markA(i);if(any)last=t;}stuck+=__builtin_popcountll(any);worst=std::max(worst,last);}
 printf("%s n=%d single errors: stuck %d, longest stay %ld ticks\n",v[1],n,stuck,worst);}
