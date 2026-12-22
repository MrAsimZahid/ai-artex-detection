$ErrorActionPreference='SilentlyContinue'
"=== HOST"; hostname; whoami
"=== DSREG"; (dsregcmd /status 2>&1 | Select-String 'AzureAdJoined|EnterpriseJoined|DomainJoined|DeviceId|TenantName|AzureAdPrt') | % { $_.Line }
"=== LOCALS"; (Get-LocalUser | Select Name,Enabled,LastLogon | Format-Table -AutoSize | Out-String)
"=== ADMINS_GRP"; (Get-LocalGroupMember Administrators | Select Name,ObjectClass | Out-String)
"=== PROFILES"; (Get-CimInstance Win32_UserProfile | Select LocalPath,SID,Loaded,LastUseTime | Format-Table -AutoSize | Out-String)
"=== USERSDIR"; (Get-ChildItem C:\Users -Force | Select Name,LastWriteTime | Out-String)
"=== QUSER"; quser 2>&1; query session 2>&1
"=== PROCS"; (Get-Process | Where {$_.ProcessName -match 'msedge|chrome|outlook|teams|onedrive|msteams|explorer|rdpclip'} | Select ProcessName,Id,SessionId | Out-String)
"=== SHARES"; net share 2>&1
