$ErrorActionPreference='Continue'
Set-Location C:\
"--- a"
try { & "$env:SystemRoot\System32\cmd.exe" /c "echo a > C:\a.txt" | Out-Null; "a=ok" } catch { "a=$($_.Exception.Message)" }
"--- b"
try { Start-Process -FilePath "$env:SystemRoot\System32\cmd.exe" -ArgumentList '/c','echo b > C:\b.txt' -Wait; "b=ok" } catch { "b=$($_.Exception.Message)" }
"--- c"
try { [System.Diagnostics.Process]::Start("$env:SystemRoot\System32\cmd.exe","/c echo c > C:\c.txt") | Out-Null; "c=ok" } catch { "c=$($_.Exception.Message)" }
"--- d"
try { $si=New-CimInstance -ClassName Win32_ProcessStartup -ClientOnly; $si | Add-Member -NotePropertyName WorkingDirectory -NotePropertyValue 'C:\' -Force; $r=Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{CommandLine='C:\Windows\System32\cmd.exe /c echo d > C:\d.txt'; ProcessStartupInformation=$si}; "d=$($r.ReturnValue)" } catch { "d=$($_.Exception.Message)" }
"--- e"
try { & cmd.exe /c "echo e > C:\e.txt" | Out-Null; "e=ok" } catch { "e=$($_.Exception.Message)" }
"--- f"
try { (Get-Command cmd.exe).Source; $r=([wmiclass]'Win32_Process').Create('C:\Windows\System32\cmd.exe /c echo f > C:\f.txt'); "f=$($r.ReturnValue)" } catch { "f=$($_.Exception.Message)" }
Start-Sleep 3
"--- files"
foreach($x in 'a','b','c','d','e','f'){ "$x=" + (Get-Content "C:\$x.txt" -EA 0) }
"--- vss"
try { $sc=([wmiclass]'Win32_ShadowCopy').Create('C:\','ClientAccessible'); "rc=$($sc.ReturnValue) sid=$($sc.ShadowID)" } catch { "cerr $($_.Exception.Message)" }
Start-Sleep 5
Get-CimInstance Win32_ShadowCopy | Select ShadowID,DeviceObject,InstallDate | fl | Out-String
