hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
echo "== dns servers"; (Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object {$_.ServerAddresses}).ServerAddresses -join ','
foreach($n in @('provisioningapi.microsoftonline.com','aadapms.com','login.microsoftonline.com','graph.microsoft.com')){
  $ip=(Resolve-DnsName $n -Type A -Server 168.63.129.16 -ErrorAction SilentlyContinue | Where-Object {$_.IPAddress} | Select-Object -First 1).IPAddress
  $ip2=(Resolve-DnsName $n -Type A -ErrorAction SilentlyContinue | Where-Object {$_.IPAddress} | Select-Object -First 1).IPAddress
  "$n azureDNS=$ip sysDNS=$ip2"
}
echo "== restart"; Restart-Service AADConnectProvisioningAgent -Force -ErrorAction Continue; Start-Sleep -Seconds 25
(Get-Service AADConnectProvisioningAgent).Status
$f=Get-ChildItem "$d\Trace\*.log" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
echo "== newest trace $($f.Name) size $($f.Length)"
Get-Content $f.FullName -Tail 60 | Select-String -Pattern 'Endpoint|Error|Exception|denied|Bootstrap|WebSocket' | Select-Object -First 25
echo DONE