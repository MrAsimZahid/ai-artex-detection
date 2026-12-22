import json,base64,glob
for f in sorted(glob.glob('/tmp/s_*.json')):
  n=f.split('/s_')[1][:-5]
  d=json.load(open(f))
  for k,v in d.get('data',{}).items():
    try: b=base64.b64decode(v).decode(errors='replace')
    except: b='?'
    print('@@@%s|%s|%d'%(n,k,len(b)))
    print(b)
    print('@@@END')
