$m='C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\UpdaterAgentSetup\AzureADConnectAgentUpdaterInstaller.msi'
New-Item -ItemType Directory -Path 'C:\Temp\upd' -Force | Out-Null
$p=Start-Process msiexec.exe -ArgumentList "/a `"$m`" /qn TARGETDIR=C:\Temp\upd" -Wait -PassThru
"rc=$($p.ExitCode)"
"== pap files"; Get-ChildItem C:\Temp\upd -Recurse -File | Where-Object {$_.Name -match 'pap_connector'} | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== dll count"; (Get-ChildItem C:\Temp\upd -Recurse -File -Filter '*.dll' | Measure-Object).Count
"DONE"