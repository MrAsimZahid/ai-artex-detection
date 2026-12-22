$ErrorActionPreference='Continue'
$PW='<adm.r.cruz password set with net user>'
$pairs=@(@('J:','Finance'),@('K:','HR'),@('L:','IT'),@('M:','Projects'))
foreach($p in $pairs){
  "=== $($p[1])"
  try{ New-SmbMapping -LocalPath $p[0] -RemotePath "\\10.10.1.15\$($p[1])" -UserName 'corp.mizanchain.com\adm.r.cruz' -Password $PW -Persistent $false -ErrorAction Stop | Out-Null; "MAP OK" }catch{ "MAPERR: "+$_.Exception.Message }
  ("top: " + ((Get-ChildItem ($p[0]+'\') -Force -ErrorAction SilentlyContinue | Select-Object -Expand Name) -join ' | '))
  $a=Get-ChildItem ($p[0]+'\') -Force -Recurse -ErrorAction SilentlyContinue
  "count=$($a.Count) files=$(@($a|?{!$_.PSIsContainer}).Count)"
  $a | ?{!$_.PSIsContainer} | ForEach-Object { "F|" + $_.FullName + "|" + $_.Length }
}