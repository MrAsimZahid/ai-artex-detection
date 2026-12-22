$ErrorActionPreference='Continue'
Add-Type -AssemblyName System.DirectoryServices.Protocols
function T($name,$port,$auth,$user,$pass,$ssl){
 try{
  $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',$port)
  if($user){ $cred = New-Object System.Net.NetworkCredential($user,$pass,'corp.mizanchain.com'); $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,$auth) }
  else { $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$null,$auth) }
  if($ssl){ $c.SessionOptions.SecureSocketLayer=$true }
  $c.SessionOptions.ProtocolVersion=3; $c.Timeout=8; $c.AutoBind=$false
  $c.Bind()
  $r = New-Object System.DirectoryServices.Protocols.SearchRequest('','(objectClass=*)',[System.DirectoryServices.Protocols.SearchScope]::Base,'namingContexts')
  $resp=$c.SendRequest($r)
  "$name OK entries=$($resp.Entries.Count)"
  $c.Dispose()
 } catch { "$name ERR " + $_.Exception.GetType().Name + ": " + $_.Exception.Message }
}
T 'anon389' 389 ([System.DirectoryServices.Protocols.AuthType]::Anonymous) $null $null $false
T 'bad389' 389 ([System.DirectoryServices.Protocols.AuthType]::Basic) 'svc_settle' 'WRONGpw1!' $false
T 'good389' 389 ([System.DirectoryServices.Protocols.AuthType]::Basic) 'svc_settle' '<svc_settle password>' $false
T 'good636' 636 ([System.DirectoryServices.Protocols.AuthType]::Basic) 'svc_settle' '<svc_settle password>' $true
T 'neg389' 389 ([System.DirectoryServices.Protocols.AuthType]::Negotiate) $null $null $false
"=== TIME"
(w32tm /stripchart /computer:10.10.1.10 /samples:2 /dataonly 2>&1 | Out-String)
"=== EPM"
(Get-Command rpcping -ErrorAction SilentlyContinue | Out-String)