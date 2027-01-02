#!/bin/sh
# ids.sh id,id,... [chars]
curl -sS -m 60 "https://export.arxiv.org/api/query?id_list=$1&max_results=40" | python3 -c "
import sys,re
t=sys.stdin.read()
for e in t.split('<entry>')[1:]:
    g=lambda k:re.sub(r'\s+',' ',re.search('<%s>(.*?)</%s>'%(k,k),e,re.S).group(1))
    print('*',g('id').split('/abs/')[-1],g('published')[:10],g('title'));print('   ',', '.join(re.findall('<name>(.*?)</name>',e)[:5]));print('   ',g('summary')[:${2:-1500}])
"
