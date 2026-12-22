$ErrorActionPreference='SilentlyContinue'
"=== HOST"; hostname; whoami
"=== OS"; (Get-CimInstance Win32_OperatingSystem).Caption; (Get-CimInstance Win32_ComputerSystem).Domain; "PartOfDomain=" + (Get-CimInstance Win32_ComputerSystem).PartOfDomain
"=== DSREG"; (dsregcmd /status 2>&1 | Select-String 'AzureAdJoined|EnterpriseJoined|DomainJoined|DeviceId|TenantName|SSO|PRT|Ngc|WorkplaceJoined') | % { $_.Line }
"=== LOCALS"; (Get-LocalUser | Select Name,Enabled,LastLogon | Format-Table -AutoSize | Out-String)
"=== ADMINS_GRP"; (Get-LocalGroupMember Administrators | Select Name,ObjectClass | Out-String)
"=== PROFILES"; (Get-CimInstance Win32_UserProfile | Select LocalPath,SID,Loaded,LastUseTime | Format-Table -AutoSize | Out-String)
"=== USERSDIR"; (Get-ChildItem C:\Users -Force | Select Name,LastWriteTime | Out-String)
"=== QUSER"; quser 2>&1; query session 2>&1
"=== LOGONSESS"; (Get-CimInstance Win32_LogonSession | Where {$_.LogonType -in 2,10,11,7} | Select LogonId,LogonType,StartTime | Out-String)
"=== PROCS"; (Get-Process | Where {$_.ProcessName -match 'msedge|chrome|outlook|teams|onedrive|msteams|explorer|rdpclip|msrdc'} | Select ProcessName,Id,SessionId | Out-String)
"=== PROFILELIST"; (Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList' | % { $_.PSChildName })
"=== SHARES"; net share 2>&1
