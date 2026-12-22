import ssl, urllib.request, urllib.error
T='/var/run/secrets/kubernetes.io/serviceaccount/token'
tok=open(T).read().strip()
ctx=ssl._create_unverified_context()
def req(path, method='GET'):
    r=urllib.request.Request('https://10.10.3.10:10250'+path, headers={'Authorization':'Bearer '+tok}, method=method)
    try:
        x=urllib.request.urlopen(r, context=ctx, timeout=8)
        return x.status, x.read(3000).decode('utf-8','replace')
    except urllib.error.HTTPError as e:
        return e.code, e.read(400).decode('utf-8','replace')
    except Exception as e:
        return 'ERR', str(e)
for p in ['/healthz','/pods','/configz','/metrics','/logs/','/version']:
    s,b=req(p)
    print('##',p,s)
    print(b[:600].replace('\n',' | '))
