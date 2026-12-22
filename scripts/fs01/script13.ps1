$src='C:\ProgramData\Package Cache\{09BF923B-CBE8-4E80-BD38-9FB5EA4B0B8B}v1.1.2509.0\Microsoft.SCIM.Provisioning.Setup.msi'
"exists " + (Test-Path $src) + " size " + (Get-Item $src).Length
New-Item -ItemType Directory -Path 'C:\Temp\scim3' -Force | Out-Null
$p=Start-Process msiexec.exe -ArgumentList "/a `"$src`" /qn TARGETDIR=C:\Temp\scim3" -Wait -PassThru
"rc=$($p.ExitCode)"
"== pap in cache-msi extract"
Get-ChildItem C:\Temp\scim3 -Recurse -File -ErrorAction SilentlyContinue | Where-Object {$_.Name -match 'pap_|connector_lib|rust'} | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== total files"; (Get-ChildItem C:\Temp\scim3 -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
"== agent dir tree (top)"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Force | ForEach-Object { "$($_.Mode) $($_.Name) $($_.Length)" }
"DONE"