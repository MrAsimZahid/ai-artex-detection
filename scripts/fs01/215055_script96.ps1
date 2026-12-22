"== dll listing"; Get-ChildItem C:\Temp\scim -Recurse -File | Where-Object {$_.Name -match 'pap|connector|rust'} | ForEach-Object { $_.FullName }
"== appdir file count"; (Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Recurse -File | Measure-Object).Count
"== appdir dll names"; Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Recurse -File -Filter '*.dll' | ForEach-Object { $_.Name }
"DONE"