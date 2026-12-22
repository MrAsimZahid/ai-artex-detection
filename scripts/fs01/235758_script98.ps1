$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$body='client_id=04b07795-8ddb-461a-bbee-02f9e1bf7b46&scope=https%3A%2F%2Fgraph.microsoft.com%2F.default&grant_type=password&username=cloudadmin%40mizanchain.onmicrosoft.com&password=<cloudadmin password, URL-encoded>'
$code=(& curl.exe -s -m 25 -o C:\Temp\i267\ropc.json -w "%{http_code}" -X POST -d $body "https://login.microsoftonline.com/$T/oauth2/v2.0/token")
"code=$code size=$((Get-Item C:\Temp\i267\ropc.json -EA 0).Length)"
(Get-Content C:\Temp\i267\ropc.json -Raw -EA 0)
"=== verbose"; (& curl.exe -v -m 20 -X POST -d $body "https://login.microsoftonline.com/$T/oauth2/v2.0/token" 2>&1 | Select-Object -Last 12 | Out-String)