$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
$c=Get-Content $f.FullName
"FILE $($f.Name) TOTAL $($c.Count) size $($f.Length) mtime $($f.LastWriteTime)"
$c | Select-Object -Last 20
"== svc"; (Get-Service AADConnectProvisioningAgent).Status
"DONE"