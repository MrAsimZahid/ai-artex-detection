"== ce0f cache"
Get-ChildItem 'C:\ProgramData\Package Cache\{CE0F9B40-045D-403B-A96F-E930B9EA994C}' -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== exe version"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\AADConnectProvisioningAgent.exe' | ForEach-Object { "$($_.Name) ver=$($_.VersionInfo.FileVersion) size=$($_.Length) mtime=$($_.LastWriteTime)" }
"== version key"
$k='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\{09BF923B-CBE8-4E80-BD38-9FB5EA4B0B8B}'
Get-ItemProperty $k -ErrorAction SilentlyContinue | Format-List DisplayName,DisplayVersion,InstallLocation,InstallSource,UninstallString
"== mtimes histogram(day)"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Recurse -File | Group-Object {$_.LastWriteTime.ToString('yyyy-MM-dd')} | Sort-Object Name | ForEach-Object { "$($_.Name) $($_.Count)" }
"== resources/utility"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\Resources','C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\Utility' -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object { "$($_.FullName) $($_.Length)" }
"DONE"