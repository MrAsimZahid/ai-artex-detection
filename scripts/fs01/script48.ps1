$ErrorActionPreference='Continue'
"=== SHARES_LOCAL"; (net share 2>&1 | Out-String)
"=== NETUSER"; (net user /domain 2>&1 | Select-Object -First 15 | Out-String)
"=== NETGROUP"; (net group /domain 2>&1 | Select-Object -First 25 | Out-String)
"=== DSQUERY"; (cmd /c "where dsquery" 2>&1 | Out-String)
"=== 3268"
foreach($p in 389,3268,3269,636){ "port $p : " + (Test-NetConnection 10.10.1.10 -Port $p -WarningAction SilentlyContinue).TcpTestSucceeded }
"=== LDP3268"
try{
 Add-Type -AssemblyName System.DirectoryServices.Protocols
 foreach($pp in 3268,3269,389){
 try{
  $id = New-Object System.DirectoryServices.Protocols.LdapDirectoryIdentifier('10.10.1.10',$pp)
  $cred = New-Object System.Net.NetworkCredential('svc_settle','<svc_settle password>','corp.mizanchain.com')
  $c = New-Object System.DirectoryServices.Protocols.LdapConnection($id,$cred,[System.DirectoryServices.Protocols.AuthType]::Basic)
  if($pp -eq 636 -or $pp -eq 3269){ $c.SessionOptions.SecureSocketLayer=$true }
  $c.SessionOptions.ProtocolVersion=3; $c.Timeout=10
  $c.Bind(); "port $pp BIND OK"
  $req = New-Object System.DirectoryServices.Protocols.SearchRequest('DC=corp,DC=mizanchain,DC=com','(objectClass=user)',[System.DirectoryServices.Protocols.SearchScope]::Subtree,'sAMAccountName')
  "port $pp count=" + $c.SendRequest($req).Entries.Count
 } catch { "port $pp ERR: " + $_.Exception.Message }
 }
} catch { "outer " + $_.Exception.Message }
"=== SYSVOL_ERR"
(Get-ChildItem '\\10.10.1.10\SYSVOL\sysvol' -ErrorAction Continue 2>&1 | Select -First 6 | Out-String)
"=== SYSVOL_BAK"
(Get-ChildItem '\\10.10.1.10\SYSVOL' -ErrorAction Continue 2>&1 | Select -First 6 | Out-String)