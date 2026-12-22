import urllib.request, ssl, json
ctx=ssl._create_unverified_context()
def g(url):
    try:
        r=urllib.request.urlopen(url, timeout=6, context=ctx)
        return r.status, r.read(400).decode('utf-8','replace')
    except urllib.error.HTTPError as e:
        return e.code, e.read(300).decode('utf-8','replace')
    except Exception as e:
        return 'ERR', str(e)[:80]
for h in ['10.10.3.10','10.10.3.11']:
    for scheme in ['http','https']:
        for p in ['/version','/health','/v2/keys/?recursive=false','/metrics']:
            s,b=g('%s://%s:2379%s'%(scheme,h,p))
            print('##',scheme,h,p,s)
            print(b[:250].replace('\n',' '))
