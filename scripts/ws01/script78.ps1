$o=@()
$o+="== DSREG =="
$o+=(dsregcmd /status 2>&1 | Out-String)
$o+="== USERS DIRS =="
Get-ChildItem C:\Users -Directory | ForEach-Object {
  $u=$_.Name; $o+="--- $u"
  foreach($p in @("AppData\Local\Microsoft\Edge\User Data","AppData\Local\Microsoft\OneDrive","AppData\Roaming\Microsoft\Protect","AppData\Local\Microsoft\Credentials","AppData\Roaming\Microsoft\Credentials","AppData\Local\Microsoft\Teams","AppData\Roaming\Microsoft\Teams","AppData\Local\Packages")){
    $x=Join-Path $_.FullName $p
    if(Test-Path $x){ $o+="EXISTS $p" }
  }
}
$o -join "`n"
