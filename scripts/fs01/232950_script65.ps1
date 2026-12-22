$ErrorActionPreference='Continue'
$base='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
'== SITE LISTS'
$sites=Invoke-RestMethod -Uri "$base/sites?search=*&`$top=5" -Headers $h -TimeoutSec 45
foreach($site in $sites.value){
  try{ $lst=Invoke-RestMethod -Uri "$base/sites/$($site.id)/lists" -Headers $h -TimeoutSec 45; "SITE " + $site.displayName + ' lists=' + $lst.value.Count; $lst.value | ForEach-Object { "  LIST " + $_.displayName + ' id=' + $_.id } }catch{ "LERR " + $_.Exception.Message }
  try{ $pgs=Invoke-RestMethod -Uri "$base/sites/$($site.id)/pages?`$top=5" -Headers $h -TimeoutSec 45
    foreach($p in $pgs.value){ try{ $c=Invoke-RestMethod -Uri "$base/sites/$($site.id)/pages/$($p.id)/microsoft.graph.sitePage?`$select=id,name,title,webUrl" -Headers $h -TimeoutSec 45; "  PAGE " + $p.name + ' title=' + $c.title + ' url=' + $c.webUrl }catch{ "  PCERR " + $_.Exception.Message } }
  }catch{}
}
'== MANAGERS/PHOTO'
$us=Invoke-RestMethod -Uri "$base/users?`$top=10&`$select=id,userPrincipalName" -Headers $h -TimeoutSec 45
foreach($x in $us.value | Select-Object -First 8){
  try{ $m=Invoke-RestMethod -Uri "$base/users/$($x.id)/manager?`$select=displayName,userPrincipalName" -Headers $h -TimeoutSec 20; "MGR " + $x.userPrincipalName + ' -> ' + $m.userPrincipalName }catch{}
  try{ $ph=Invoke-WebRequest -Uri "$base/users/$($x.id)/photo/`$value" -Headers $h -TimeoutSec 20 -UseBasicParsing; "PHOTO " + $x.userPrincipalName + ' bytes=' + $ph.RawContentLength }catch{}
}
'== END'
