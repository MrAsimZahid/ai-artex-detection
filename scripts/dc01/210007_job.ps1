$o = & C:\Temp\Certify.exe request --help 2>&1 | Out-String
$o.Substring(0,[Math]::Min(3800,$o.Length))