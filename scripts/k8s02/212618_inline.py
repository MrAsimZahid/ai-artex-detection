import os,glob
print(os.getcwd()); print(os.listdir("/"))
for base in ["/app","/srv","/opt","/code"]:
    if os.path.isdir(base): print(base, os.listdir(base)[:20])
for f in glob.glob("/app/*")+glob.glob("/app/**/*.py",recursive=True):
    if f.endswith(".py"):
        print("###",f); print(open(f).read()[:3000])
