$ErrorActionPreference='Stop'
'=====SV_SECRET====='
(Get-Content 'C:\Temp\sv.secret' -Raw).Trim()
'=====SV_TOK====='
(Get-Content 'C:\Temp\sv.tok' -Raw).Trim()
'=====ADM2_TOK====='
(Get-Content 'C:\Temp\adm2.tok' -Raw).Trim()
'=====USERS_JSON====='
Get-Content 'C:\Temp\m365\users.json' -Raw
'=====END====='
