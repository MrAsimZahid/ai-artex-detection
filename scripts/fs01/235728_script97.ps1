$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$body='client_id=04b07795-8ddb-461a-bbee-02f9e1bf7b46&scope=https%3A%2F%2Fgraph.microsoft.com%2F.default&grant_type=password&username=cloudadmin%40mizanchain.onmicrosoft.com&password=<cloudadmin password, URL-encoded>'
(& curl.exe -s -m 25 -X POST -d $body "https://login.microsoftonline.com/$T/oauth2/v2.0/token" | Out-String).Substring(0,600)