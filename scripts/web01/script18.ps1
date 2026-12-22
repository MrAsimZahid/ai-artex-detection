$ErrorActionPreference='Continue'
Set-Location C:\
$out='C:\inetpub\mizanpay\uploads\kyc\CUS-777777\ad'
New-Item -ItemType Directory -Force $out | Out-Null
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1
"=== COPY AzureData"
cmd /c copy /y \\10.10.1.10\C$\AzureData\bootstrap.ps1 $out\bootstrap.ps1 2>&1
cmd /c copy /y \\10.10.1.10\C$\AzureData\CustomData.bin $out\CustomData.bin 2>&1
"=== other provisioning files"
cmd /c dir \\10.10.1.10\C$\Windows\Panther 2>&1 | findstr /i "unattend"
cmd /c dir \\10.10.1.10\C$\Windows\System32\Sysprep 2>&1
cmd /c dir \\10.10.1.10\C$\ProgramData\Azure 2>&1
cmd /c dir \\10.10.1.10\C$\Windows\Azure 2>&1
"=== hashes"
Get-FileHash $out\bootstrap.ps1,$out\CustomData.bin -Algorithm SHA256 | Format-List Hash,Path
"=== sizes"
Get-Item $out\bootstrap.ps1,$out\CustomData.bin | Select-Object Name,Length | Format-Table -AutoSize | Out-String
"=== first lines"
Get-Content $out\bootstrap.ps1 -TotalCount 25
"=== END"
