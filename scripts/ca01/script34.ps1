$ErrorActionPreference='Continue'
"=== LDP_FQDN_SSL"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('dc01.corp.mizanchain.com',636)
 $cred = New-Object System.Net.NetworkCredential('svc_settle','<svc_settle password>','corp.mizanchain.com')
 $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,[System.DirectoryServices.Protocols.AuthType]::Basic)
 $c.SessionOptions.SecureSocketLayer=$true; $c.SessionOptions.ProtocolVersion=3; $c.Timeout=20
 $c.Bind(); "BIND OK"
 $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
 "count=" + $c.SendRequest($req).Entries.Count
} catch { "ERR: " + $_.Exception.Message }
"=== LDP_FQDN_NEG"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('dc01.corp.mizanchain.com',389)
 $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id)
 $c.SessionOptions.ProtocolVersion=3; $c.AuthType=[System.DirectoryServices.Protocols.AuthType]::Negotiate; $c.Timeout=20
 $c.Bind(); "BIND OK"
} catch { "ERR: " + $_.Exception.Message }
"=== PSDRIVE"
$sec=ConvertTo-SecureString '<svc_settle password>' -AsPlainText -Force
$cr=New-Object System.Management.Automation.PSCredential('corp.mizanchain.com\svc_settle',$sec)
try{ New-PSDrive -Name S -PSProvider FileSystem -Root '\\dc01.corp.mizanchain.com\SYSVOL' -Credential $cr -ErrorAction Stop | Out-Null; "PSDRIVE OK"; (Get-ChildItem 'S:\sysvol\corp.mizanchain.com' | Select Name | Out-String) } catch { "ERR: "+$_.Exception.Message }
"=== VIEW_DC01"; (net view \\dc01.corp.mizanchain.com 2>&1 | Out-String)
"=== VIEW_FS01"; (net view \\10.10.1.15 2>&1 | Out-String)