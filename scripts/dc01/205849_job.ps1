"=== LS"; dir C:\Temp | Select Name,Length | Out-String
"=== DUMPHEAD"
$o = & certutil -dump C:\Temp\ad.pem 2>&1 | Out-String
$o.Substring(0,[Math]::Min(1200,$o.Length))