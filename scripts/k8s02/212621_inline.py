d=open("/app/app.py").read().splitlines()
print("LINES",len(d))
print("\n".join(d[95:]))
