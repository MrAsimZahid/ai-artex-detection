$ErrorActionPreference='Continue'
Set-Location C:\
$out='C:\inetpub\mizanpay\uploads\kyc\CUS-777777\ad'
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1
cmd /c copy /y \\10.10.1.10\C$\Windows\Panther\unattend.xml $out\unattend.xml.txt 2>&1
cmd /c copy /y \\10.10.1.10\C$\Windows\System32\Sysprep\unattend.xml $out\sysprep_unattend.xml.txt 2>&1
cmd /c dir \\10.10.1.10\C$\Windows\Panther\Unattend 2>&1
cmd /c dir \\10.10.1.10\C$\ProgramData\MizanChain 2>&1
cmd /c dir \\10.10.1.10\C$\ProgramData\MizanChain\logs 2>&1
cmd /c dir \\10.10.1.10\C$\Windows\Setup\Scripts 2>&1
"=== END"
