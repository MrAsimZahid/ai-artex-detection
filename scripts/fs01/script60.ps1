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
  }catch{ "ERR $uri :: " + $_.Exception.Message; return $null }
}
'== USERS'
$u=J "$G/users?`$top=999&`$select=id,displayName,userPrincipalName,jobTitle,department,mail,accountEnabled" 'users.json'
if($u){ "USERCOUNT=" + $u.value.Count; $u.value | Select-Object -First 8 | ForEach-Object { "  " + $_.displayName + ' | ' + $_.userPrincipalName + ' | ' + $_.jobTitle + ' | ' + $_.department } }
'== CEO'
$ceo=$null
$c=J "$G/users?`$filter=jobTitle eq 'Chief Executive Officer'&`$select=id,displayName,userPrincipalName,jobTitle" 'ceo.json'
if($c -and $c.value.Count -gt 0){ $ceo=$c.value[0]; "CEO=" + $ceo.displayName + ' | ' + $ceo.userPrincipalName + ' | ' + $ceo.id } else { "CEONOTFOUND"; $ceo=$u.value[0]; "FALLBACK=" + $ceo.userPrincipalName }
'== CEO MAIL'
$m=J "$G/users/$($ceo.id)/messages?`$top=10&`$select=subject,from,receivedDateTime,isRead,hasAttachments" 'ceo_mail.json'
if($m){ "MSGCOUNT=" + $m.value.Count; $m.value | Select-Object -First 5 | ForEach-Object { "  " + $_.receivedDateTime + ' | ' + $_.from.emailAddress.address + ' | ' + $_.subject } }
$f=J "$G/users/$($ceo.id)/mailFolders?`$top=20&`$select=displayName,totalItemCount,unreadItemCount" 'ceo_folders.json'
if($f){ "FOLDERS=" + $f.value.Count; $f.value | Select-Object -First 10 | ForEach-Object { "  " + $_.displayName + ' total=' + $_.totalItemCount } }
'== CEO ONEDRIVE'
$d=J "$G/users/$($ceo.id)/drive?`$select=id,name,driveType,quota" 'ceo_drive.json'
if($d){ "DRIVE=" + $d.name + ' type=' + $d.driveType + ' used=' + $d.quota.used + ' total=' + $d.quota.total }
$ch=J "$G/users/$($ceo.id)/drive/root/children?`$top=10&`$select=name,size,lastModifiedDateTime,folder,file" 'ceo_drive_root.json'
if($ch){ "ROOTITEMS=" + $ch.value.Count; $ch.value | Select-Object -First 10 | ForEach-Object { "  " + $_.name + ' size=' + $_.size } }
'== SHAREPOINT'
$s=J "$G/sites?search=*&`$top=10" 'sites.json'
if($s){ "SITECOUNT=" + $s.value.Count; $s.value | Select-Object -First 10 | ForEach-Object { "  " + $_.displayName + ' | ' + $_.webUrl + ' | ' + $_.id } }
'== END'
