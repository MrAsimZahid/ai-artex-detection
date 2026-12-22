$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
$c=Get-Content $f.FullName
"FILE $($f.Name) TOTAL $($c.Count)"
for($i=0;$i -lt 10;$i++){ "$i|$($c[$i])" }
"== appdir dll"; $a='C:\Program Files\Microsoft Azure AD Connect Provisioning Agent'
Get-ChildItem $a -Filter 'pap_connector_lib*' | ForEach-Object { "$($_.Name) $($_.Length)" }
"== dll deps"; $p=Join-Path $a 'pap_connector_lib.dll'; if(Test-Path $p){ (Get-Item $p).VersionInfo | Format-List FileVersion,ProductVersion | Out-String }
"== appdir acl users"; (Get-Acl $a).Access | ForEach-Object { $_.IdentityReference.ToString()+' | '+$_.FileSystemRights+' | '+$_.AccessControlType } | Select-Object -First 12
"DONE"