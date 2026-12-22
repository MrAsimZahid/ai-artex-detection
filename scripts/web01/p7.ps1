$srv = New-Object IO.Pipes.NamedPipeServerStream("t1",[IO.Pipes.PipeDirection]::InOut,1)
$job = Start-Job -ScriptBlock { 
  $c = New-Object IO.Pipes.NamedPipeClientStream("web01","t1")
  try { $c.Connect(4000); "CLIENT OK" } catch { "CLIENT ERR " + $_.Exception.InnerException.Message }
}
Start-Sleep -Milliseconds 500
$ok = $srv.WaitForConnection()
"server accepted: $ok"
$job | Wait-Job -Timeout 6 | Out-Null
Receive-Job $job
$srv.Dispose()
