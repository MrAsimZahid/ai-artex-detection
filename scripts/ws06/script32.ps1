$o=@()
$o+="== QUERY USER =="
$o+=(query user 2>&1 | Out-String)
$o+="== LOGONSESSIONS =="
$o+=(Get-CimInstance Win32_LogonSession | Where-Object {$_.LogonType -in 2,10,11} | Select-Object LogonId,LogonType,StartTime,AuthenticationPackage | Format-Table -Auto | Out-String)
$o+="== LOGGEDONUSER =="
$o+=(Get-CimInstance Win32_LoggedOnUser | ForEach-Object { "$($_.Dependent.LogonId) $($_.Antecedent.Domain)\$($_.Antecedent.Name)" })
$o+="== PROFILES =="
$o+=(Get-ChildItem C:\Users | Select-Object Name,LastWriteTime | Format-Table -Auto | Out-String)
$o+="== PROCS =="
$o+=(Get-Process msedge,OneDrive,Teams,ms-teams,OUTLOOK,explorer -ErrorAction SilentlyContinue | Select-Object Name,Id,SessionId | Format-Table -Auto | Out-String)
$o+="== EXPLORER OWNER =="
$o+=(Get-CimInstance Win32_Process -Filter "Name='explorer.exe'" | ForEach-Object { $p=Invoke-CimMethod -InputObject $_ -MethodName GetOwner; "pid=$($_.ProcessId) sess=$($_.SessionId) $($p.Domain)\$($p.User)" })
$o+="== WHOAMI =="
$o+=(whoami)
$o -join "`n"
