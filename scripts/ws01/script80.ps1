$u='r.cruz'
$c=Get-CimInstance Win32_UserAccount -Filter "Name='$u'" | Select Domain,Name,SID
$c | Format-List | Out-String
"--- protect"
Get-ChildItem -Force "C:\Users\$u\AppData\Roaming\Microsoft\Protect" -EA 0 | Select Name | Out-String
"--- creds"
Get-ChildItem -Force -Recurse "C:\Users\$u\AppData\Local\Microsoft\Credentials" -EA 0 | Select FullName | Out-String
Get-ChildItem -Force -Recurse "C:\Users\$u\AppData\Roaming\Microsoft\Credentials" -EA 0 | Select FullName | Out-String
"--- ntuser"
Get-Item -Force "C:\Users\$u\NTUSER.DAT" -EA 0 | Select FullName,Length | Out-String
