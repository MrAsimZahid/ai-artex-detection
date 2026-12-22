$ErrorActionPreference='Continue'; Set-Location C:\
net use \\10.10.1.10\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1
cmd /c dir /s /b \\10.10.1.10\C$\ProgramData\MizanChain\PSTranscripts 2>&1 | Select-Object -First 60
"=== records"
cmd /c dir /s /b \\10.10.1.10\C$\ProgramData\MizanChain\records 2>&1 | Select-Object -First 40
"=== elastic"
cmd /c dir /s /b \\10.10.1.10\C$\ProgramData\MizanChain\elastic 2>&1 | Select-Object -First 40
"=== END"
