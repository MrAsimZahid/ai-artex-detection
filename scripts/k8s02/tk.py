import urllib.request, json
def tok(res):
    u='http://169.254.169.254/metadata/identity/oauth2/token?api-version=2018-02-01&resource='+res
    return json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'Metadata':'true'}),timeout=8))['access_token']
def call(url,t):
    r=urllib.request.Request(url,headers={'Authorization':'Bearer '+t})
    try:
        x=urllib.request.urlopen(r,timeout=8); return x.status, x.read(500).decode('utf-8','replace')
    except Exception as e:
        return 'ERR', str(e)[:200]
kt=tok('https://vault.azure.net')
print('KV list:', call('https://kv-mizanpay-app.vault.azure.net/secrets?api-version=7.4', kt))
gt=tok('https://graph.microsoft.com')
print('GRAPH org:', call('https://graph.microsoft.com/v1.0/organization', gt))
print('GRAPH users:', call('https://graph.microsoft.com/v1.0/users?$top=2', gt))
