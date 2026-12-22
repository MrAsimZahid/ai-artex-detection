hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$sid='S-1-5-21-2125119760-3374649821-188723107-1143'
echo "== proc owner"; Get-CimInstance Win32_Process -Filter "Name='AADConnectProvisioningAgent.exe'" | ForEach-Object { $r=Invoke-CimMethod -InputObject $_ -MethodName GetOwner; "pid=$($_.ProcessId) owner=$($r.Domain)\$($r.User)" }
echo "== svc startname"; (Get-CimInstance Win32_Service -Filter "Name='AADConnectProvisioningAgent'").StartName
$e=Join-Path $d 'Endpoints'
echo "== create dir"; if(-not (Test-Path $e)){ New-Item -ItemType Directory -Path $e -Force | Out-Null; echo created } else { echo exists }
try{ $ssid=(New-Object System.Security.Principal.NTAccount('NT SERVICE\AADConnectProvisioningAgent')).Translate([System.Security.Principal.SecurityIdentifier]).Value }catch{ $ssid='' }
echo "== acl grant svc=$ssid"; icacls "$e" /grant "*${sid}:(OI)(CI)F" 2>&1
if($ssid){ icacls "$e" /grant "*${ssid}:(OI)(CI)F" 2>&1 }
icacls "$d" /grant "*${sid}:(OI)(CI)F" 2>&1 | Select-Object -Last 2
echo "== ep acl now"; (Get-Acl $e).Access | ForEach-Object { $_.IdentityReference.ToString()+' | '+$_.FileSystemRights+' | '+$_.AccessControlType }
echo "== dns"; (Resolve-DnsName provisioningapi.microsoftonline.com -Type A -ErrorAction SilentlyContinue | Select-Object -First 2).IPAddress
echo "== egress"; Test-NetConnection provisioningapi.microsoftonline.com -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue; Test-NetConnection login.microsoftonline.com -Port 443 -InformationLevel Quiet -WarningAction SilentlyContinue
echo DONE