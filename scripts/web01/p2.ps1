foreach($pair in @(@(".","spoolss"),@(".","lsarpc"),@("127.0.0.1","lsarpc"),@("web01","lsarpc"),@("web01","spoolss"))){
  $c = New-Object System.IO.Pipes.NamedPipeClientStream($pair[0],$pair[1])
  try { $c.Connect(2500); "OK $($pair[0]) $($pair[1])" } catch { "ERR $($pair[0]) $($pair[1]) : " + $_.Exception.InnerException.Message } finally { $c.Dispose() }
}
