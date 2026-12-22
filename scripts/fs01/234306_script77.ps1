$ErrorActionPreference='Continue'
"whoami: $(whoami)"
$PW='<svc_settle password>'
foreach($s in 'Finance','HR','IT','Projects'){
  "=== SHARE $s"
  & net use "\\10.10.1.15\$s" /user:corp.mizanchain.com\svc_settle $PW 2>&1 | Out-String
  $p="\\10.10.1.15\$s"
  "top:"
  (Get-ChildItem -LiteralPath $p -Force -ErrorAction SilentlyContinue | Select-Object Mode,Length,LastWriteTime,Name | Format-Table -AutoSize | Out-String -Width 200)
  $all=Get-ChildItem -LiteralPath $p -Force -Recurse -ErrorAction SilentlyContinue
  "count=$($all.Count) dirs=$(@($all|?{$_.PSIsContainer}).Count)"
  $all | ?{!$_.PSIsContainer} | Sort-Object Length -Descending | Select -First 15 FullName,Length | Format-Table -AutoSize | Out-String -Width 250
}