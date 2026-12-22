$ErrorActionPreference='Continue'
Get-ChildItem 'C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace' -Filter *.log | Sort LastWriteTime -Desc | Select -First 6 | % { "$($_.LastWriteTimeUtc.ToString('HH:mm:ss')) $($_.Length) $($_.Name)" }
"===== full newest"
$t=Get-ChildItem 'C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace' -Filter *.log | Sort LastWriteTime -Desc | Select -First 1
Get-Content $t.FullName
"DONE"
