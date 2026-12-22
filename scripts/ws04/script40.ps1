$ErrorActionPreference='Continue'
net use * /d /y 2>&1 | Out-String
Start-Sleep 1
"=== SYSVOL"
net use S: \\10.10.1.10\SYSVOL /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
"root:"; (Get-ChildItem S:\ -ErrorAction Continue 2>&1 | Select -First 10 Name | Out-String)
"=== C$"
net use Z: \\10.10.1.10\C$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
"croot:"; (Get-ChildItem Z:\ -ErrorAction Continue 2>&1 | Select -First 10 Name | Out-String)
"=== ARTX"
net use R: \\10.10.1.10\artx /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
(Get-ChildItem R:\ -Recurse -Depth 1 -ErrorAction SilentlyContinue | Select -First 40 FullName,Length | Out-String -Width 200)
"=== ADWS9389"; "p9389=" + (Test-NetConnection 10.10.1.10 -Port 9389 -WarningAction SilentlyContinue).TcpTestSucceeded
"=== SESS"; (net use 2>&1 | Out-String)