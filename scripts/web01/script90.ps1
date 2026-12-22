$ErrorActionPreference='SilentlyContinue'
Get-ChildItem C:\CorpData -Recurse -Force -File | ForEach-Object { "### "+$_.FullName; Get-Content -LiteralPath $_.FullName -Raw; "" }