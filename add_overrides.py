import json
p = 'package.json'
d = json.load(open(p))
d['overrides'] = {'cross-spawn': '^7.1.2'}
# keep key order sane: put overrides after devDependencies
out = {}
for k, v in d.items():
    out[k] = v
    if k == 'devDependencies':
        out['overrides'] = {'cross-spawn': '^7.1.2'}
json.dump(out, open(p, 'w'), indent=2)
open(p, 'a').write('\n')
print('ok')
