$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
$c=Get-Content $f.FullName
for($i=118;$i -lt [Math]::Min(150,$c.Count);$i++){ "$i|$($c[$i])" }
"DONE"