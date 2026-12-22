$ErrorActionPreference='Continue'
$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$U="https://login.microsoftonline.com/$T/oauth2/v2.0/token"
"URL=$U"
try{ Resolve-DnsName login.microsoftonline.com -Type A -EA 0 | Select -First 5 Name,IPAddress | Format-Table | Out-String }catch{ "DNSERR" }
try{
  $r=Invoke-WebRequest -Method Get -Uri $U -TimeoutSec 25
  "GET_ST=" + $r.StatusCode + ' len=' + $r.Content.Length
}catch{
  "GETEX " + $_.Exception.Message
  if($_.Exception.Response){ "GETST " + [int]$_.Exception.Response.StatusCode }
}
try{
  $r=Invoke-WebRequest -Method Head -Uri 'https://login.microsoftonline.com/074e3f93-4944-43f3-9f8d-6847e6bd7e04/discovery/v2.0/keys' -TimeoutSec 25
  "KEYS_ST=" + $r.StatusCode
}catch{ "KEYSEX " + $_.Exception.Message }
try{
  $r=Invoke-WebRequest -Uri 'https://graph.microsoft.com/v1.0/organization?$select=id,displayName' -Headers @{Authorization='Bearer '+(Get-Content 'C:\Temp\adm.tok' -Raw).Trim()} -TimeoutSec 25
  "GRAPH_ST=" + $r.StatusCode
}catch{ "GRAPHEX " + $_.Exception.Message }
"== END"
