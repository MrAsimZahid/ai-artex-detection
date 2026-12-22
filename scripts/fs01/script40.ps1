$t=Get-Content 'C:\Temp\adm.tok'
$h=@{Authorization='Bearer '+$t}
$d=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/applications/5e40f32a-d206-4c88-a4de-12b4536a1056?`$select=id,appId,displayName,requiredResourceAccess,passwordCredentials,keyCredentials" -Headers $h
"APP $($d.displayName) $($d.appId)"
$d.requiredResourceAccess | ForEach-Object { 'res='+$_.resourceAppId; $_.resourceAccess | ForEach-Object { '  id='+$_.id+' type='+$_.type } }
'PWDCREDS='+$d.passwordCredentials.Count
$d.passwordCredentials | ForEach-Object { "  $($_.keyId) $($_.displayName) $($_.endDateTime)" }
'== SP of app'
$s=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/servicePrincipals?`$filter=appId eq 'a79f1031-ecdd-40a2-a2b6-ee49af3f20bd'" -Headers $h
$s.value | ForEach-Object { "SPID=$($_.id) $($_.displayName)" }
'== appRoleAssignments'
$a=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/servicePrincipals/$($s.value[0].id)/appRoleAssignedTo" -Headers $h
$a.value | ForEach-Object { "$($_.principalDisplayName) $($_.appRoleId)" }
