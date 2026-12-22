$ErrorActionPreference='Continue'
$G='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
New-Item -ItemType Directory -Force -Path 'C:\Temp\m365' | Out-Null
'== HD DRIVE ROOT (no select)'
try{ $r=Invoke-RestMethod -Uri "$G/users/helpdesk.temp@mizanchain.com/drive/root?`$expand=children(`$top=100)" -Headers $h -TimeoutSec 45; $r | ConvertTo-Json -Depth 6 | Set-Content 'C:\Temp\m365\hd_root.json'; "ROOT=" + $r.name + ' childCount=' + $r.children.Count; $r.children | ForEach-Object { "  " + $_.name + ' size=' + $_.size + ' folder=' + [bool]$_.folder } }catch{ "ERR " + $_.Exception.Message }
'== HD DRIVE DELTA'
try{ $d=Invoke-RestMethod -Uri "$G/users/helpdesk.temp@mizanchain.com/drive/root/delta?`$top=50" -Headers $h -TimeoutSec 45; $d | ConvertTo-Json -Depth 6 | Set-Content 'C:\Temp\m365\hd_delta.json'; "DELTA=" + $d.value.Count; $d.value | Select-Object -First 20 | ForEach-Object { "  " + $_.name + ' size=' + $_.size } }catch{ "ERR " + $_.Exception.Message }
'== SITES LIST/DRIVE FULL'
$s=Invoke-RestMethod -Uri "$G/sites?search=*&`$top=5" -Headers $h -TimeoutSec 45
foreach($site in $s.value){
  "## SITE " + $site.displayName
  try{ $l=Invoke-RestMethod -Uri "$G/sites/$($site.id)/lists?`$select=id,displayName,itemCount" -Headers $h -TimeoutSec 45; $l.value | ForEach-Object { "  LIST " + $_.displayName + ' items=' + $_.itemCount } }catch{ "  LERR " + $_.Exception.Message }
  try{
    $dr=Invoke-RestMethod -Uri "$G/sites/$($site.id)/drives?`$select=id,name" -Headers $h -TimeoutSec 45
    foreach($dv in $dr.value){
      try{ $dd=Invoke-RestMethod -Uri "$G/drives/$($dv.id)/root/delta?`$top=50" -Headers $h -TimeoutSec 45; "  DRIVE " + $dv.name + ' delta=' + $dd.value.Count; $dd.value | Select-Object -First 10 | ForEach-Object { "    " + $_.name + ' size=' + $_.size } }catch{ "  DERR " + $_.Exception.Message }
    }
  }catch{ "  DRERR " + $_.Exception.Message }
}
'== END'
