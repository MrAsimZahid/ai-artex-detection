$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace'
$f=(Get-ChildItem "$d\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1).FullName
$c=Get-Content $f
"FILE $f lines=$($c.Count)"
for($i=30;$i -le 75;$i++){ "$i| " + $c[$i] }
"DONE"