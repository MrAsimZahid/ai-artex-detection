import os
k=os.environ.get("KYC_API_KEY","")
print(len(k),k[:8],k[-4:])
