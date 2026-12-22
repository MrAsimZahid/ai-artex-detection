$base='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\adm2.tok' -Raw).Trim()
if(-not $at){ $at=(Get-Content 'C:\Temp\adm.tok' -Raw).Trim() }
$h=@{Authorization='Bearer '+$at}
try{ $a=Invoke-RestMethod -Uri "$base/applications/5e40f32a-d206-4c88-a4de-12b4536a1056?`$select=id,displayName,passwordCredentials" -Headers $h -TimeoutSec 30; "CREDS=" + $a.passwordCredentials.Count; $a.passwordCredentials | ForEach-Object { "  " + $_.keyId + ' ' + $_.displayName + ' start=' + $_.startDateTime + ' end=' + $_.endDateTime } }catch{ "ERR " + $_.Exception.Message }
