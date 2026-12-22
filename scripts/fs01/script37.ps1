$ErrorActionPreference='Stop'
$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$b=@{grant_type='password';client_id='04b07795-8ddb-461a-bbee-02f9e1bf7b46';username='adm.r.cruz@mizanchain.com';password='<adm.r.cruz cloud password>';scope='https://graph.microsoft.com/.default'}
$r=Invoke-RestMethod -Method Post -Uri "https://login.microsoftonline.com/$T/oauth2/v2.0/token" -Body $b
$t=$r.access_token
Set-Content -Path 'C:\Temp\adm.tok' -Value $t
$h=@{Authorization='Bearer '+$t}
'== MEMBEROF'
$m=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/me/memberOf?`$select=displayName,id,roleTemplateId" -Headers $h
$m.value | ForEach-Object { "$($_.displayName) | $($_.id) | $($_.roleTemplateId)" }
'== ROLES'
$d=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/directoryRoles?`$select=displayName,id,roleTemplateId" -Headers $h
$d.value | ForEach-Object { "$($_.displayName) | $($_.id) | $($_.roleTemplateId)" }
$ga=($d.value | Where-Object {$_.roleTemplateId -eq '62e90394-69f5-4237-9190-012177145e10'}).id
"GAID=$ga"
'== HELPDESK'
$u=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/users/helpdesk.temp@mizanchain.com?`$select=id,userPrincipalName" -Headers $h
"HDID=$($u.id)"
'== ADD'
$body=@{'@odata.id'="https://graph.microsoft.com/v1.0/directoryObjects/$($u.id)"} | ConvertTo-Json
try{ Invoke-RestMethod -Method Post -Uri "https://graph.microsoft.com/v1.0/directoryRoles/$ga/members/`$ref" -Headers $h -Body $body -ContentType 'application/json'; 'ADD OK' }catch{ 'ADDERR'; $_.ErrorDetails.Message }
'== VERIFY'
$mm=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/directoryRoles/$ga/members?`$select=id,userPrincipalName" -Headers $h
$mm.value | ForEach-Object { $_.userPrincipalName }
'== APP'
$ap=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/applications?`$filter=appId eq 'a79f1031-1e04-48d2-9b0e-7f1e2d3c4b5a'&`$select=id,displayName,appId" -Headers $h
$ap.value | ForEach-Object { "$($_.displayName) $($_.id) $($_.appId)" }
