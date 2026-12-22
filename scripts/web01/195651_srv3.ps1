$n = "za2"
$ps = New-Object IO.Pipes.PipeSecurity
$ps.AddAccessRule((New-Object IO.Pipes.PipeAccessRule("Everyone","FullControl","Allow")))
$ps.AddAccessRule((New-Object IO.Pipes.PipeAccessRule("ANONYMOUS LOGON","FullControl","Allow")))
$s = New-Object IO.Pipes.NamedPipeServerStream($n,[IO.Pipes.PipeDirection]::InOut,5,[IO.Pipes.PipeTransmissionMode]::Byte,[IO.Pipes.PipeOptions]::Asynchronous,0,0,$ps)
"listening" | Out-File C:\Windows\Temp\srv3.log
$t = $s.WaitForConnectionAsync()
$ok = $t.Wait(25000)
"connected=$ok" | Out-File C:\Windows\Temp\srv3.log -Append
if($ok){ $w=New-Object IO.StreamWriter($s); $w.AutoFlush=$true; $w.WriteLine("hello"); $r=New-Object IO.StreamReader($s); ("read=" + $r.ReadLine()) | Out-File C:\Windows\Temp\srv3.log -Append }
$s.Dispose()
