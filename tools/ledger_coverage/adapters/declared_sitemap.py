"""Site-map adapter for a declared site list (control fixtures): each site is located at the pin by its unique line
hash; the site list is a pinned input file of the configuration, as every adapter input is (R6.CFG.4)."""
import hashlib
import json

INTERFACE = 'sitemap'
NAME = 'declared-sitemap'
VERSION = 1
SCHEMA = 'declared site list v1'


def _lines(text):
    if text == '':
        return []
    parts = text.split('\n')
    return parts[:-1] if text.endswith('\n') else parts


def load(main, companions, read=None):
    """main: {schema, pin, context_field, sites: [{site_id, file, line_sha256, carried, <context_field>}]}."""
    d = json.loads(main.decode('utf-8'))
    if not isinstance(d, dict) or d.get('schema') != SCHEMA:
        return {'errors': [('schema', 'unknown declared site list schema %r' % (d or {}).get('schema'))]}
    pin, field = d['pin'], d['context_field']
    out = []
    for s in d['sites']:
        data = read(pin, s['file'])
        if data is not None and b'\r' in data:
            return {'errors': [('encoding', '%s: carriage return present' % s['file'])]}
        lines = _lines(data.decode('utf-8')) if data is not None else []
        hits = [i for i, l in enumerate(lines) if hashlib.sha256(l.encode('utf-8')).hexdigest() == s['line_sha256']]
        if len(hits) != 1:
            return {'errors': [('declared', 'declared site %s is not unique at the pin' % s['site_id'])]}
        out.append({'file': s['file'], 'line': hits[0] + 1, 'carried': s['carried'],
                    'context_field_value': s[field], 'quote': None})
    return {'pin': pin, 'sites': out, 'override_anchors': {}, 'read_entries': [], 'errors': []}
