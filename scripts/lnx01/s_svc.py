import re,json,ssl,urllib.request,urllib.error
txt=open('/opt/mizan-deploy/kubeconfig').read()
tok=re.search(r'token:\s*(\S+)',txt).group(1)
ctx=ssl._create_unverified_context()
def g(p):
    try:
        req=urllib.request.Request('https://10.10.3.10:6443'+p, headers={'Authorization':'Bearer '+tok})
        return 200,json.load(urllib.request.urlopen(req,context=ctx,timeout=10))
    except urllib.error.HTTPError as e:
        return e.code,{}
    except Exception as e:
        return 'ERR',{}
for ns in ['kyc','payments','default']:
    c,d=g('/api/v1/namespaces/%s/services'%ns)
    print(ns,c)
    if c==200:
        for s in d.get('items',[]):
            print(' SVC',s['metadata']['name'],s['spec'].get('type'),[(p.get('port'),p.get('nodePort')) for p in s['spec'].get('ports',[])])
