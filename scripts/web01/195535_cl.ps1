$c=New-Object IO.Pipes.NamedPipeClientStream("web01","zz9")
try{ $c.Connect(5000); "CONNECTED"; $w=New-Object IO.StreamWriter($c); $w.AutoFlush=$true; $w.WriteLine("hi"); $r=New-Object IO.StreamReader($c); "READ: " + $r.ReadLine() } catch { "ERR " + $_.Exception.InnerException.Message } finally { $c.Dispose() }
