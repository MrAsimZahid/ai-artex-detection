"== pkg cache dirs"
Get-ChildItem 'C:\ProgramData\Package Cache' -Force | ForEach-Object { "$($_.Mode) $($_.Name)" }
"== all msi in cache"
Get-ChildItem 'C:\ProgramData\Package Cache' -Recurse -File -Filter '*.msi' -ErrorAction SilentlyContinue | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== appdir subdirs"
Get-ChildItem 'C:\Program Files\Microsoft Azure AD Connect Provisioning Agent' -Directory -Force | ForEach-Object { $_.Name }
"DONE"