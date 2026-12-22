$ErrorActionPreference='SilentlyContinue'
Get-ChildItem C:\Temp\artx -Recurse -File | Select-Object Length,FullName | Format-Table -Auto | Out-String -Width 200
net share
icacls C:\Temp\artx
Test-Path 'C:\Temp\artx\ifm\Active Directory\ntds.dit'