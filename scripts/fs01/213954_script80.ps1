hostname
$d='C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent'
$e=Join-Path $d 'Endpoints'
echo "== dir exists base=$(Test-Path $d) endpoints=$(Test-Path $e)"
echo "== base acl"; (Get-Acl $d).Access | ForEach-Object { $_.IdentityReference.ToString()+' | '+$_.FileSystemRights+' | '+$_.AccessControlType }
if(Test-Path $e){ echo "== ep acl"; (Get-Acl $e).Access | ForEach-Object { $_.IdentityReference.ToString()+' | '+$_.FileSystemRights+' | '+$_.AccessControlType } }
echo "== gmsa sid"; try{(New-Object System.Security.Principal.NTAccount('corp.mizanchain.com\pGMSA_59e1fd0b$')).Translate([System.Security.Principal.SecurityIdentifier]).Value}catch{$_.Exception.Message}
echo "== proc"; Get-CimInstance Win32_Process -Filter "Name='AADConnectProvisioningAgent.exe'" | ForEach-Object { $o=$_.GetOwner(); "$($_.ProcessId) $($o.Domain)\$($o.User)" }
echo "== base owner"; (Get-Acl $d).Owner
echo DONE