$ErrorActionPreference='SilentlyContinue'
foreach($w in 'ws02','ws03'){
 "### $w"
 $L="C:\Temp\loot\$w"
 Get-ChildItem $L -Recurse -File | % { "$($_.Length)|$($_.FullName.Substring($L.Length+1))" } | Sort-Object
 "### EDGE"; Get-ChildItem "$L" -Recurse -File | ? { $_.Name -match 'Local State|Login Data|Cookies' } | % { "$($_.Length)|$($_.Name)" }
 "### MIMI"; Get-ChildItem C:\Temp -Filter '*.kirbi' | % { "$($_.Length)|$($_.Name)" }
 "### DISK"; (Get-PSDrive C).Free
}
