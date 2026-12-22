import urllib.request as u, os
K=os.environ.get("KYC_API_KEY","")
print("KEYLEN",len(K))
def g(url,key=None):
    r=u.Request(url)
    if key: r.add_header("X-Api-Key",key)
    try:
        x=u.urlopen(r,timeout=6); return x.status,x.read()[:150]
    except Exception as e:
        return getattr(e,"code","ERR"),(e.read()[:150] if hasattr(e,"read") else str(e).encode())
b="http://127.0.0.1:8080"
for n,p,k in [("root-nokey","/",None),("health-nokey","/health",None),("list-nokey","/kyc/CUS-100007",None),("file-nokey","/kyc/CUS-100007/kyc.json",None),("list-wrong","/kyc/CUS-100007","wrong"),("list-key","/kyc/CUS-100007",K),("file-key","/kyc/CUS-100007/kyc.json",K),("cust2-key","/kyc/CUS-100014/kyc.json",K),("traversal","/kyc/CUS-100007/../../kyc.py",K),("upper","/KYC/CUS-100007/kyc.json",K),("query","/kyc/CUS-100007/kyc.json?x=1",K),("rootq","/?x=1",None)]:
    s,bb=g(b+p,k); print(n,s,repr(bb[:120]))
try:
    x=u.urlopen("http://10.10.1.30/api/track?ref=TX88000013",timeout=6); print("cross-mizanpay",x.status,x.read()[:130])
except Exception as e: print("cross-mizanpay","ERR",str(e)[:90])
