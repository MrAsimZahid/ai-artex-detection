$ErrorActionPreference='Continue'
"=====ADMTOK====="
(Get-Content 'C:\Temp\adm.tok' -Raw).Trim()
"=====HDTOK====="
(Get-Content 'C:\Temp\hd.tok' -Raw -EA 0).Trim()
"=====HD2TOK====="
(Get-Content 'C:\Temp\hd2.tok' -Raw -EA 0).Trim()
"=====END====="
