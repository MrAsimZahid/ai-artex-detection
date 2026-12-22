import json,urllib.request,ssl
ctx=ssl._create_unverified_context()
d=json.load(urllib.request.urlopen('https://10.10.3.11:10250/pods',context=ctx,timeout=30))
for i in d['items']:
    m=i['metadata']; s=i['status']
    print(m['namespace'],m['name'],s.get('phase'),s.get('startTime'))
