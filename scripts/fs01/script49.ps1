$ErrorActionPreference='Continue'
$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$G='https://graph.microsoft.com/v1.0'
"TOKEXISTS=" + (Test-Path 'C:\Temp\adm.tok')
if(Test-Path 'C:\Temp\adm.tok'){ $f=Get-Item 'C:\Temp\adm.tok'; "TOKMTIME=" + $f.LastWriteTime.ToString('o') + ' len=' + $f.Length }
$t = ''
if(Test-Path 'C:\Temp\adm.tok'){ $t=(Get-Content 'C:\Temp\adm.tok' -Raw).Trim() }
if($t){
  try{
    $h=@{Authorization='Bearer '+$t}
    $d=Invoke-RestMethod -Uri "$G/me?`$select=displayName,userPrincipalName" -Headers $h -TimeoutSec 30
    "ADMTOK_OK " + $d.userPrincipalName
    try{
      $app=Invoke-RestMethod -Uri "$G/applications/5e40f32a-d206-4c88-a4de-12b4536a1056?`$select=id,appId,displayName,passwordCredentials" -Headers $h -TimeoutSec 30
      "APP=" + $app.displayName + ' appId=' + $app.appId
      "PWDCREDS=" + $app.passwordCredentials.Count
      $app.passwordCredentials | ForEach-Object { "  CRED " + $_.keyId + ' ' + $_.displayName + ' end=' + $_.endDateTime }
    }catch{ "APPERR " + $_.ErrorDetails.Message }
  }catch{ "ADMTOK_ERR " + $_.ErrorDetails.Message }
}else{ "NOADMTOK" }
"== END"
