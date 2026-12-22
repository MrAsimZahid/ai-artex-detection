$t=Get-Content 'C:\Temp\adm.tok'
$h=@{Authorization='Bearer '+$t}
$d=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/applications?`$select=id,appId,displayName,requiredResourceAccess,signInAudience" -Headers $h
$d.value | ForEach-Object { "APP $($_.displayName) | $($_.appId) | oid=$($_.id) | aud=$($_.signInAudience)"; $_.requiredResourceAccess | ForEach-Object { "   res=$($_.resourceAppId)"; $_.resourceAccess | ForEach-Object { "      role/scope=$($_.id) type=$($_.type)" } } }
'== SPs'
$s=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/servicePrincipals?`$select=id,appId,displayName&`$top=50" -Headers $h
$s.value | ForEach-Object { "SP $($_.displayName) $($_.appId) $($_.id)" }
