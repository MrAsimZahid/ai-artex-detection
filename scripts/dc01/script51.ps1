$ErrorActionPreference='Continue'
Import-Module ActiveDirectory
"AD module: " + ((Get-Module ActiveDirectory).Version)
"== computers (all) =="
(Get-ADComputer -Filter * -Properties OperatingSystem | ForEach-Object { $_.Name }) -join ','
"== AZUREAD* =="
Get-ADObject -Filter {Name -like '*AZUREAD*'} -Properties * | ForEach-Object { "{0} | {1} | kv={2}" -f $_.Name,$_.DistinguishedName,$_.'msDS-KeyVersionNumber' }
"== sso detail =="
Get-ADComputer 'AZUREADSSOACC$' -Properties * -ErrorAction SilentlyContinue | Format-List Name,DistinguishedName,msDS-KeyVersionNumber,ServicePrincipalNames,Description | Out-String -Width 200
"== LSA secret names for SSO =="
$l = & 'C:\Windows\System32\reg.exe' query 'HKLM\SECURITY\Policy\Secrets' 2>&1; ($l | Select-String 'AZUREADSSO')
"== install AADInternals =="
try { Install-Module AADInternals -Scope AllUsers -Force -AllowClobber -ErrorAction Stop; 'installed' } catch { 'install err: ' + $_.Exception.Message }
(Get-Module -ListAvailable AADInternals | Select-Object -First 1 Name,Version | Out-String).Trim()
"done"