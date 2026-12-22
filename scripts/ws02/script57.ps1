$ErrorActionPreference='SilentlyContinue'
"MK=" + (Test-Path C:\Temp\mk.exe)
"DIRS:"; Get-ChildItem C:\Temp\loot\ws02 -Directory | % { $_.Name }
"TOP:"; Get-ChildItem C:\Temp\loot\ws02 -File | % { "$($_.Length)|$($_.Name)" }
"ODSET:"; Get-ChildItem C:\Temp\loot\ws02\OneDriveLocal\settings -Directory | % { $_.Name }
"PROT:"; Get-ChildItem C:\Temp\loot\ws02 -Recurse -File | ? { $_.FullName -match 'Protect_|Credential|Vault' } | % { "$($_.Length)|$($_.Name)" }
"EDGEF:"; Get-ChildItem C:\Temp\loot\ws02 -File | ? { $_.Name -match 'Edge|Google|Local_State|Login|Cookies|NTUSER|Preferences|Web_Data' } | % { "$($_.Length)|$($_.Name)" }
