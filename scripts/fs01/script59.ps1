$ErrorActionPreference='Continue'
$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$G='https://graph.microsoft.com/v1.0'
$sec=(Get-Content 'C:\Temp\sv.secret' -Raw).Trim()
$b2=@{grant_type='client_credentials';client_id='a79f1031-ecdd-40a2-a2b6-ee49af3f20bd';client_secret=$sec;scope='https://graph.microsoft.com/.default'}
$at=''
for($i=1;$i -le 5;$i++){
  try{
    $a=Invoke-RestMethod -Method Post -Uri "https://login.microsoftonline.com/$T/oauth2/v2.0/token" -Body $b2 -TimeoutSec 40
    $at=$a.access_token; break
  }catch{
    "TRY$i " + $_.Exception.Message
    if($_.Exception.Response){ $sr=New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream()); "BODY " + $sr.ReadToEnd().Substring(0,400) }
    Start-Sleep -Seconds 5
  }
}
if(-not $at){ "NOAPPTOKEN"; exit }
Set-Content -Path 'C:\Temp\sv.tok' -Value $at -NoNewline
"APPTOK len=" + $at.Length
$p=$at.Split('.')[1]; $p=$p.Replace('-','+').Replace('_','/'); while($p.Length % 4){$p+='='}
$j=[Text.Encoding]::UTF8.GetString([Convert]::FromBase64String($p)) | ConvertFrom-Json
"ROLES=" + ($j.roles -join ',')
"APPID=" + $j.appid + ' OID=' + $j.oid
"== END"
