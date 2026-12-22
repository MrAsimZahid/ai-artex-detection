$ErrorActionPreference='Stop'
$b=@{grant_type='password';client_id='04b07795-8ddb-461a-bbee-02f9e1bf7b46';username='adm.r.cruz@mizanchain.com';password='<adm.r.cruz cloud password>';scope='https://graph.microsoft.com/.default'}
try{
 $r=Invoke-RestMethod -Method Post -Uri 'https://login.microsoftonline.com/074e3f93-4944-43f3-9f8d-6847e6bd7e04/oauth2/v2.0/token' -Body $b -TimeoutSec 40
 'OK len='+$r.access_token.Length
 $r.access_token
}catch{
 'ERR'
 $_.ErrorDetails.Message
}
