import urllib.request,ssl,json,base64
ctx=ssl._create_unverified_context()
tok=open('/var/run/secrets/kubernetes.io/serviceaccount/token').read().strip()
def g(u):
    try:
        r=urllib.request.urlopen(urllib.request.Request(u,headers={'Authorization':'Bearer '+tok}),context=ctx,timeout=15)
        return json.load(r)
    except Exception as e:
        print('EX',u.split('/api')[-1][:80],e,getattr(e,'read',lambda:b'')()[:150]); return None
d=g('https://kubernetes.default.svc/api/v1/secrets')
if d:
    for i in d.get('items',[]):
        print(i['metadata']['namespace'],i['metadata']['name'])
