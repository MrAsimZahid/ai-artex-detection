$ErrorActionPreference='SilentlyContinue'
"=== MK"; if(Test-Path C:\Temp\mk.exe){ "mk " + (Get-Item C:\Temp\mk.exe).Length } else { 'NO_MK' }
"=== LOOTDIRS"; Get-ChildItem C:\Temp\loot\ws02 -Directory | Select Name | Out-String
"=== CORE"; Get-ChildItem C:\Temp\loot\ws02 -File | Select Length,Name | Format-Table -AutoSize | Out-String
"=== PROTECT"; Get-ChildItem C:\Temp\loot\ws02 -Recurse -File -Include *Protect* -EA 0 | Select Length,FullName | Out-String
"=== LIST"; (Get-ChildItem C:\Temp\loot\ws02 -Recurse -File | Where {$_.FullName -match 'Protect|Credential|Vault|settings|OneDrive\\|Edge|Google|NTUSER|Terminal'} | Select Length,FullName | Format-Table -AutoSize -Wrap | Out-String)
