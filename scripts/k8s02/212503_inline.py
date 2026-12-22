import urllib.request as u, os
K=os.environ.get("KYC_API_KEY","")
def g(p):
    r=u.Request("http://127.0.0.1:8080"+p); r.add_header("X-Api-Key",K)
    try:
        x=u.urlopen(r,timeout=6); return x.status,x.read()[:300]
    except Exception as e:
        return getattr(e,"code","ERR"),(e.read()[:120] if hasattr(e,"read") else str(e).encode())
for p in ["/kyc/..","/kyc/../kyc","/kyc/../kubelet","/kyc/.","/kyc/CUS-100007/..","/kyc/%2e%2e"]:
    s,b=g(p); print(p,s,repr(b[:180]))
