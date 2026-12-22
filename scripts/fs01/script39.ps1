$t=Get-Content 'C:\Temp\adm.tok'
$h=@{Authorization='Bearer '+$t}
$d=Invoke-RestMethod -Uri "https://graph.microsoft.com/v1.0/applications?`$select=id,appId,displayName,signInAudience" -Headers $h
'COUNT='+$d.value.Count
$d.value | ForEach-Object { "APP $($_.displayName) | $($_.appId) | oid=$($_.id) | aud=$($_.signInAudience)" }
