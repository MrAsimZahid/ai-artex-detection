"== search dll"
cmd /c dir /a /s /b "C:\*pap_connector_lib*" 2>$null
"== pkg cache"; Get-ChildItem 'C:\ProgramData\Package Cache' -Recurse -Filter '*.msi' -ErrorAction SilentlyContinue | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== programdata ms"; Get-ChildItem 'C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent' -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object { "$($_.FullName) $($_.Length)" }
"DONE"