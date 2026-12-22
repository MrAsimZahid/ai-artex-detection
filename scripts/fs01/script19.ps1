$files=@(
 'C:\ProgramData\Package Cache\{CE0F9B40-045D-403B-A96F-E930B9EA994C}\AADConnectProvisioningAgent.Installer.exe',
 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\AADConnectProvisioningAgent.exe',
 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent\AADConnectProvisioningAgent.Runtime.dll'
)
foreach($f in $files){
  $b=[System.IO.File]::ReadAllBytes($f)
  $s=[System.Text.Encoding]::ASCII.GetString($b)
  "$([System.IO.Path]::GetFileName($f)) len=$($b.Length) papcount=$(([regex]::Matches($s,'pap_connector')).Count) rustcount=$(([regex]::Matches($s,'rust_')).Count)"
  $idx=$s.IndexOf('pap_connector')
  if($idx -ge 0){ "  ctx: " + $s.Substring([Math]::Max(0,$idx-60),140).Replace("`0",".") }
}
"DONE"