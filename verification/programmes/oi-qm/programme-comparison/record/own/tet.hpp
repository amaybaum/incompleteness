#pragma once
#include <bits/stdc++.h>
using namespace std; typedef uint32_t u; typedef uint64_t ul;
static u U[65536],V[65536],E[512]; static vector<u> SG; static vector<u> SGm; // representatives of the 10404 signatures
static inline u F(u a,u b){return (U[a]&V[b])|(V[a]&U[b]);}
static u mir(u m){u r=0;for(int j=0;j<16;j++)if(m>>j&1)r|=1u<<(j^12);return r;}
static void init(){for(u m=0;m<65536;m++)for(int y=0;y<3;y++)for(int z=0;z<3;z++){auto g=[&](int a,int b){return m>>(4*a+b)&1;};
   if(g(y,z)&&g(y+1,z+1))U[m]|=1u<<(3*y+z); if(g(y,z+1)&&g(y+1,z))V[m]|=1u<<(3*y+z);}
 for(u q=0;q<512;q++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)if(q>>(3*y+z)&1)E[q]^=(0x33u<<(4*y+z));
 set<u> s;for(u m=0;m<65536;m++)if(s.insert(U[m]<<9|V[m]).second)SGm.push_back(m);}
