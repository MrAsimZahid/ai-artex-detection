$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace'
$f=(Get-ChildItem "$d\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1).FullName
"FILE $f"
$c=Get-Content $f
$pat='Service Bus|ServiceBus|Bootstrap|Unauthorized|401|Forbidden|Signaling Service|his-sb|renewTrust|Registration'
for($i=0;$i -lt $c.Count;$i++){ if($c[$i] -match $pat){ "$i| " + $c[$i].Substring(0,[Math]::Min(230,$c[$i].Length)) } }
"DONE"