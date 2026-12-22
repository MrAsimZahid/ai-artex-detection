hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
echo "== endpoints file now"; Get-ChildItem "$d\Endpoints" -Force -ErrorAction SilentlyContinue | ForEach-Object { "$($_.Name) $($_.Length)" }
echo "== config hosts"; Select-String -Path "$d\AADConnectProvisioningAgent.exe.config" -Pattern 'http|servicebus|proxy|endpoint' -AllMatches | ForEach-Object { $_.Line.Trim() } | Select-Object -First 30
echo "== resolve more"; foreach($n in @('provisioningapi.microsoftonline.com','aadapms.com','his-sb-hisgeneral-nam-eus1.servicebus.windows.net','servicebus.windows.net','login.windows.net','aadcdn.msftauth.net')){
  $a=Resolve-DnsName $n -ErrorAction SilentlyContinue | Select-Object -First 3
  if($a){ $a | ForEach-Object { "$n -> $($_.Type) $($_.IPAddress)$($_.NameHost)" } } else { "$n -> NORESULT" }
}
echo "== connect test"; foreach($n in @('his-sb-hisgeneral-nam-eus1.servicebus.windows.net','aadapms.com')){ $r=Test-NetConnection $n -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue; "$n :443 $r" }
echo DONE