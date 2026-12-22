$ErrorActionPreference='SilentlyContinue'
"### resolve"; Resolve-DnsName artex.agenticir.si -Type A -Server 1.1.1.1 | Select-Object Name,IPAddress | Format-Table -Auto | Out-String
"### tcp"; (Test-NetConnection artex.agenticir.si -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded
"### curl verbose"; & curl.exe -sS -m 30 -v https://artex.agenticir.si/api/health 2>&1 | Select-Object -First 25
"### azure probe"; & curl.exe -s -m 20 -o NUL -w "azure=%{http_code}`n" https://management.azure.com/ -H "Metadata: true"