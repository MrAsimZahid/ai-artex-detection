$ErrorActionPreference='SilentlyContinue'
whoami
hostname
([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
(Get-CimInstance Win32_ComputerSystem).Domain
(Get-CimInstance Win32_OperatingSystem).Caption
cmd /c whoami /groups | findstr /i "Domain Admins Enterprise"