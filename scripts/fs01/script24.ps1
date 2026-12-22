$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace'
$f=(Get-ChildItem "$d\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1).FullName
"FILE $f mtime $((Get-Item $f).LastWriteTime)"
$c=Get-Content $f
"lines=$($c.Count)"
for($i=0;$i -lt $c.Count;$i++){
  $l=$c[$i]
  if($l -match 'Service Bus|ServiceBus|Signaling|signaling|Bootstrap|bootstrap|Toke|Unauthorized|401|Forbidden|Certificate|thumbprint'){
    $s=[Math]::Max(0,$i-2); $e=[Math]::Min($c.Count-1,$i+2)
    "---- [$i]"
    for($j=$s;$j -le $e;$j++){ "  " + $c[$j].Substring(0,[Math]::Min(200,$c[$j].Length)) }
  }
}
"DONE"