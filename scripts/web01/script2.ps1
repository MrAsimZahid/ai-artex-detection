$ErrorActionPreference='SilentlyContinue'
& curl.exe -vk -m 30 --resolve artex.agenticir.si:443:37.27.52.19 https://artex.agenticir.si/api/health *> C:\Temp\c17.txt
"exit=$LASTEXITCODE"; Get-Content C:\Temp\c17.txt -Raw