$ErrorActionPreference='Continue'
$PW='<svc_settle password>'
$i=0
foreach($s in 'Finance','HR','IT','Projects'){
  $i++; $d="${i}:" 
  "=== SHARE $s drive $d"
  & net use $d "\\10.10.1.15\$s" /user:corp.mizanchain.com\svc_settle $PW 2>&1 | Out-String
  "status:"; (net use $d 2>&1 | Out-String)
  ("dir via drive:")
  (Get-ChildItem "$d\" -Force -ErrorAction SilentlyContinue | Select-Object Mode,Length,Name | Format-Table -AutoSize | Out-String -Width 200)
  ("cmd dir:")
  (cmd /c "dir $d\" 2>&1 | Out-String)
}