"== pap in cache-msi extract"
Get-ChildItem C:\Temp\scim3 -Recurse -File -ErrorAction SilentlyContinue | Where-Object {$_.Name -match 'pap_|connector_lib|rust'} | ForEach-Object { "$($_.FullName) $($_.Length)" }
"== total files"; (Get-ChildItem C:\Temp\scim3 -Recurse -File -ErrorAction SilentlyContinue | Measure-Object).Count
"== top dirs"; Get-ChildItem C:\Temp\scim3 -Force | ForEach-Object { $_.Name }
"DONE"