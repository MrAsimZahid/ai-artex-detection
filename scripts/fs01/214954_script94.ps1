$m='C:\ProgramData\Package Cache\{09BF923B-CBE8-4E80-BD38-9FB5EA4B0B8B}v1.1.2509.0\Microsoft.SCIM.Provisioning.Setup.msi'
"msi exists $(Test-Path $m)"
"== extract"
New-Item -ItemType Directory -Path 'C:\Temp\scim' -Force | Out-Null
$p=Start-Process msiexec.exe -ArgumentList "/a `"$m`" /qn TARGETDIR=C:\Temp\scim" -Wait -PassThru
"rc=$($p.ExitCode)"
"== extracted dlls"; cmd /c dir /a /s /b C:\Temp\scim\*pap_connector* 2>$null
"== total files"; (Get-ChildItem C:\Temp\scim -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
"DONE"