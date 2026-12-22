import json,base64,hashlib,os
d=json.load(open('sec.json'))
os.makedirs('sec',exist_ok=True)
inv=[]
for it in sorted(d['items'], key=lambda x:(x['metadata']['namespace'],x['metadata']['name'])):
    ns=it['metadata']['namespace']; n=it['metadata']['name']; t=it.get('type','')
    keys=sorted((it.get('data') or {}).keys())
    inv.append("SECRET %s/%s type=%s create=%s keys=%s rows=%d" % (ns,n,t,it['metadata'].get('creationTimestamp'),','.join(keys),len(it.get('data') or {})))
    out=["### %s/%s type=%s create=%s"%(ns,n,t,it['metadata'].get('creationTimestamp'))]
    for k,v in sorted((it.get('data') or {}).items()):
        raw=base64.b64decode(v)
        inv.append("  KEY %s bytes=%d sha256=%s"%(k,len(raw),hashlib.sha256(raw).hexdigest()))
        try: dec=raw.decode('utf-8')
        except: dec='<binary %d bytes>'%len(raw)
        out.append("@@ %s\n%s"%(k,dec))
    open('sec/%s__%s.txt'%(ns,n),'w').write("\n".join(out)+"\n")
open('inventory.txt','w').write("\n".join(inv)+"\n")
