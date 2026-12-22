hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
"FILE $($f.Name)"
Get-Content $f.FullName
"DONE"