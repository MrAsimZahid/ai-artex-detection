"== whoami"; whoami
"== updater dir"; Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Agent Updater' -ErrorAction SilentlyContinue | Select-Object Name,Length | Format-Table -AutoSize | Out-String
"== updater cfg"; Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Agent Updater' -Filter *.json -Recurse -ErrorAction SilentlyContinue | ForEach-Object { "--- " + $_.FullName; Get-Content $_.FullName -Raw }
"== curl"; Test-Path C:\Windows\System32\curl.exe
"== curl dl"; & C:\Windows\System32\curl.exe -s -o NUL -w "http=%{http_code} tls=%{ssl_verify_result}\n" --max-time 20 https://download.microsoft.com/download/x.txt
"== sb tcp"; Test-NetConnection -ComputerName his-sb-hisgeneral-nam-eus1.servicebus.windows.net -Port 443 -InformationLevel Quiet
"DONE"