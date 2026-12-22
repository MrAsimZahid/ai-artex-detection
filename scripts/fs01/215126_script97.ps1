$a='C:\Program Files\Microsoft Azure AD Connect Provisioning Agent'
$an=Get-ChildItem $a -Recurse -File | ForEach-Object { $_.Name }
$bn=Get-ChildItem C:\Temp\scim -Recurse -File | ForEach-Object { $_.Name }
"appfiles=$($an.Count) m difiles=$($bn.Count)"
$miss=$bn | Where-Object { $an -notcontains $_ } | Sort-Object -Unique
"missing_count=$($miss.Count)"
$miss -join ';'
"== pap anywhere in extract"; Get-ChildItem C:\Temp\scim -Recurse -File | Where-Object {$_.Name -match 'pap'} | ForEach-Object { $_.FullName }
"DONE"