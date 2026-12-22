foreach($s in @("web01","127.0.0.1","localhost")){
  $c = New-Object System.IO.Pipes.NamedPipeClientStream($s,"spoolss")
  try { $c.Connect(3000); "OK $s" } catch { "ERR $s : " + $_.Exception.InnerException.Message } finally { $c.Dispose() }
}
