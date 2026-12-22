$ErrorActionPreference='SilentlyContinue'
$s=New-Object System.DirectoryServices.DirectorySearcher
$s.SearchRoot=New-Object System.DirectoryServices.DirectoryEntry('LDAP://dc01.corp.mizanchain.com')
$s.Filter='(&(objectClass=computer)(userAccountControl:1.2.840.113556.1.4.803:=524288))'
$s.PageSize=100
$s.PropertiesToLoad.AddRange(@('dNSHostName','sAMAccountName','operatingSystem'))
$r=$s.FindAll()
"count=$($r.Count)"
foreach($x in $r){ $x.Properties['dNSHostName'] -join ',' ; $x.Properties['sAMAccountName'] -join ',' }