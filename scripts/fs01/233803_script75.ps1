$base='https://graph.microsoft.com/v1.0'
$at=(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
$h=@{Authorization='Bearer '+$at}
$ceo=(Invoke-RestMethod -Uri "$base/users?`$filter=jobTitle eq 'Chief Executive Officer'&`$select=id,userPrincipalName" -Headers $h).value[0]
"CEO=" + $ceo.userPrincipalName + ' ' + $ceo.id
try{ $d=Invoke-RestMethod -Uri "$base/users/$($ceo.id)/drive?`$select=id" -Headers $h; "DRIVEID=" + $d.id
  $it=Invoke-RestMethod -Uri "$base/drives/$($d.id)/items/$($d.id)" -Headers $h; "ROOTNAME=" + $it.name + ' childCount=' + $it.folder.childCount + ' size=' + $it.size
  $rb=Invoke-RestMethod -Uri "$base/drives/$($d.id)/special/recyclebin/children?`$top=50" -Headers $h; "RECYCLE=" + $rb.value.Count; $rb.value | Select-Object -First 10 | ForEach-Object { "  " + $_.name + ' ' + $_.size }
  $an=Invoke-RestMethod -Uri "$base/drives/$($d.id)/root/analytics?`$select=itemActivityStats" -Headers $h; "ANALYTICS=" + (($an.itemActivityStats | ConvertTo-Json -Compress -Depth 4))
}catch{ "DERR " + $_.Exception.Message }
'== END'
