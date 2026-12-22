$ErrorActionPreference='Continue'
"=== SHARES"
Get-SmbShare | Select Name,Path,Description | Format-Table -AutoSize | Out-String -Width 200
foreach($n in 'Finance','HR','IT','Projects','Treasury'){
 "=== ACL $n"
 (Get-SmbShareAccess -Name $n -ErrorAction SilentlyContinue | Format-Table -AutoSize | Out-String -Width 200)
 $p=(Get-SmbShare -Name $n -ErrorAction SilentlyContinue).Path
 if($p){ "localPath=$p"; (icacls $p 2>&1 | Out-String) }
}
"=== whoami /groups (svc_settle token? no)"
"=== open sessions"
(net use 2>&1 | Out-String)