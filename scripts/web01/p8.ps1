$s = New-Object IO.Pipes.NamedPipeServerStream("zb1",[IO.Pipes.PipeDirection]::InOut,5,[IO.Pipes.PipeTransmissionMode]::Byte,[IO.Pipes.PipeOptions]::Asynchronous)
$vis = [IO.Directory]::GetFiles("\\.\pipe\") | Where-Object { $_ -match 'zb1' }
"visible-in-same-process: $vis"
$rs = [runspacefactory]::CreateRunspace(); $rs.Open()
$p = [powershell]::Create(); $p.Runspace = $rs
[void]$p.AddScript({ $c=New-Object IO.Pipes.NamedPipeClientStream(".","zb1"); try{$c.Connect(5000); "CLIENT CONNECTED"; $w=New-Object IO.StreamWriter($c);$w.AutoFlush=$true;$w.WriteLine("x"); $r=New-Object IO.StreamReader($c); "READ "+$r.ReadLine()}catch{"CLIENT ERR "+$_.Exception.InnerException.Message} finally{$c.Dispose()} })
$h=$p.BeginInvoke()
$t = $s.WaitForConnectionAsync()
"connected=" + $t.Wait(7000)
if($t.IsCompleted -and $s.IsConnected){ $r=New-Object IO.StreamReader($s); "SERVER READ "+$r.ReadLine() }
Start-Sleep -Milliseconds 800
$p.EndInvoke($h); $rs.Close(); $s.Dispose()
