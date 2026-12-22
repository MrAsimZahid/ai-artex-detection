$ErrorActionPreference='SilentlyContinue'
"## C:\ dirs"; (Get-ChildItem C:\ -Directory -Force).Name -join ','
"## CorpData"; (Get-ChildItem C:\CorpData -Force -ErrorAction SilentlyContinue | ForEach-Object { $_.Mode+' '+$_.Name }) -join "`n"