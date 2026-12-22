$ErrorActionPreference='Continue'
$PW='<svc_settle password>'
$pairs=@(@('F:','\\10.10.1.15\Finance'),@('G:','\\10.10.1.15\HR'),@('H:','\\10.10.1.15\IT'))
foreach($p in $pairs){
  "=== $($p[0]) -> $($p[1])"
  try { New-SmbMapping -LocalPath $p[0] -RemotePath $p[1] -UserName 'corp.mizanchain.com\svc_settle' -Password $PW -Persistent $false -ErrorAction Stop | Out-String } catch { "MAPERR: "+$_.Exception.Message }
  (Get-SmbMapping | Format-Table -AutoSize | Out-String -Width 200)
  ("top:")
  (Get-ChildItem ($p[0]+'\') -Force -ErrorAction SilentlyContinue | Select Mode,Length,LastWriteTime,Name | Format-Table -AutoSize | Out-String -Width 200)
  $a=Get-ChildItem ($p[0]+'\') -Force -Recurse -ErrorAction SilentlyContinue
  "count=$($a.Count) dirs=$(@($a|?{$_.PSIsContainer}).Count) files=$(@($a|?{!$_.PSIsContainer}).Count)"
  ($a | ?{!$_.PSIsContainer} | Sort Length -Descending | Select -First 10 FullName,Length | Format-Table -AutoSize | Out-String -Width 250)
}