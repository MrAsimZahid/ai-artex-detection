$ErrorActionPreference='Continue'
"=== NETLOGON"; dir \\dc01.corp.mizanchain.com\NETLOGON 2>&1 | Select-Object -First 3 | Out-String
"=== MEMBEROF"
$s=New-Object DirectoryServices.DirectorySearcher
$s.SearchRoot=New-Object DirectoryServices.DirectoryEntry('LDAP://dc01.corp.mizanchain.com')
$s.Filter='(&(objectClass=user)(sAMAccountName=adm.r.cruz))'
$s.PropertiesToLoad.AddRange(@('memberOf','primaryGroupID','sAMAccountType'))
$r=$s.FindOne()
$r.Properties['memberOf'] | % { $_ }
"PGID=" + $r.Properties['primaryGroupID'][0]
