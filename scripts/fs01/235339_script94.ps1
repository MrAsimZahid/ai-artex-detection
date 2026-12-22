$ErrorActionPreference='Continue'
$b64='<base64>'
[IO.File]::WriteAllBytes('C:\Temp\i267\cl.pfx',[Convert]::FromBase64String($b64.Trim()))
$C='--cert','C:\Temp\i267\cl.pfx:x','-k','-s','-m','25'
$code = & curl.exe @C -o C:\Temp\i267\ver.json -w "%{http_code}" 'https://10.10.3.10:6443/version'
"code=$code"
(Get-Content C:\Temp\i267\ver.json -Raw -ErrorAction SilentlyContinue)
"=== verbose"
(& curl.exe -v @C 'https://10.10.3.10:6443/version' 2>&1 | Out-String)