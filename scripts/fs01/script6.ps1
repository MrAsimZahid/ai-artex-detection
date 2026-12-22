hostname
"== msi"
cmd /c dir /a "C:\Temp\scim" 2>&1
Get-FileHash 'C:\Temp\scim\Microsoft.SCIM.Provisioning.Setup.msi' -Algorithm SHA256 | ForEach-Object { $_.Hash }
(Get-Item 'C:\Temp\scim\Microsoft.SCIM.Provisioning.Setup.msi').VersionInfo | Format-List FileVersion,ProductVersion,ProductName
"== installed products"
foreach($k in 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'){ Get-ItemProperty $k -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match 'Provisioning|Sync|SCIM' } | ForEach-Object { "$($_.DisplayName) | $($_.DisplayVersion) | $($_.PSChildName)" } }
"== agent exe"
(Get-CimInstance Win32_Service | Where-Object {$_.Name -match 'Provisioning|AADConnect'}) | ForEach-Object { "$($_.Name) $($_.State) $($_.PathName)" }
"== dll"
cmd /c dir /a /b "C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\*pap*" 2>&1
cmd /c dir /a /b "C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\x64" 2>&1 | findstr /i "pap"
"DONE"