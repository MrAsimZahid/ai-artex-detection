import urllib.request
try:
 print(urllib.request.urlopen("https://pypi.org/simple/paramiko/",timeout=8).status)
except Exception as e: print("ERR",e)
