$ErrorActionPreference='SilentlyContinue'
whoami; hostname
Get-PSDrive C | Select-Object Used,Free | Format-List
$dirs='C:\Backups','C:\Finance','C:\HR','C:\Projects'
foreach($d in $dirs){ "### $d"; if(Test-Path $d){ $f=Get-ChildItem -LiteralPath $d -Recurse -Force -File; "count="+$f.Count+" bytes="+($f|Measure-Object Length -Sum).Sum; $f | Sort-Object FullName | Select-Object -First 120 | ForEach-Object { "{0}`t{1}`t{2}" -f $_.FullName,$_.Length,$_.LastWriteTime.ToString('s') } } else { "MISSING" } }