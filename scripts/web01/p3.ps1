$c = New-Object System.IO.Pipes.NamedPipeClientStream(".","spoolss")
try { $c.Connect(15000); "OK spoolss $($c.IsConnected)" } catch { "ERR : " + $_.Exception.InnerException.Message }
Get-Process spoolsv | Select-Object Id,Handles,Threads,CPU,StartTime | Format-List
