$d='C:\Temp\treasury'
Get-ChildItem -Recurse -File $d | ForEach-Object { $h=(Get-FileHash -Algorithm SHA256 $_.FullName).Hash.ToLower(); "{0}  {1}  {2}" -f $h,$_.Length,$_.FullName } | Set-Content -Encoding ascii C:\Temp\treasury_manifest.txt
"count: " + (Get-ChildItem -Recurse -File $d).Count
cmd /c "icacls C:\Temp\treasury_manifest.txt /grant `"IIS APPPOOL\MizanPay`":R /Q"
"=== topdirs ==="
cmd /c "dir /b /s /ad C:\Temp\treasury 2>&1"
"=== DONE ==="