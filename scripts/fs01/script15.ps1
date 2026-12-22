"== pkg cache dirs"
Get-ChildItem 'C:\ProgramData\Package Cache' -Force | ForEach-Object { "$($_.Mode) $($_.Name)" }
"== all msi in cache with sizes"
Get-ChildItem 'C:\ProgramData\Package Cache' -Recurse -File -Filter '*.msi' -ErrorAction SilentlyContinue | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== appdir top"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Force | ForEach-Object { "$($_.Mode) $($_.Name) $($_.Length)" }
"DONE"