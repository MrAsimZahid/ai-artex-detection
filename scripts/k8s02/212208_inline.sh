import urllib.request as u, os
K=os.environ.get("KYC_API_KEY","")
print("KEYLEN",len(K))
x=u.urlopen("http://127.0.0.1:8080/health",timeout=6)
print(x.status, x.read())
