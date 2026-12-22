$ErrorActionPreference='Continue'
$G='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
New-Item -ItemType Directory -Force -Path 'C:\Temp\m365' | Out-Null
function J($uri,$file){
  try{
    $r=Invoke-RestMethod -Uri $uri -Headers $h -TimeoutSec 45
    if($file){ $r | ConvertTo-Json -Depth 6 | Set-Content ("C:\Temp\m365\$file") }
    return $r
  }catch{ "ERR " + $_.Exception.Message; return $null }
}
$ups=@('a.berg@mizanchain.com','d.okafor@mizanchain.com','e.costa@mizanchain.com','h.larsen@mizanchain.com','r.cruz@mizanchain.com','helpdesk.temp@mizanchain.com','cloudadmin@mizanchain.onmicrosoft.com')
foreach($up in $ups){
  "## $up"
  $m=J "$G/users/$up/messages?`$top=5&`$select=subject,from,receivedDateTime,isRead" $null
  if($m){ "  MAILCOUNT=" + $m.value.Count; $m.value | Select-Object -First 3 | ForEach-Object { "   " + $_.receivedDateTime + ' | ' + $_.from.emailAddress.address + ' | ' + $_.subject } }
  $d=J "$G/users/$up/drive?`$select=id,name,driveType,quota" $null
  if($d -and $d.id){ "  DRIVE=" + $d.driveType + ' name=' + $d.name + ' used=' + $d.quota.used
    $ch=J "$G/users/$up/drive/root/children?`$top=8&`$select=name,size,folder,file" $null
    if($ch){ "  ROOTITEMS=" + $ch.value.Count; $ch.value | Select-Object -First 8 | ForEach-Object { "   " + $_.name + ' size=' + $_.size } }
  } else { "  DRIVE=none" }
}
"== SITE CONTENT"
$s=Invoke-RestMethod -Uri "$G/sites?search=*&`$top=10" -Headers $h -TimeoutSec 45
foreach($site in $s.value){
  "## SITE " + $site.displayName
  $dr=J "$G/sites/$($site.id)/drives?`$select=id,name,driveType" $null
  if($dr){ foreach($dv in $dr.value){ "  DRIVE " + $dv.name + ' ' + $dv.driveType
      $ch=J "$G/drives/$($dv.id)/root/children?`$top=8&`$select=name,size,folder,file" $null
      if($ch){ $ch.value | Select-Object -First 8 | ForEach-Object { "    " + $_.name + ' size=' + $_.size } }
    } }
}
'== END'
