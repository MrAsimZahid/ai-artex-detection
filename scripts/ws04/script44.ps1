$ErrorActionPreference='Continue'
net use F: \\10.10.1.10\F$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-Null
net use Z: \\10.10.1.10\C$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-Null
$base='F:\SYSVOL\sysvol\corp.mizanchain.com'
"=== ALLFILES"
Get-ChildItem $base -Recurse -File -Force -ErrorAction SilentlyContinue | Select -First 150 FullName,Length | Format-Table -Auto | Out-String -Width 240
"=== GPP"
foreach($f in Get-ChildItem $base -Recurse -File -Include *.xml -ErrorAction SilentlyContinue){ $m=Select-String -Path $f.FullName -Pattern 'cpassword' -SimpleMatch -ErrorAction SilentlyContinue; if($m){ "FILE "+$f.FullName; ($m.Line -replace '\s+',' ' | Select -First 3) } }
"=== SCRIPT_CONTENT"
Get-ChildItem "$base\scripts" -Recurse -File -ErrorAction SilentlyContinue | ForEach-Object { "FILE " + $_.FullName + " (" + $_.Length + ")"; Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue | Select-Object -First 1 }
"=== BOOT_HEAD"
$b = Get-Content 'Z:\AzureData\bootstrap.ps1' -Raw
$b.Substring(0, [Math]::Min(2500,$b.Length))
"=== BOOT_TAIL"
$b.Substring([Math]::Max(0,$b.Length-2500))