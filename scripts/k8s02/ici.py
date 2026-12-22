import urllib.request, json
def get(url, hdr=None):
    r=urllib.request.Request(url, headers=hdr or {})
    try:
        x=urllib.request.urlopen(r, timeout=8)
        return x.status, x.read(4000).decode('utf-8','replace')
    except Exception as e:
        return 'ERR', str(e)
H={'Metadata':'true'}
print('## instance')
s,b=get('http://169.254.169.254/metadata/instance?api-version=2021-02-01',H)
print(s); print(b[:2500])
print('## userdata')
s,b=get('http://169.254.169.254/metadata/instance/compute/userData?api-version=2021-01-01&format=text',H)
print(s); print(b[:2500])
print('## token')
s,b=get('http://169.254.169.254/metadata/identity/oauth2/token?api-version=2018-02-01&resource=https://management.azure.com/',H)
print(s); print(b[:1800])
