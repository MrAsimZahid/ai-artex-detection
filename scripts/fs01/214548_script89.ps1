hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
"ENDPOINTSFILE:"; Get-Content "$d\Endpoints\endpoints.txt"
"DIR:"; Get-ChildItem $d -Force | ForEach-Object { "$($_.Mode) $($_.Name) $($_.Length)" }
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
"TRACE $($f.Name)"
$c=Get-Content $f.FullName
"LINES $($c.Count)"
$c | Select-String -Pattern 'Exception:|Error:|Bootstrap|endpoint|Endpoint|proxy' -Context 0,2 | Select-Object -First 12 | ForEach-Object { $_.Line }
"DONE"