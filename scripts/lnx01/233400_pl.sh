#!/bin/sh
curl -sk -m 10 -H "Authorization: Bearer $(cat /tmp/tok252.txt)" https://10.10.3.10:6443/api/v1/namespaces/payments/pods/pentest-hijack-check -o /tmp/podst.json
python3 - <<'PY'
import json
d=json.load(open('/tmp/podst.json'))
st=d.get('status',{})
print('PHASE=',st.get('phase'),'START=',st.get('startTime'),'NODE=',d['spec'].get('nodeName'))
for c in st.get('containerStatuses',[]):
    print('C=',c.get('name'),'READY=',c.get('ready'),'IMAGE=',c.get('image'),'IMAGEID=',str(c.get('imageID'))[:60],'RESTART=',c.get('restartCount'))
    print('STATE=',json.dumps(c.get('state'))[:400])
for c in st.get('conditions',[]): print('COND',c.get('type'),c.get('status'),c.get('reason'),str(c.get('message'))[:120])
PY
