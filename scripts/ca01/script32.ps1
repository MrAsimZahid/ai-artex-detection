$ErrorActionPreference='Continue'
"=== SMB445"; (Test-NetConnection 10.10.1.10 -Port 445 -WarningAction SilentlyContinue | Select TcpTestSucceeded | Out-String)
"=== NETUSE_IP"
net use \\10.10.1.10\SYSVOL /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
"dirIP:"; (Get-ChildItem '\\10.10.1.10\SYSVOL\sysvol' -ErrorAction SilentlyContinue | Select Name | Out-String)
"=== LDPCONN"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',636)
 $cred = New-Object System.Net.NetworkCredential('svc_settle','<svc_settle password>','corp.mizanchain.com')
 $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,[System.DirectoryServices.Protocols.AuthType]::Basic)
 $c.SessionOptions.SecureSocketLayer=$true
 $c.SessionOptions.ProtocolVersion=3
 $c.Timeout=30
 $c.Bind()
 "BIND OK"
 $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
 $resp = $c.SendRequest($req)
 "SEARCH count=" + $resp.Entries.Count
} catch { "LDPERR: " + $_.Exception.Message + " | INNER: " + $_.Exception.InnerException.Message }