$ErrorActionPreference='Continue'
$b64='<base64>'
[IO.File]::WriteAllBytes('C:\Temp\i267\cl.pfx',[Convert]::FromBase64String($b64.Trim()))
$C=@('--cert','C:\Temp\i267\cl.pfx:x','-k','-s','-m','25')
$b='https://10.10.3.10:6443'
"=== version"; (& curl.exe @C "$b/version" | Out-String)
"=== namespaces"; (& curl.exe @C "$b/api/v1/namespaces" | Out-String)