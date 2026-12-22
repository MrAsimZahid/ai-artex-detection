$ErrorActionPreference='Continue'
"=== USEV_ADM"
net use S: \\10.10.1.10\SYSVOL /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
"dirS:"; (Get-ChildItem S:\ -ErrorAction Continue 2>&1 | Select -First 8 | Out-String)
"=== ADMIN_ADM"
net use A: \\10.10.1.10\ADMIN$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-String
"dirA:"; (Get-ChildItem A:\ -ErrorAction Continue 2>&1 | Select -First 5 | Out-String)
"=== LDP_ADM"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',636)
 $cred = New-Object System.Net.NetworkCredential('adm.r.cruz','<adm.r.cruz password set with net user>','corp.mizanchain.com')
 $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,[System.DirectoryServices.Protocols.AuthType]::Basic)
 $c.SessionOptions.SecureSocketLayer=$true; $c.SessionOptions.ProtocolVersion=3; $c.Timeout=15
 $c.Bind(); "BIND OK"
 $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
 "count=" + $c.SendRequest($req).Entries.Count
} catch { "ERR: " + $_.Exception.Message }