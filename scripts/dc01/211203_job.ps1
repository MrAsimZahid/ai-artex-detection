$ErrorActionPreference='Continue'
$s=New-Object DirectoryServices.DirectorySearcher
$s.SearchRoot=New-Object DirectoryServices.DirectoryEntry('LDAP://dc01.corp.mizanchain.com')
$s.Filter='(&(objectClass=user)(sAMAccountName=adm.r.cruz))'
$s.PropertiesToLoad.AddRange(@('memberOf','primaryGroupID','sAMAccountType','userAccountControl'))
$r=$s.FindOne()
"PGID=" + $r.Properties['primaryGroupID'][0] + " UAC=" + $r.Properties['userAccountControl'][0]
$r.Properties['memberOf'] | % { $_ }