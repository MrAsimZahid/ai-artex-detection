$ErrorActionPreference='SilentlyContinue'
"whoami: " + (whoami)
"== AD computers =="
(Get-ADComputer -Filter * | Select-Object -ExpandProperty Name) -join ','
"== AZUREAD objects =="
Get-ADObject -Filter {Name -like '*AZUREAD*'} -Properties * | ForEach-Object { "{0} | {1} | kv={2} | created={3}" -f $_.Name,$_.DistinguishedName,$_.'msDS-KeyVersionNumber',$_.Created }
"== sso computer detail =="
Get-ADComputer 'AZUREADSSOACC$' -Properties * | Format-List Name,DistinguishedName,ObjectClass,msDS-KeyVersionNumber,ServicePrincipalNames,OperatingSystem,Description | Out-String -Width 200
"== ADFS svc =="
Get-Service adfssrv,AzureADConnect*,ADSync* | ForEach-Object { "{0} {1} {2}" -f $_.Name,$_.Status,$_.StartType }
"== AADInternals module =="
(Get-Module -ListAvailable AADInternals | Select-Object -First 1 Name,Version | Out-String).Trim()
"== egress 443 to login =="
(Test-NetConnection login.microsoftonline.com -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded
"== PSGallery reachable =="
(Test-NetConnection www.powershellgallery.com -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded
"done"