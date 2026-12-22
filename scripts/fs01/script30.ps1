$i='C:\ProgramData\Package Cache\{CE0F9B40-045D-403B-A96F-E930B9EA994C}\AADConnectProvisioningAgent.Installer.exe'
New-Item -ItemType Directory -Path 'C:\Temp\pk' -Force | Out-Null
Set-Location C:\Temp\pk
cmd /c "C:\Windows\system32\tar.exe -xf `"$i`"" 2>&1
"== files"
Get-ChildItem C:\Temp\pk -Recurse -Force | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== pap search"
Get-ChildItem C:\Temp\pk -Recurse -File | ForEach-Object { try { $a=[System.Text.Encoding]::ASCII.GetString([System.IO.File]::ReadAllBytes($_.FullName)); if($a.Contains('pap_connector')){ "HIT $($_.FullName)" } } catch {} }
"DONE"