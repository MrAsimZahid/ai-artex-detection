$ErrorActionPreference='SilentlyContinue'
foreach($f in 'C:\Temp\loot\ws02\mimi\lsass.dmp','C:\Temp\loot\ws02\mimi\hives\SAM','C:\Temp\loot\ws02\mimi\hives\SYSTEM','C:\Temp\loot\ws02\mimi\hives\SECURITY'){ if(Test-Path $f){ "FOUND $((Get-Item $f).Length) $f" } else { "MISSING $f" } }
"=== TOP"; Get-ChildItem C:\Temp\loot\ws02 | % { "$($_.PSIsContainer)|$($_.Name)" }
"=== MIMI"; Get-ChildItem C:\Temp\loot\ws02\mimi -Recurse -EA 0 | % { "$($_.Length)|$($_.Name)" }
"=== PROT"; Get-ChildItem 'C:\Temp\loot\ws02' -Recurse -File -EA 0 | ? { $_.Name -match 'Protect_|Credential|NTUSER|Terminal|vsch|vcrd|vpol' } | % { "$($_.Length)|$($_.FullName)" }
"=== PROCS"; Get-Process | ? {$_.SessionId -ne 0} | Select -First 15 -Property Id,SessionId,ProcessName | Format-Table -AutoSize | Out-String
