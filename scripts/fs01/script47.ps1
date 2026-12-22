$ErrorActionPreference='Continue'
"who=$(whoami) host=$(hostname)"
"=== VIEW_DC01"; (net view \\10.10.1.10 2>&1 | Out-String)
"=== UNC"
(Get-ChildItem '\\10.10.1.10\SYSVOL\sysvol\corp.mizanchain.com' -ErrorAction SilentlyContinue | Select Name | Out-String)
"=== LDP"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',636)
 $cred = New-Object System.Net.NetworkCredential('svc_settle','<svc_settle password>','corp.mizanchain.com')
 $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,[System.DirectoryServices.Protocols.AuthType]::Basic)
 $c.SessionOptions.SecureSocketLayer=$true; $c.SessionOptions.ProtocolVersion=3; $c.Timeout=20
 $c.Bind(); "BIND OK"
 $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
 "count=" + $c.SendRequest($req).Entries.Count
} catch { "ERR: " + $_.Exception.Message }
"=== FS_SHARES"
foreach($s in 'IT','Projects','Finance','HR','Treasury'){ "--- $s"; (Get-ChildItem "\\10.10.1.15\$s" -ErrorAction SilentlyContinue | Select -First 25 Name,Length,Mode | Out-String -Width 200) }
"=== IT_RECURSE"
Get-ChildItem '\\10.10.1.15\IT' -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select -First 120 FullName,Length | Out-String -Width 220