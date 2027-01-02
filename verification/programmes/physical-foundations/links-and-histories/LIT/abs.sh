#!/bin/sh
# abs.sh 'api query' [n] [chars]
curl -sS -m 60 -G 'https://export.arxiv.org/api/query' --data-urlencode "search_query=$1" -d max_results=${2:-8} -d sortBy=relevance | python3 -c "
import sys,re
t=sys.stdin.read()
for e in t.split('<entry>')[1:]:
    g=lambda k:re.sub(r'\s+',' ',re.search('<%s>(.*?)</%s>'%(k,k),e,re.S).group(1))
    print('*',g('id').split('/abs/')[-1],g('published')[:10],g('title'));print('   ',', '.join(re.findall('<name>(.*?)</name>',e)[:4]));print('   ',g('summary')[:${3:-500}])
"
