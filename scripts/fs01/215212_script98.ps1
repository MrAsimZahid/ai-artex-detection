"== msi in extract"; Get-ChildItem C:\Temp\scim -Recurse -File -Filter '*.msi' | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== updater log lines"; $u='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace\AzureADConnectAgentUpdaterInstaller-20261205-090240.log'
$c=Get-Content $u -ErrorAction SilentlyContinue
"lines=$($c.Count)"
$c | Select-String -Pattern 'pap_connector|rollback|failed|error|copy|version|package' | Select-Object -Last 25 | ForEach-Object { $_.Line.Substring(0,[Math]::Min(180,$_.Line.Length)) }
"== updater dir"; Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\UpdaterAgentSetup' -Recurse -File | ForEach-Object { $_.Name }
"DONE"