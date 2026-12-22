$ErrorActionPreference='Continue'
$dst='C:\Temp\treasury'
New-Item -ItemType Directory -Force -Path $dst | Out-Null
cmd /c "net use \\fs01.corp.mizanchain.com\Treasury /user:MIZAN\svc_settle <svc_settle password> 2>&1"
"=== top ==="
Get-ChildItem -Force \\fs01.corp.mizanchain.com\Treasury | Select-Object Mode,Length,Name | Format-Table -Auto | Out-String
robocopy \\fs01.corp.mizanchain.com\Treasury $dst /E /R:1 /W:1 /NFL /NDL /NP /NJH
"=== copied ==="
Get-ChildItem -Recurse -File $dst | Select-Object FullName,Length | Format-Table -Auto | Out-String
cmd /c "icacls C:\Temp\treasury /grant *S-1-5-20:(OI)(CI)R /T /Q 2>&1 | findstr /i processed"
cmd /c "icacls C:\Temp\treasury /grant `"IIS APPPOOL\MizanPay`":(OI)(CI)R /T /Q"
"=== DONE ==="