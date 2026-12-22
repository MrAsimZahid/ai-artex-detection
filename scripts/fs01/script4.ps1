$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
"== trustsettings"; Get-Content "$d\Config\TrustSettings.xml"
"== dns renewtrust"; Resolve-DnsName his-nam1-eus1.renewtrust.msappproxy.net -ErrorAction SilentlyContinue | Select-Object -First 2 | ForEach-Object { "$($_.Type) $($_.IPAddress)$($_.NameHost)" }
$f="$d\Trace\AzureADConnectProvisioningAgent_20261206_6c6458e2-4e8c-4a27-bb47-a1db3f2069e5.log"
if(Test-Path $f){ $c=Get-Content $f; "biglog lines=$($c.Count)"; $m=$c | Select-String -Pattern 'is now online|now offline|denied|Web socket exception|Endpoints|sync cycle|SyncCycle|Start-ADSync' ; "matches=$($m.Count)"; $m | Select-Object -Last 12 | ForEach-Object { $_.Line.Substring(0,[Math]::Min(160,$_.Line.Length)) } }
"DONE"