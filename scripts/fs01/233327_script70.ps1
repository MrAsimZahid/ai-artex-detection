$ErrorActionPreference='Continue'
$d='C:\Temp\m365'
Copy-Item 'C:\Temp\sv.tok' "$d\sv.tok" -Force
Copy-Item 'C:\Temp\sv.secret' "$d\sv.secret" -Force
Copy-Item 'C:\Temp\adm.tok' "$d\adm.tok" -Force
$zip='C:\Temp\m365.zip'
if(Test-Path $zip){ Remove-Item $zip -Force }
Compress-Archive -Path "$d\*" -DestinationPath $zip -Force
$b=[IO.File]::ReadAllBytes($zip)
"ZIPLEN=" + $b.Length
"B64:"
[Convert]::ToBase64String($b)
"== END"
