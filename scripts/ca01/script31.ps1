$ErrorActionPreference='Continue'
"whoami: $(whoami)"
"host: $(hostname)"
(Get-WmiObject Win32_ComputerSystem | Select Domain,PartOfDomain | Out-String)
"=== DCLOOKUP"
& nltest /dsgetdc:corp.mizanchain.com 2>&1 | Out-String
"=== TCP389"; (Test-NetConnection dc01.corp.mizanchain.com -Port 389 -WarningAction SilentlyContinue | Select ComputerName,RemoteAddress,TcpTestSucceeded | Out-String)
"=== TCP636"; (Test-NetConnection dc01.corp.mizanchain.com -Port 636 -WarningAction SilentlyContinue | Select TcpTestSucceeded | Out-String)
"=== NETUSE"
net use \\dc01.corp.mizanchain.com\SYSVOL /user:corp.mizanchain.com\svc_settle '<svc_settle password>' 2>&1 | Out-String
"dir:"; (Get-ChildItem '\\dc01.corp.mizanchain.com\SYSVOL\sysvol' -ErrorAction SilentlyContinue | Select Name | Out-String)
"=== LDAPTEST"
try {
 $e=New-Object System.DirectoryServices.DirectoryEntry('LDAP://dc01.corp.mizanchain.com/DC=corp,DC=mizanchain,DC=com','corp.mizanchain.com\svc_settle','<svc_settle password>')
 "dn=" + $e.DistinguishedName
 $s=New-Object System.DirectoryServices.DirectorySearcher($e)
 $s.Filter='(objectClass=user)'; $s.PageSize=5
 "found=" + $s.FindAll().Count
} catch { "LDAPERR: " + $_.Exception.Message + " | " + $_.Exception.InnerException.Message }