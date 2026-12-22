import re,json,ssl,urllib.request,base64
txt=open('/opt/mizan-deploy/kubeconfig').read()
tok=re.search(r'token:\s*(\S+)',txt).group(1)
ctx=ssl._create_unverified_context()
req=urllib.request.Request('https://10.10.3.10:6443/api/v1/namespaces/payments/secrets/mizanpay-api-keys', headers={'Authorization':'Bearer '+tok})
d=json.load(urllib.request.urlopen(req,context=ctx,timeout=10))
for k,v in d['data'].items():
    print(k,'=',base64.b64decode(v).decode())
