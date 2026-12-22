import urllib.request, json
r=urllib.request.Request('http://169.254.169.254/metadata/identity/oauth2/token?api-version=2018-02-01&resource=https://management.azure.com/', headers={'Metadata':'true'})
d=json.load(urllib.request.urlopen(r, timeout=8))
print(d['access_token'])
