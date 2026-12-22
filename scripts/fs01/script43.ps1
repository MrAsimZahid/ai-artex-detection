$t=Get-Content 'C:\Temp\adm.tok'
$h=@{Authorization='Bearer '+$t}
$g=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/servicePrincipals?`$filter=appId eq '00000003-0000-0000-c000-000000000000'&`$select=id" -Headers $h
$gid=$g.value[0].id
"GRAPHSP=$gid"
$a=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/servicePrincipals/$gid/appRoleAssignedTo" -Headers $h
$a.value | ForEach-Object { "ASSIGN $($_.principalDisplayName) $($_.principalId) role=$($_.appRoleId)" }
