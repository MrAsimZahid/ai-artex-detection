$ErrorActionPreference='SilentlyContinue'
foreach($p in 445,139,135){ $r=Test-NetConnection -ComputerName 10.10.1.20 -Port $p -WarningAction SilentlyContinue; "$p : $($r.TcpTestSucceeded)" }
(Test-NetConnection -ComputerName 10.10.1.10 -Port 445 -WarningAction SilentlyContinue).TcpTestSucceeded
Get-SmbShare | Select-Object Name,Path | Out-String