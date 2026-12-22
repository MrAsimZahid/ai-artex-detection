$ErrorActionPreference='Continue'
$G='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
'== GROUPS'
try{ $g=Invoke-RestMethod -Uri "$G/groups?`$top=50&`$select=id,displayName,mail,groupTypes,visibility" -Headers $h -TimeoutSec 45; "GROUPS=" + $g.value.Count; $g.value | ForEach-Object { "  " + $_.displayName + ' ' + $_.mail + ' ' + ($_.groupTypes -join ',') + ' ' + $_.visibility } }catch{ "GERR " + $_.Exception.Message }
'== SITE LISTS'
$s=Invoke-RestMethod -Uri "$G/sites?search=*&`$top=5" -Headers $h -TimeoutSec 45
foreach($site in $s.value){
  try{ $l=Invoke-RestMethod -Uri "$G/sites/$($site.id)/lists" -Headers $h -TimeoutSec 45; "SITE " + $site.displayName + ' lists=' + $l.value.Count; $l.value | ForEach-Object { "  LIST " + $_.displayName + ' id=' + $_.id } }catch{ "LERR " + $_.Exception.Message }
  try{ $pg=Invoke-RestMethod -Uri "$G/sites/$($site.id)/pages?`$top=5" -Headers $h -TimeoutSec 45
    foreach($p in $pg.value){ try{ $c=Invoke-RestMethod -Uri "$G/sites/$($site.id)/pages/$($p.id)/microsoft.graph.sitePage?`$select=id,name,title,webUrl,canvasLayout" -Headers $h -TimeoutSec 45; "  PAGE " + $p.name + ' title=' + $c.title + ' len=' + ($c | ConvertTo-Json -Depth 8).Length }catch{ "  PCERR " + $_.Exception.Message } }
  }catch{}
}
'== MANAGERS'
$u=Invoke-RestMethod -Uri "$G/users?`$top=10&`$select=id,userPrincipalName" -Headers $h -TimeoutSec 45
foreach($x in $u.value | Select-Object -First 6){ try{ $m=Invoke-RestMethod -Uri "$G/users/$($x.id)/manager?`$select=displayName,userPrincipalName" -Headers $h -TimeoutSec 20; "MGR " + $x.userPrincipalName + ' -> ' + $m.userPrincipalName }catch{} }
'== END'
