$ErrorActionPreference='Continue'
"=== dns"; (Resolve-DnsName k8s.corp.mizanchain.com -ErrorAction SilentlyContinue | Out-String)
"=== tcp"; (Test-NetConnection 10.10.3.10 -Port 6443 -WarningAction SilentlyContinue | Select TcpTestSucceeded | Out-String)
"=== curl verbose"; (& curl.exe -sk -m 20 -v --cacert C:\Temp\i267\ca.crt --cert C:\Temp\i267\cl.crt --key C:\Temp\i267\cl.key https://10.10.3.10:6443/version 2>&1 | Out-String)