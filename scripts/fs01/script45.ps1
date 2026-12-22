$ErrorActionPreference='Continue'
$f='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace\AzureADConnectProvisioningAgent_20261206_126d757e-9836-4145-bf77-ac1cc2ad4954.log'
"size=$((Get-Item $f).Length) mtime=$((Get-Item $f).LastWriteTimeUtc.ToString('HH:mm:ss'))"
"== pap"
Select-String -Path $f -Pattern 'pap_connector|Unable to load|RustEventLogger' | Select -Last 5 | % { $_.LineNumber.ToString()+': '+$_.Line }
"== relay"
Select-String -Path $f -Pattern 'Listener for|relay|Relay|WebSocket|online|fault' | Select -Last 25 | % { $_.LineNumber.ToString()+': '+$_.Line }
"== tail"
Get-Content $f -Tail 15
"== procs"
Get-Process | Where-Object { $_.ProcessName -match 'AAD|Azure|Connector' } | Select ProcessName,Id,StartTime | Format-Table -AutoSize | Out-String
"DONE"
