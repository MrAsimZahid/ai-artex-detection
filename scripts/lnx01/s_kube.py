import re,json,ssl,urllib.request
txt=open('/opt/mizan-deploy/kubeconfig').read()
tok=re.search(r'token:\s*(\S+)',txt).group(1)
ctx=ssl._create_unverified_context()
def get(p):
    req=urllib.request.Request('https://10.10.3.10:6443'+p, headers={'Authorization':'Bearer '+tok})
    return json.load(urllib.request.urlopen(req,context=ctx,timeout=10))
for it in get('/api/v1/namespaces/payments/pods')['items']:
    print('POD',it['metadata']['name'],it['spec'].get('nodeName'),[c['name'] for c in it['spec']['containers']])
for s in get('/api/v1/namespaces/payments/services')['items']:
    print('SVC',s['metadata']['name'],s['spec'].get('type'),[ (p.get('port'),p.get('nodePort')) for p in s['spec'].get('ports',[])])
for it in get('/api/v1/namespaces/payments/secrets')['items']:
    print('SEC',it['metadata']['name'],list(it.get('data',{}).keys()))
