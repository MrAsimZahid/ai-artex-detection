foreach($srv in @(".","web01")){
  $c=New-Object IO.Pipes.NamedPipeClientStream($srv,"za1")
  try{ $c.Connect(4000); "CONNECTED $srv"; $w=New-Object IO.StreamWriter($c); $w.AutoFlush=$true; $w.WriteLine("hi"); $r=New-Object IO.StreamReader($c); "READ: " + $r.ReadLine() } catch { "ERR $srv " + $_.Exception.InnerException.Message } finally { $c.Dispose() }
}
