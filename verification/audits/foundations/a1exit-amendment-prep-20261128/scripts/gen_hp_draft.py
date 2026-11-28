"""PROVISIONAL oi-hp-adjudication/1 site entries for the sites that change on the merges after 53c6601a.
Built from hpwalk.json. Fields the re-based ledger or a reviewer must supply are PENDING. Read-only."""
import json, sys, hashlib
hp = json.load(open(sys.argv[1])); ms = {m['commit']: m for m in json.load(open(sys.argv[2]))}
sem = json.load(open(sys.argv[3]))
sha = lambda s: hashlib.sha256(s.encode()).hexdigest()
# R6.HP.3 mergers: same post-region at the same step, same file
post_at = {}
for s in hp['sites']:
    for st in s['steps']:
        post_at.setdefault((s['file'], st['commit'], st['post_sha256']), []).append(s['index'])
sites = []
for s in hp['sites']:
    new = [st for st in s['steps'] if st['commit'] in ms]
    if not new:
        continue
    shared = sorted({j for st in s['steps'] for j in post_at[(s['file'], st['commit'], st['post_sha256'])] if j != s['index']})
    sites.append({
        'site_id': 'PENDING-site-id (site-map index %d: %s line %d at E)' % (s['index'], s['file'], s['line_at_E']),
        'file': s['file'],
        'steps': [{k: st[k] for k in ('commit', 'parent', 'position', 'pre_sha256', 'post_sha256')} for st in s['steps']],
        'steps_after_53c6601a': ['#' + ms[st['commit']]['pr'] for st in new],
        'row': s['row'], 'code': s['code'], 'owner': s['owner'],
        'region_shared_with': shared,
        'own_lines': [sha(l) for l in s['final_region'] if l.strip()] if not shared else 'PENDING (shared region: own lines by review)',
        'semantic_classification': 'PROVISIONAL: ' + sem[str(s['index'])],
        'splice_attribution': 'PENDING (H..X splices of the ledger re-based at the final H)',
        'hit_classifications': 'PENDING (profile hits in the final region at the final H)',
        'context': 'PENDING (required only where sec. 6 marks the site and its context changed in E..H)',
    })
doc = {'_PROVISIONAL': 'Draft site entries for hp.json (R6.HP.4), for the sites whose region changes on a first-parent merge '
       'after 53c6601a, computed at main 9be526b6 by an independent restatement of the R6.HP.2 walk. Not a record: no author, '
       'no review, not admitted. Steps on E..53c6601a are included for each site because R6.HP.6 compares the whole walk. '
       'Every PENDING value waits on the final H, the re-based ledger or the reviewer.',
       'schema': 'oi-hp-adjudication/1-draft', 'sites': sites}
json.dump(doc, open(sys.argv[4], 'w'), indent=1, ensure_ascii=False)
print(len(sites), 'sites; shared:', [(x['file'], x['region_shared_with']) for x in sites if x['region_shared_with']])
