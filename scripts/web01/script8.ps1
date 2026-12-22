$ErrorActionPreference='Continue'
"=== backups dir ==="; Get-ChildItem -Force C:\inetpub\mizanpay\backups | Select-Object Mode,Length,Name | Format-Table -Auto | Out-String
"=== C:\Backups ==="; Get-ChildItem -Force -Recurse C:\Backups -ErrorAction SilentlyContinue | Select-Object FullName,Length | Format-Table -Auto | Out-String
"=== tasks ==="; Get-ChildItem C:\Windows\System32\Tasks -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object { $c=Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue; if($c -match 'backup|pg_dump|sql|psql'){ "--- "+$_.FullName; $c.Substring(0,[Math]::Min(800,$c.Length)) } }
"=== scripts ==="; Get-ChildItem C:\ -Recurse -Include *.ps1,*.bat,*.cmd -Depth 4 -ErrorAction SilentlyContinue | ForEach-Object { $c=Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue; if($c -match 'pg_dump|psql|mizanpay_db|backup'){ "--- "+$_.FullName; $c.Substring(0,[Math]::Min(900,$c.Length)) } }
"=== DONE ==="