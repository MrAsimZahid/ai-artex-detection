$ErrorActionPreference='Continue'
$svc=Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Services\AADConnectProvisioningAgent' -EA 0
"image: $($svc.ImagePath)"
$dir=Split-Path (($svc.ImagePath -split '"')[1])
"dir: $dir"
"exists before: $(Test-Path (Join-Path $dir 'pap_connector_lib.dll'))"
Copy-Item -Force C:\Temp\pap\pap_connector_lib.dll (Join-Path $dir 'pap_connector_lib.dll') -EA Continue
Unblock-File (Join-Path $dir 'pap_connector_lib.dll') -EA 0
"exists after: $(Test-Path (Join-Path $dir 'pap_connector_lib.dll')) size: $((Get-Item (Join-Path $dir 'pap_connector_lib.dll') -EA 0).Length)"
Copy-Item -Force C:\Temp\pap\pap_connector_lib.dll C:\Windows\System32\pap_connector_lib.dll -EA Continue
"sys32: $(Test-Path C:\Windows\System32\pap_connector_lib.dll)"
Restart-Service AADConnectProvisioningAgent -Force -EA Continue
"svc: $((Get-Service AADConnectProvisioningAgent).Status)"
Start-Sleep 25
"svc2: $((Get-Service AADConnectProvisioningAgent).Status)"
$t=Get-ChildItem 'C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace' -Filter *.log -EA 0 | Sort LastWriteTime -Desc | Select -First 1
"trace: $($t.Name)"
Get-Content $t.FullName -Tail 25
"DONE"
