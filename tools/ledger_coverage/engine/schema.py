"""A small json-schema subset validator (type, const, enum, required, properties, items, pattern)."""
import json
import os
import re

here = os.path.dirname(os.path.abspath(__file__))
_types = {'object': dict, 'array': list, 'string': str, 'boolean': bool, 'null': type(None)}


def load():
    with open(os.path.join(here, 'schemas', 'oi-ledger-coverage-5.schema.json'), encoding='utf-8') as f:
        return json.load(f)


def _type_ok(v, t):
    if t == 'integer':
        return isinstance(v, int) and not isinstance(v, bool)
    if t == 'number':
        return isinstance(v, (int, float)) and not isinstance(v, bool)
    return isinstance(v, _types[t])


def disposition_problems(doc):
    """Design r6 amendment 3, the complete ledger-path check: one disposition for each drifted ledgered or corpus
    path (the side changes of class base-drift), none for any other path, none twice."""
    if not isinstance(doc, dict) or 'dispositions' not in doc:
        return []
    drifted = [x.get('path') for x in doc.get('side_changes') or [] if isinstance(x, dict)
               and x.get('class') == 'base-drift']
    named = [d.get('path') for d in doc.get('dispositions') or [] if isinstance(d, dict)]
    out = []
    if any(p not in named for p in drifted):
        out.append('missing disposition')
    if any(p not in drifted for p in named):
        out.append('disposition for an unchanged path')
    if len(named) != len(set(named)):
        out.append('two dispositions for one path')
    return out


def recon36_problems(doc, sch=None):
    # R6.RECON.36's result fields, named as the result's JSON Schema rejects them: a dispositions entry not of the
    # {path, disposition, category, record, failed: [{record, conditions}], conflicts, why} form, and an item whose
    # resolution_validity is outside its enum.
    if not isinstance(doc, dict):
        return []
    sch = sch or load()
    out = []
    entry = sch['properties']['dispositions']['items']
    if any(validate(d, entry) for d in doc.get('dispositions') or []):
        # the schema names the rejection (its `rejection` annotation, which validation does not read)
        out.append(entry['rejection'])
    enum = sch['properties']['items']['items']['properties']['resolution_validity']
    if any(isinstance(i, dict) and 'resolution_validity' in i and validate(i['resolution_validity'], enum)
           for i in doc.get('items') or []):
        out.append('resolution_validity value not does-not-hold or not-established')
    return out


def validate(doc, sch=None, path='$'):
    top = sch is None
    sch = load() if sch is None else sch
    errs = disposition_problems(doc) + recon36_problems(doc, sch) if top else []
    if 'const' in sch and doc != sch['const']:
        errs.append('%s: not the constant' % path)
    if 'enum' in sch and doc not in sch['enum']:
        errs.append('%s: not in enum' % path)
    if 'type' in sch:
        ts = sch['type'] if isinstance(sch['type'], list) else [sch['type']]
        if not any(_type_ok(doc, t) for t in ts):
            errs.append('%s: wrong type' % path)
            return errs
    if 'pattern' in sch and isinstance(doc, str) and not re.search(sch['pattern'], doc):
        errs.append('%s: pattern' % path)
    if isinstance(doc, dict):
        for k in sch.get('required', []):
            if k not in doc:
                errs.append('%s: missing %s' % (path, k))
        for k, s in sch.get('properties', {}).items():
            if k in doc:
                errs += validate(doc[k], s, '%s.%s' % (path, k))
    if isinstance(doc, list) and 'items' in sch:
        for i, v in enumerate(doc):
            errs += validate(v, sch['items'], '%s[%d]' % (path, i))
    return errs


# Amendment 12 D3, the equality control RECON-OPB; the segments are those of R6.PLAN.4.
def op_b_problems(op_c, coverage, segments):
    """The op B record of an op C result's reconciled-state trial checked against its own site states, the planned
    segments ([[from, to, ledger ref or None]]) and a standalone coverage run on the same inputs. Returns the reasons
    the result is rejected ([] when it is consistent)."""
    from . import util
    t = (op_c or {}).get('reconciled_state_trial') if isinstance(op_c, dict) else None
    b = (t or {}).get('op_b') if isinstance(t, dict) else None
    if not isinstance(b, dict):
        return ['the trial records no op B run']
    out = []
    if b.get('not_established'):
        out.append('op B is not established: %s' % b['not_established'])
    sites, digest = b.get('sites'), b.get('site_states_sha256')
    if not isinstance(sites, list) or not isinstance(digest, str) or util.fingerprint(sites) != digest:
        out.append('the recorded site-state digest is not that of the recorded site states')
    if b.get('segments') != segments:
        out.append('the recorded op B inputs are not the planned segments')
    if not isinstance(coverage, dict) or coverage.get('site_states_sha256') != digest:
        out.append('the site states differ from the standalone coverage run')
    return out
