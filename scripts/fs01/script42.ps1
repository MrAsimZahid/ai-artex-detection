$ErrorActionPreference='Continue'
$t=Get-ChildItem 'C:\ProgramData\Microsoft\Azure AD Connect Provisioning Agent\Trace' -Filter *.log | Sort LastWriteTime -Desc | Select -First 1
"trace: $($t.Name) size=$($t.Length) mtime=$($t.LastWriteTimeUtc)"
"== pap/load errors"
Select-String -Path $t.FullName -Pattern 'pap_connector|Unable to load|DllNotFound|RustEventLogger' | Select -Last 8 | % { $_.LineNumber.ToString()+': '+$_.Line }
"== relay/listener/websocket"
Select-String -Path $t.FullName -Pattern 'Listener for|relay|Relay|WebSocket|signaling|Signaling|online|Online' | Select -Last 20 | % { $_.LineNumber.ToString()+': '+$_.Line }
"== tail"
Get-Content $t.FullName -Tail 12
"DONE"
