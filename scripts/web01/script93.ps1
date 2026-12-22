$ErrorActionPreference='SilentlyContinue'
$f=Get-ChildItem 'C:\ProgramData\MizanChain' -Recurse -Force -File
"count="+$f.Count+" bytes="+($f|Measure-Object Length -Sum).Sum
$f | Sort-Object FullName | ForEach-Object { "{0}`t{1}" -f $_.FullName,$_.Length }