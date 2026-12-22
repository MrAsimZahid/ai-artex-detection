$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
$c=Get-Content $f.FullName
"FILE $($f.Name) TOTAL $($c.Count)"
for($i=0;$i -lt 55;$i++){ "$i|$($c[$i])" }
"DONE"