$b=[IO.File]::ReadAllBytes('C:\Windows\System32\winspool.drv')
$f=[Text.Encoding]::ASCII.GetString($b)
$i=0
while(($i=$f.IndexOf('Remote',$i)) -ge 0){
  ($f.Substring($i,[Math]::Min(48,$f.Length-$i)) -replace '[^ -~]','.')
  $i++
}
