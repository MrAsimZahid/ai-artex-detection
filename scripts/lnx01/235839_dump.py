import json,base64,sys
d=json.load(sys.stdin)
for it in sorted(d['items'], key=lambda x:(x['metadata']['namespace'],x['metadata']['name'])):
    ns=it['metadata']['namespace']; n=it['metadata']['name']; t=it.get('type','')
    ann=it['metadata'].get('annotations',{})
    owner=(it['metadata'].get('ownerReferences') or [{}])[0].get('name','')
    print("### %s/%s type=%s len=%s owner=%s create=%s" % (ns,n,t,len(json.dumps(it)),owner,it['metadata'].get('creationTimestamp')))
    for k,v in sorted((it.get('data') or {}).items()):
        try: dec=base64.b64decode(v).decode('utf-8')
        except Exception: dec='<binary %d bytes>'%len(base64.b64decode(v))
        print("@@ %s" % k)
        print(dec)
    print()
