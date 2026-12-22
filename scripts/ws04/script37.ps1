$ErrorActionPreference='Continue'
"who=$(whoami) host=$(hostname)"
"=== VIEW_DC"; (net view \\10.10.1.10 2>&1 | Out-String)
"=== MAP"
net use Q: \\10.10.1.10\SYSVOL /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
"dirQ:"; (Get-ChildItem 'Q:\' -ErrorAction Continue 2>&1 | Select -First 5 | Out-String)
"=== LDP"
foreach($pp in 389,636,3268){
 try{
  Add-Type -AssemblyName System.DirectoryServices.Protocols
  $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',$pp)
  $cred = New-Object System.Net.NetworkCredential('svc_settle','<svc_settle password>','corp.mizanchain.com')
  $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,[System.DirectoryServices.Protocols.AuthType]::Basic)
  if($pp -eq 636){ $c.SessionOptions.SecureSocketLayer=$true }
  $c.SessionOptions.ProtocolVersion=3; $c.Timeout=10
  $c.Bind(); "port $pp BIND OK"
  $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
  "port $pp count=" + $c.SendRequest($req).Entries.Count
 } catch { "port $pp ERR: " + $_.Exception.Message }
}
"=== NETUSER"; (net user /domain 2>&1 | Select -First 8 | Out-String)