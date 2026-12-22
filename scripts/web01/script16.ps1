$ErrorActionPreference='Continue'
"whoami: $(whoami)"
net use \\10.10.1.15\C$ /user:MIZAN\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
"exists src: $(Test-Path C:\Temp\pap_connector_lib.dll)"
New-Item -ItemType Directory -Force '\\10.10.1.15\C$\Temp\pap' | Out-Null
"dir made: $(Test-Path '\\10.10.1.15\C$\Temp\pap')"
Copy-Item -Force C:\Temp\pap_connector_lib.dll '\\10.10.1.15\C$\Temp\pap\pap_connector_lib.dll' -ErrorAction Continue
"copied size: $((Get-Item '\\10.10.1.15\C$\Temp\pap\pap_connector_lib.dll' -EA 0).Length)"
"src hash: $((Get-FileHash C:\Temp\pap_connector_lib.dll -Algorithm SHA256).Hash)"
"dst hash: $((Get-FileHash '\\10.10.1.15\C$\Temp\pap\pap_connector_lib.dll' -Algorithm SHA256 -EA 0).Hash)"
"DONE"
