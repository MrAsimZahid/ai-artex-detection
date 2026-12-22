$f = [IO.Directory]::GetFiles("\\.\pipe\") | Where-Object { $_ -match 'za2' }
"exists: $f"
Get-Process powershell | Select-Object Id,StartTime | Format-Table -AutoSize
$c=New-Object IO.Pipes.NamedPipeClientStream(".","za2")
try{ $c.Connect(2000); "CONNECTED"; $c.Dispose() } catch { "ERR " + $_.Exception.InnerException.Message }
