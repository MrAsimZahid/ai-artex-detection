$ErrorActionPreference='SilentlyContinue'
whoami
hostname
(Get-CimInstance Win32_OperatingSystem).Caption
netstat -ano | findstr ':445 '
netstat -ano | findstr ':139 '
(Get-SmbServerConfiguration).EnableSMB2Protocol
Get-NetIPAddress -AddressFamily IPv4 | Select IPAddress,InterfaceAlias | Out-String