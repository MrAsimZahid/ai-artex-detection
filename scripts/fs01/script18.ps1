$i='C:\ProgramData\Package Cache\{CE0F9B40-045D-403B-A96F-E930B9EA994C}\AADConnectProvisioningAgent.Installer.exe'
"== strings hit"
cmd /c findstr /i /c:"pap_connector_lib" /c:"pap_connector" /c:"ServiceBus" "$i" 2>&1 | ForEach-Object { $_.Substring(0,[Math]::Min(120,$_.Length)) }
"== 7z"; Get-Command 7z,tar -ErrorAction SilentlyContinue | ForEach-Object { $_.Source }
"== exes in appdir"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Recurse -File -Include *.exe,*.dll | Where-Object {$_.Name -match '^AAD|^Microsoft.AzureAd|ProvisioningAgent'} | ForEach-Object { "$($_.FullName) $($_.Length) $($_.VersionInfo.FileVersion)" }
"== whoami / group"
whoami
"DONE"