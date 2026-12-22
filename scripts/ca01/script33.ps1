$ErrorActionPreference='Continue'
"=== NEG389"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',389)
 $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id)
 $c.SessionOptions.ProtocolVersion=3
 $c.AuthType=[System.DirectoryServices.Protocols.AuthType]::Negotiate
 $c.Timeout=20
 $c.Bind()
 "BIND OK"
 $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
 $resp = $c.SendRequest($req)
 "SEARCH count=" + $resp.Entries.Count
} catch { "ERR: " + $_.Exception.Message + " | INNER: " + $_.Exception.InnerException.Message }
"=== DE_SECURE"
try{
 $e=New-Object System.DirectoryServices.DirectoryEntry('LDAP://10.10.1.10/DC=corp,DC=mizanchain,DC=com')
 $e.AuthenticationType=[System.DirectoryServices.AuthenticationTypes]::Secure
 $e.Username='corp.mizanchain.com\svc_settle'; $e.Password='<svc_settle password>'
 $s=New-Object System.DirectoryServices.DirectorySearcher($e)
 $s.Filter='(objectClass=user)'; $s.PageSize=5
 "found=" + $s.FindAll().Count
} catch { "ERR2: " + $_.Exception.Message + " | " + $_.Exception.InnerException.Message }
"=== NETUSE_Z"
net use Z: \\10.10.1.10\SYSVOL /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
"dir:"; (Get-ChildItem 'Z:\sysvol\corp.mizanchain.com' -ErrorAction SilentlyContinue | Select Name | Out-String)
"=== FS01"
net use Y: \\10.10.1.15\Treasury /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
(Get-ChildItem 'Y:\' -ErrorAction SilentlyContinue | Select -First 5 Name | Out-String)
"=== SESSIONS"; (net use 2>&1 | Out-String)