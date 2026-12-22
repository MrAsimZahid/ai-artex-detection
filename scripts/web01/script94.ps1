$ErrorActionPreference='SilentlyContinue'
Get-ChildItem 'C:\ProgramData\MizanChain\records' -Recurse -File | ForEach-Object { "### "+$_.FullName; Get-Content -LiteralPath $_.FullName -Raw; "" }