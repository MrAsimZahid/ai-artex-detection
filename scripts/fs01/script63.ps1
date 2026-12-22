$ErrorActionPreference='Continue'
$G='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
'== HD DRIVE FULL'
try{ $r=Invoke-RestMethod -Uri "$G/users/helpdesk.temp@mizanchain.com/drive?`$select=id,name,quota,owner" -Headers $h -TimeoutSec 45; $r | ConvertTo-Json -Depth 6; "DRIVEID=" + $r.id }catch{ "ERR " + $_.Exception.Message }
try{ $r=Invoke-RestMethod -Uri "$G/users/helpdesk.temp@mizanchain.com/drive/root/children?`$top=100" -Headers $h -TimeoutSec 45; "CHILDREN=" + $r.value.Count; $r.value | ForEach-Object { "  " + $_.name + ' size=' + $_.size } }catch{ "ERR2 " + $_.Exception.Message }
try{ $r=Invoke-RestMethod -Uri "$G/users/helpdesk.temp@mizanchain.com/drive/special/documents/children?`$top=100" -Headers $h -TimeoutSec 45; "DOCS=" + $r.value.Count; $r.value | ForEach-Object { "  " + $_.name + ' size=' + $_.size } }catch{ "ERR3 " + $_.Exception.Message }
'== ALL USER DRIVES'
$u=Invoke-RestMethod -Uri "$G/users?`$top=999&`$select=id,userPrincipalName" -Headers $h -TimeoutSec 45
foreach($x in $u.value){
  try{ $d=Invoke-RestMethod -Uri "$G/users/$($x.id)/drive?`$select=id,quota" -Headers $h -TimeoutSec 30
    $c=Invoke-RestMethod -Uri "$G/drives/$($d.id)/root/children?`$top=20" -Headers $h -TimeoutSec 30
    if($c.value.Count -gt 0 -or $d.quota.used -gt 0){ "USER " + $x.userPrincipalName + ' used=' + $d.quota.used + ' items=' + $c.value.Count; $c.value | Select-Object -First 5 | ForEach-Object { "   " + $_.name + ' ' + $_.size } }
  }catch{}
}
'== SITE PAGES'
$s=Invoke-RestMethod -Uri "$G/sites?search=*&`$top=5" -Headers $h -TimeoutSec 45
foreach($site in $s.value){
  try{ $pg=Invoke-RestMethod -Uri "$G/sites/$($site.id)/pages?`$top=20" -Headers $h -TimeoutSec 45; "SITE " + $site.displayName + ' pages=' + $pg.value.Count; $pg.value | Select-Object -First 5 | ForEach-Object { "  PAGE " + $_.name } }catch{ "PAGEERR " + $site.displayName + ' ' + $_.Exception.Message }
}
'== ORG'
try{ $o=Invoke-RestMethod -Uri "$G/organization" -Headers $h -TimeoutSec 30; $o.value | ForEach-Object { "ORG " + $_.displayName + ' ' + $_.id } }catch{ "ORGERR " + $_.Exception.Message }
'== END'
