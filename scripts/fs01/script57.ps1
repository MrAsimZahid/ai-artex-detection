$ErrorActionPreference='Continue'
$T='074e3f93-4944-43f3-9f8d-6847e6bd7e04'
$U="https://login.microsoftonline.com/$T/oauth2/v2.0/token"
try{
  $r=Invoke-WebRequest -Method Get -Uri $U -TimeoutSec 25 -UseBasicParsing
  "GET_ST=" + $r.StatusCode + ' body=' + $r.Content.Substring(0,[Math]::Min(300,$r.Content.Length))
}catch{
  "GETEX " + $_.Exception.Message
  if($_.Exception.Response){ "GETST " + [int]$_.Exception.Response.StatusCode }
}
$b=@{grant_type='password';client_id='04b07795-8ddb-461a-bbee-02f9e1bf7b46';username='adm.r.cruz@mizanchain.com';password='<adm.r.cruz cloud password>';scope='https://graph.microsoft.com/.default'}
for($i=1;$i -le 3;$i++){
  try{
    $r=Invoke-RestMethod -Method Post -Uri $U -Body $b -TimeoutSec 40
    "POST_OK len=" + $r.access_token.Length
    Set-Content -Path 'C:\Temp\adm2.tok' -Value $r.access_token -NoNewline
    break
  }catch{
    "POST$i " + $_.Exception.Message
    if($_.Exception.Response){ $sr=New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream()); "POSTBODY " + $sr.ReadToEnd().Substring(0,300) }
    Start-Sleep -Seconds 4
  }
}
"== END"
