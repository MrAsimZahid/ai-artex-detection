#!/bin/sh
U=http://10.10.3.11:30500/v2/mizan/settlement-engine
curl -s -m 10 -D /tmp/h2a -o /tmp/m2c -H 'Accept: application/vnd.docker.distribution.manifest.v2+json' $U/manifests/1.4.0
echo "GETMAN=$(head -1 /tmp/h2a | tr -d '\r')"
grep -i '^Docker-Content-Digest' /tmp/h2a | tr -d '\r'
sha256sum /tmp/m2c | cut -d' ' -f1
python3 - <<'PY'
import json
d=json.load(open('/tmp/m2c'))
print('LAYERS',len(d['layers']))
print('LAST',d['layers'][-1]['digest'],d['layers'][-1]['size'])
PY
echo TAGS; curl -s -m 10 $U/tags/list; echo
echo CATALOG; curl -s -m 10 http://10.10.3.11:30500/v2/_catalog; echo
