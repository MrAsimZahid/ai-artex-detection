$ErrorActionPreference='Continue'
$base='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
$sites=Invoke-RestMethod -Uri "$base/sites?search=*&`$top=5" -Headers $h -TimeoutSec 45
foreach($site in $sites.value){
  $lst=Invoke-RestMethod -Uri "$base/sites/$($site.id)/lists" -Headers $h -TimeoutSec 45
  foreach($l in $lst.value){
    try{ $it=Invoke-RestMethod -Uri "$base/sites/$($site.id)/lists/$($l.id)/items?`$top=5&`$expand=fields" -Headers $h -TimeoutSec 30; "LIST " + $site.displayName + '/' + $l.displayName + ' items=' + $it.value.Count; $it.value | Select-Object -First 3 | ForEach-Object { "  " + (($_.fields | ConvertTo-Json -Compress -Depth 3)) } }catch{ "IERR " + $l.displayName + ' ' + $_.Exception.Message }
  }
}
'== END'
