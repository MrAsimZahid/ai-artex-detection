$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$f="$d\Trace\AzureADConnectProvisioningAgent_20261206_6c6458e2-4e8c-4a27-bb47-a1db3f2069e5.log"
$c=Get-Content $f
foreach($p in @('is now online','now offline','denied','401','Forbidden','renewTrust','RenewTrust','ConnectorRegistration','Register','Bootstrap succeeded','Token','Unauthorized')){
  $m=$c | Select-String -Pattern $p -SimpleMatch
  "$p => $($m.Count)"
}
"== first lines with denied/401/Forbidden"
($c | Select-String -Pattern 'denied|401|Forbidden|Unauthorized') | Select-Object -First 3 | ForEach-Object { $_.LineNumber.ToString()+' '+$_.Line.Substring(0,[Math]::Min(150,$_.Line.Length)) }
"== first & last timestamps"; $c | Select-String -Pattern '^\[2' | Select-Object -First 1 | ForEach-Object { $_.Line }; $c | Select-String -Pattern '^\[2' | Select-Object -Last 1 | ForEach-Object { $_.Line }
"DONE"